// 在内存网卡上验证透明接收与回包端点
#include <lwip/inet_chksum.h>
#include <lwip/init.h>
#include <lwip/ip4.h>
#include <lwip/udp.h>

#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>

using Address = std::array<std::uint8_t, 4>;
using Payload = std::array<std::uint8_t, 3>;
constexpr Address client{192, 0, 2, 10};
constexpr std::uint16_t client_port = 42000;

struct Request {
    Address target;
    std::uint16_t port;
    Payload data;
};

struct PendingReply {
    udp_pcb* flow;
    ip_addr_t target;
    std::uint16_t port;
    Payload data;
};

struct Capture {
    std::vector<PendingReply> pending;
    std::vector<std::vector<std::uint8_t>> packets;
    udp_pcb* flow{};
};

// 使断言在发布构建中也能报错退出
void require(bool condition, const char* message) {
    if (!condition) {
        std::fprintf(stderr, "%s\n", message);
        std::exit(EXIT_FAILURE);
    }
}

// 读取报文中的网络字节序端口或长度
std::uint16_t read_u16(const std::uint8_t* bytes) {
    return static_cast<std::uint16_t>((bytes[0] << 8) | bytes[1]);
}

// 借用输出缓冲区，在回调返回前复制完整的 IPv4 包
err_t collect_packet(netif* device, pbuf* packet, const ip4_addr_t*) {
    auto& capture = *static_cast<Capture*>(device->state);
    auto& bytes = capture.packets.emplace_back(packet->tot_len);
    require(pbuf_copy_partial(packet, bytes.data(), packet->tot_len, 0) == packet->tot_len,
            "short output packet");
    return ERR_OK;
}

// 配置仅在本进程中收发的数据链路
err_t init_netif(netif* device) {
    device->name[0] = 'u';
    device->name[1] = 't';
    device->mtu = 1500;
    device->output = collect_packet;
    return ERR_OK;
}

// 保存当前目标和负载，允许在后续数据报更改控制块后回包
void receive(void* arg, udp_pcb* flow, pbuf* packet, const ip_addr_t*, u16_t) {
    auto& capture = *static_cast<Capture*>(arg);
    PendingReply reply{flow, flow->local_ip, flow->local_port, {}};
    require(packet->tot_len == reply.data.size(), "unexpected request size");
    pbuf_copy_partial(packet, reply.data.data(), packet->tot_len, 0);
    pbuf_free(packet);
    capture.pending.push_back(reply);
}

// 首包由协议栈再次投递，此处只安装数据处理回调
void accept_flow(void* arg, udp_pcb* flow, pbuf*, const ip_addr_t*, u16_t) {
    auto& capture = *static_cast<Capture*>(arg);
    require(!capture.flow, "expected one client association");
    capture.flow = flow;
    udp_recv(flow, receive, arg);
}

// 构造合法 IPv4 数据报，UDP 校验和为 IPv4 允许的零值
void inject(netif& device, const Request& request) {
    constexpr std::size_t header = 28;
    std::array<std::uint8_t, header + Payload{}.size()> bytes{
        0x45, 0, 0, header + Payload{}.size(), 0, 0, 0, 0, 64, 17
    };
    std::copy(client.begin(), client.end(), bytes.begin() + 12);
    std::copy(request.target.begin(), request.target.end(), bytes.begin() + 16);
    const auto checksum = inet_chksum(bytes.data(), 20);
    std::memcpy(bytes.data() + 10, &checksum, sizeof(checksum));
    bytes[20] = client_port >> 8;
    bytes[21] = client_port & 0xff;
    bytes[22] = request.port >> 8;
    bytes[23] = request.port & 0xff;
    bytes[25] = 8 + request.data.size();
    std::copy(request.data.begin(), request.data.end(), bytes.begin() + header);
    auto* packet = pbuf_alloc(PBUF_RAW, bytes.size(), PBUF_RAM);
    require(packet && pbuf_take(packet, bytes.data(), bytes.size()) == ERR_OK, "input allocation failed");
    require(device.input(packet, &device) == ERR_OK, "IP input failed");
}

// 延迟发送，显式还原原始目标端点作为回复的源端点
void send_reply(const PendingReply& reply) {
    auto* packet = pbuf_alloc(PBUF_TRANSPORT, reply.data.size(), PBUF_RAM);
    require(packet && pbuf_take(packet, reply.data.data(), reply.data.size()) == ERR_OK, "reply allocation failed");
    require(udp_sendfrom(reply.flow, packet, &reply.target, reply.port) == ERR_OK, "UDP send failed");
    pbuf_free(packet);
}

// 从设备输出的线上格式独立核对协议、两个端点、长度和负载
void verify(const std::vector<std::uint8_t>& bytes, const Request& request) {
    require(bytes.size() == 28 + request.data.size(), "wrong packet length");
    require(bytes[0] == 0x45 && bytes[9] == 17 && read_u16(&bytes[2]) == bytes.size(), "wrong IP header");
    require(std::equal(request.target.begin(), request.target.end(), bytes.begin() + 12), "wrong reply source IP");
    require(std::equal(client.begin(), client.end(), bytes.begin() + 16), "wrong reply destination IP");
    require(read_u16(&bytes[20]) == request.port && read_u16(&bytes[22]) == client_port, "wrong UDP ports");
    require(read_u16(&bytes[24]) == 8 + request.data.size(), "wrong UDP length");
    require(std::equal(request.data.begin(), request.data.end(), bytes.begin() + 28), "wrong UDP payload");
}

// 从同一端口访问两个非本地目标，再按相反顺序发送回复
int main() {
    lwip_init();
    Capture capture;
    netif device{};
    ip4_addr_t address, mask, gateway{};
    IP4_ADDR(&address, 192, 0, 2, 1);
    IP4_ADDR(&mask, 255, 255, 255, 0);
    require(netif_add(&device, &address, &mask, &gateway, &capture, init_netif, ip4_input), "netif setup failed");
    netif_set_default(&device);
    netif_set_up(&device);
    netif_set_link_up(&device);
    netif_set_flags(&device, NETIF_FLAG_PRETEND_UDP);
    auto* listener = udp_new_ip_type(IPADDR_TYPE_ANY);
    require(listener, "UDP listener allocation failed");
    udp_bind_netif(listener, &device);
    require(udp_bind(listener, nullptr, 0) == ERR_OK, "transparent bind failed");
    udp_recv(listener, accept_flow, &capture);

    const Request first{{198, 51, 100, 17}, 5300, {'o', 'n', 'e'}};
    const Request second{{203, 0, 113, 29}, 4400, {'t', 'w', 'o'}};
    inject(device, first);
    inject(device, second);
    require(capture.pending.size() == 2, "expected two UDP receives");
    send_reply(capture.pending[1]);
    send_reply(capture.pending[0]);
    require(capture.packets.size() == 2, "expected two UDP replies");
    verify(capture.packets[0], second);
    verify(capture.packets[1], first);

    udp_remove(capture.flow);
    udp_remove(listener);
    netif_remove(&device);
}
