-- Linux static: default resolver, no TLS provider or optional DNS/logging backends.
package = {
    spec = "1",
    namespace = "compat",
    name = "trantor",
    description = "Trantor non-blocking TCP reactor (Linux static, no TLS)",
    licenses = { "BSD-3-Clause" },
    repo = "https://github.com/an-tao/trantor",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/an-tao/trantor/archive/refs/tags/${tag}.tar.gz",
        },
    },
    xpm = { linux = { ["1.5.29"] = {
        url = "https://github.com/an-tao/trantor/archive/refs/tags/v1.5.29.tar.gz",
        sha256 = "0e6b9cc32720cbca61ac2e04d4d9b8e1afac3f4007b5978a91461d3eb21d653b",
    } } },
    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/License" },
        include_dirs = { "*", "*/trantor/utils", "*/trantor/net", "*/trantor/net/inner", "mcpp_generated/include" },
        sources = {
            "*/trantor/utils/AsyncFileLogger.cc",
            "*/trantor/utils/ConcurrentTaskQueue.cc",
            "*/trantor/utils/Date.cc",
            "*/trantor/utils/LogStream.cc",
            "*/trantor/utils/Logger.cc",
            "*/trantor/utils/MsgBuffer.cc",
            "*/trantor/utils/SerialTaskQueue.cc",
            "*/trantor/utils/TimingWheel.cc",
            "*/trantor/utils/Utilities.cc",
            "*/trantor/net/EventLoop.cc",
            "*/trantor/net/EventLoopThread.cc",
            "*/trantor/net/EventLoopThreadPool.cc",
            "*/trantor/net/InetAddress.cc",
            "*/trantor/net/TcpClient.cc",
            "*/trantor/net/TcpServer.cc",
            "*/trantor/net/Channel.cc",
            "*/trantor/net/inner/Acceptor.cc",
            "*/trantor/net/inner/Connector.cc",
            "*/trantor/net/inner/Poller.cc",
            "*/trantor/net/inner/Socket.cc",
            "*/trantor/net/inner/MemBufferNode.cc",
            "*/trantor/net/inner/StreamBufferNode.cc",
            "*/trantor/net/inner/AsyncStreamBufferNode.cc",
            "*/trantor/net/inner/TcpConnectionImpl.cc",
            "*/trantor/net/inner/Timer.cc",
            "*/trantor/net/inner/TimerQueue.cc",
            "*/trantor/net/inner/poller/EpollPoller.cc",
            "*/trantor/net/inner/poller/KQueue.cc",
            "*/trantor/net/inner/poller/PollPoller.cc",
            "*/trantor/net/inner/FileBufferNodeUnix.cc",
            "*/trantor/utils/crypto/sha3.cc",
            "*/trantor/utils/crypto/md5.cc",
            "*/trantor/utils/crypto/sha1.cc",
            "*/trantor/utils/crypto/sha256.cc",
            "*/trantor/utils/crypto/blake2.cc",
            "*/trantor/net/inner/NormalResolver.cc",
        },
        cxxflags = { "-DTRANTOR_TLS_PROVIDER=None", "-pthread" },
        ldflags = { "-pthread" },
        targets = { trantor = { kind = "lib" } },
        deps = {},
        generated_files = {
            ["mcpp_generated/include/trantor/exports.h"] = [==[
#pragma once
#define TRANTOR_EXPORT
#define TRANTOR_NO_EXPORT
#define TRANTOR_DEPRECATED __attribute__((__deprecated__))
#define TRANTOR_DEPRECATED_EXPORT TRANTOR_DEPRECATED
#define TRANTOR_DEPRECATED_NO_EXPORT TRANTOR_DEPRECATED
]==],
        },
    },
}
