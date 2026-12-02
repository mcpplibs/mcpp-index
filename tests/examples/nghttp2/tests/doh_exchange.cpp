#include <nghttp2/nghttp2.h>

#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <memory>
#include <span>
#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

namespace {
using Byte = std::uint8_t;
using Session = std::unique_ptr<nghttp2_session, decltype(&nghttp2_session_del)>;
struct Message {
    std::map<std::string, std::string> fields;
    std::vector<Byte> body;
    std::int32_t closed_stream = 0;
};

// 失败时打印触发错误的操作，严格构建也会执行断言
void check(bool ok, const char* operation) {
    if (!ok) throw std::runtime_error(operation);
}

// 保存对端经过 HPACK 解码后交付的字段
int on_header(nghttp2_session*, const nghttp2_frame*, const Byte* name, std::size_t name_size,
              const Byte* value, std::size_t value_size, Byte, void* context) {
    auto& fields = static_cast<Message*>(context)->fields;
    fields.emplace(std::string(reinterpret_cast<const char*>(name), name_size),
                   std::string(reinterpret_cast<const char*>(value), value_size));
    return 0;
}

// 一个 DATA 帧可以分多次到达
int on_data(nghttp2_session*, Byte, std::int32_t, const Byte* data, std::size_t size, void* context) {
    auto& body = static_cast<Message*>(context)->body;
    body.insert(body.end(), data, data + size);
    return 0;
}

// 记录完整结束的流，以便与提交请求时取得的流号对照
int on_close(nghttp2_session*, std::int32_t stream, std::uint32_t error, void* context) {
    if (error == NGHTTP2_NO_ERROR) static_cast<Message*>(context)->closed_stream = stream;
    return 0;
}

// 消费端拥有 HTTP/2 会话，两端分别保存各自收到的消息
Session open_session(bool client, Message& received) {
    nghttp2_session_callbacks* raw_callbacks{};
    check(nghttp2_session_callbacks_new(&raw_callbacks) == 0, "callbacks");
    std::unique_ptr<nghttp2_session_callbacks, decltype(&nghttp2_session_callbacks_del)>
        callbacks(raw_callbacks, &nghttp2_session_callbacks_del);
    nghttp2_session_callbacks_set_on_header_callback(callbacks.get(), on_header);
    nghttp2_session_callbacks_set_on_data_chunk_recv_callback(callbacks.get(), on_data);
    nghttp2_session_callbacks_set_on_stream_close_callback(callbacks.get(), on_close);
    nghttp2_session* raw{};
    auto create = client ? nghttp2_session_client_new : nghttp2_session_server_new;
    check(create(&raw, callbacks.get(), &received) == 0, "open session");
    Session session(raw, &nghttp2_session_del);
    check(nghttp2_submit_settings(raw, NGHTTP2_FLAG_NONE, nullptr, 0) == 0, "SETTINGS");
    return session;
}

// 七字节的读取边界会切开 HTTP/2 的九字节帧头
void transfer(nghttp2_session* from, nghttp2_session* to) {
    const Byte* data{};
    for (;;) {
        auto size = nghttp2_session_mem_send2(from, &data);
        check(size >= 0, "serialize HTTP/2");
        if (!size) return;
        std::span remaining(data, static_cast<std::size_t>(size));
        while (!remaining.empty()) {
            auto count = std::min<std::size_t>(remaining.size(), 7);
            check(nghttp2_session_mem_recv2(to, remaining.data(), count) == static_cast<nghttp2_ssize>(count),
                  "parse fragmented HTTP/2");
            remaining = remaining.subspan(count);
        }
    }
}

// nghttp2 在提交时复制字段，C 接口保留可写指针类型
nghttp2_nv field(std::string_view name, std::string_view value) {
    return {reinterpret_cast<Byte*>(const_cast<char*>(name.data())), reinterpret_cast<Byte*>(const_cast<char*>(value.data())),
            name.size(), value.size(), NGHTTP2_NV_FLAG_NONE};
}

// 数据源只在发送响应期间借用 DNS 报文
nghttp2_ssize send_answer(nghttp2_session*, std::int32_t, Byte* data, std::size_t size, std::uint32_t* flags,
                          nghttp2_data_source* source, void*) {
    auto& bytes = *static_cast<std::span<const Byte>*>(source->ptr);
    auto count = std::min(bytes.size(), size);
    std::copy_n(bytes.begin(), count, data);
    bytes = bytes.subspan(count);
    if (bytes.empty()) *flags |= NGHTTP2_DATA_FLAG_EOF;
    return static_cast<nghttp2_ssize>(count);
}
}

// 两个 GET 流复用同一连接，核对解压后的请求与完整的二进制 A 记录响应
int main() try {
    auto* version = nghttp2_version(NGHTTP2_VERSION_NUM);
    check(version && version->version_num == NGHTTP2_VERSION_NUM, "header/library version");
    Message request, reply;
    auto client = open_session(true, reply);
    auto server = open_session(false, request);
    transfer(client.get(), server.get());
    transfer(server.get(), client.get());
    constexpr auto path = "/dns-query?dns=AAABAAABAAAAAAAABGRvaDIHZXhhbXBsZQAAAQAB";
    const std::vector<Byte> answer{0,0,0x81,0x80,0,1,0,1,0,0,0,0,4,'d','o','h','2',7,'e','x','a','m','p','l','e',
                                   0,0,1,0,1,0xc0,12,0,1,0,1,0,0,0,30,0,4,192,0,2,7};
    std::array get{field(":method","GET"), field(":scheme","https"), field(":authority","resolver.example"),
                   field(":path",path), field("accept","application/dns-message")};
    std::array ok{field(":status","200"), field("content-type","application/dns-message")};
    for (auto stream : {1, 3}) {
        request = {};
        reply = {};
        check(nghttp2_submit_request2(client.get(), nullptr, get.data(), get.size(), nullptr, nullptr) == stream, "GET");
        transfer(client.get(), server.get());
        check(request.fields.at(":method") == "GET" && request.fields.at(":path") == path &&
              request.fields.at("accept") == "application/dns-message", "DoH request fields");
        check(nghttp2_session_get_hd_inflate_dynamic_table_size(server.get()) > 0, "HPACK dynamic table");
        std::span<const Byte> body(answer);
        nghttp2_data_provider2 provider{};
        provider.source.ptr = &body;
        provider.read_callback = send_answer;
        check(nghttp2_submit_response2(server.get(), stream, ok.data(), ok.size(), &provider) == 0, "submit response");
        transfer(server.get(), client.get());
        check(reply.closed_stream == stream && reply.fields.at(":status") == "200" &&
              reply.fields.at("content-type") == "application/dns-message" && reply.body == answer, "DoH response");
    }
    std::cout << "PASS HTTP/2 DoH GET, HPACK and two binary DNS responses\n";
} catch (const std::exception& error) {
    std::cerr << error.what() << '\n';
    return 1;
}
