#include <bolt/bolt.hpp>

#include <chrono>
#include <filesystem>
#include <iostream>
#include <random>
#include <stdexcept>
#include <string>

namespace {
using Error = bolt::ErrorCode;
namespace fs = std::filesystem;

// 每次调用独占一个目录，可同时运行多个独立消费测试
struct TempDirectory {
    fs::path path = fs::temp_directory_path() / ("mcpp-bolt-" + std::to_string(std::random_device{}()));
    TempDirectory() {
        if (!fs::create_directory(path)) throw std::runtime_error("cannot create test directory");
    }
    ~TempDirectory() { std::error_code ignored; fs::remove_all(path, ignored); }
};

// 检查事务返回码，优化构建也会执行所有验证
void expect(Error result, Error expected = Error::Success) {
    if (result != expected) throw std::runtime_error("unexpected database status " + std::to_string(int(result)));
}

// 返回事务结束后仍然有效的字节副本
std::string copy(bolt::const_bytes value) {
    return std::string(reinterpret_cast<const char*>(value.data()), value.size());
}
}

// 验证二进制双向键、嵌套桶、事务回滚以及关闭后重新读取
int main() try {
    TempDirectory temp;
    const auto path = (temp.path / "cache.db").string();
    const std::string host = "example.test", ip("\xc6\x12\0\x04", 4);
    bolt::DB db;
    expect(db.Open(path));
    const std::string padding(40, 'x');
    expect(db.Update([&](bolt::Tx tx) {
        auto [pool, rc] = tx.CreateBucketIfNotExists("fakeip");
        expect(rc);
        expect(pool.Put(host, ip));
        expect(pool.Put(ip, host));
        auto [nested, child_rc] = pool.CreateBucket("nested");
        expect(child_rc);
        for (int i = 0; i < 300; ++i) expect(nested.Put(std::to_string(i), padding));
        return Error::Success;
    }));
    expect(db.Update([&](bolt::Tx tx) {
        expect(tx.Bucket("fakeip").Delete(host));
        return Error::Expected;
    }), Error::Expected);
    expect(db.Close());
    bolt::DB reader;
    expect(reader.Open(path, true));
    expect(reader.View([&](bolt::Tx tx) {
        auto pool = tx.Bucket("fakeip");
        if (!pool || copy(pool.Get(host)) != ip || copy(pool.Get(ip)) != host) return Error::Unexpected;
        auto nested = pool.RetrieveBucket("nested");
        if (!nested || copy(nested.Get("299")) != padding) return Error::Unexpected;
        return Error::Success;
    }));
    expect(reader.Close());
    std::cout << "PASS binary keys, nested buckets, transaction rollback and reopen\n";
} catch (const std::exception& error) {
    std::cerr << error.what() << '\n';
    return 1;
}
