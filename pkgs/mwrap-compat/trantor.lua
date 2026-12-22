-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- Trantor, the non-blocking TCP reactor under Drogon, built as upstream's CMakeLists builds it: the static
-- library with the system resolver (no c-ares, no spdlog) and without a TLS provider: TLS would take
-- compat.openssl, which mcpp-index maintains and this repository does not carry.
package = {
    spec = "1",
    namespace = "compat",
    name = "trantor",
    description = "Trantor non-blocking TCP reactor (static, no TLS)",
    licenses = { "BSD-3-Clause" },
    repo = "https://github.com/an-tao/trantor",
    type = "package",

    xpm = {
        linux = {
            ["1.5.29"] = {
                url = {
                    GLOBAL = "https://github.com/an-tao/trantor/archive/refs/tags/v1.5.29.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/trantor/releases/download/1.5.29/trantor-1.5.29.tar.gz",
                },
                sha256 = "0e6b9cc32720cbca61ac2e04d4d9b8e1afac3f4007b5978a91461d3eb21d653b",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language = "c++23",
        import_std = false,
        c_standard = "c11",
        license_files = { "*/License", "*/third_party/wepoll/LICENSE" },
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
            "*/trantor/utils/crypto/sha3.cc",
            "*/trantor/utils/crypto/md5.cc",
            "*/trantor/utils/crypto/sha1.cc",
            "*/trantor/utils/crypto/sha256.cc",
            "*/trantor/utils/crypto/blake2.cc",
            "*/trantor/net/inner/NormalResolver.cc",
        },
        cxxflags = { "-DTRANTOR_TLS_PROVIDER=None" },
        targets = { trantor = { kind = "lib" } },
        deps = {},
        linux = {
            sources  = { "*/trantor/net/inner/FileBufferNodeUnix.cc" },
            cxxflags = { "-pthread" },
            ldflags  = { "-pthread" },
        },
        macosx = {
            sources = { "*/trantor/net/inner/FileBufferNodeUnix.cc" },
        },
        windows = {
            sources = {
                "*/third_party/wepoll/Wepoll.c",
                "*/trantor/utils/WindowsSupport.cc",
                "*/trantor/net/inner/FileBufferNodeWin.cc",
            },
            include_dirs = { "*/third_party/wepoll" },
            cxxflags = { "-DNOMINMAX", "-DWIN32_LEAN_AND_MEAN", "-D_CRT_SECURE_NO_WARNINGS" },
            runtime = { libraries = { "ws2_32", "rpcrt4", "advapi32" } },
        },
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cxxflags = { "/Zc:__cplusplus" } },
        },
        generated_files = {
            ["mcpp_generated/include/trantor/exports.h"] = [==[
#pragma once
#define TRANTOR_EXPORT
#define TRANTOR_NO_EXPORT
#if defined(_MSC_VER) && !defined(__clang__)
#define TRANTOR_DEPRECATED __declspec(deprecated)
#else
#define TRANTOR_DEPRECATED __attribute__((__deprecated__))
#endif
#define TRANTOR_DEPRECATED_EXPORT TRANTOR_DEPRECATED
#define TRANTOR_DEPRECATED_NO_EXPORT TRANTOR_DEPRECATED
]==],
        },
    },
}
