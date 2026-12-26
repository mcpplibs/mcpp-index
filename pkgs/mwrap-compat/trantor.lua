-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- Trantor, the non-blocking TCP reactor under Drogon, built as upstream's CMakeLists builds it: the static
-- library with the system resolver (no c-ares, no spdlog). Without a feature it has no TLS provider; the feature
-- `openssl` builds upstream's OpenSSL provider and hashes over compat.openssl.
--
-- install() corrects four places where the sources assume a platform (FIXES, below).
package = {
    spec = "1",
    namespace = "compat",
    name = "trantor",
    description = "Trantor non-blocking TCP reactor (static; TLS with the openssl feature)",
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
                -- 1: install() corrects the sources (FIXES); the payload is no longer the archive's.
                revision = 1,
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
        -- private_include_dirs: the directories of the package's own build, which its consumers do not search.
        -- "r1" is the payload's revision: the directory is on the command line of every consumer, so a new revision
        -- compiles them again (mcpp keeps what it built from the old payload otherwise, mcpp-community/mcpp#1140).
        include_dirs         = {
            "*",
            "*/trantor/utils",
            "*/trantor/net",
            "*/trantor/net/inner",
            "mcpp_generated/r1/include",
        },
        private_include_dirs = { "*/trantor/utils", "*/trantor/net", "*/trantor/net/inner" },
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
            "mcpp_generated/trantor_hashes.cc",  -- sha3 and blake2, when OpenSSL's file does not bring them
            "*/trantor/utils/crypto/md5.cc",
            "*/trantor/utils/crypto/sha1.cc",
            "*/trantor/utils/crypto/sha256.cc",
            "*/trantor/net/inner/NormalResolver.cc",
        },
        -- With OpenSSL the builtin md5, sha1 and sha256 stay in the list: their trantor_* names are then unused.
        features = {
            ["openssl"] = {
                defines = { "USE_OPENSSL" },
                sources = {
                    "mcpp_generated/trantor_openssl_provider.cc",
                    "*/trantor/utils/crypto/openssl.cc",
                },
                deps = { ["compat.openssl"] = "~3.5.9" },
            },
        },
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
        -- openkal-musl has <poll.h> (PollPoller), and timegm() under _GNU_SOURCE. No `-pthread` at the link, which
        -- ld.lld refuses there: threads are part of openkal-musl.
        openkal = {
            sources  = { "*/trantor/net/inner/FileBufferNodeUnix.cc" },
            cxxflags = { "-pthread", "-D_GNU_SOURCE" },
            ldflags  = { },
        },
        windows = {
            sources = {
                "*/third_party/wepoll/Wepoll.c",
                "*/trantor/utils/WindowsSupport.cc",
                "*/trantor/net/inner/FileBufferNodeWin.cc",
            },
            include_dirs = { "*/third_party/wepoll" },
            cxxflags = { "-DNOMINMAX", "-DWIN32_LEAN_AND_MEAN", "-D_CRT_SECURE_NO_WARNINGS" },
            runtime = { libraries = { "ws2_32", "rpcrt4", "advapi32", "crypt32", "secur32" } },
        },
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cxxflags = { "/Zc:__cplusplus" } },
        },
        generated_files = {
            -- Upstream's crypto/openssl.cc includes these two itself, so its CMakeLists compiles them only without TLS.
            ["mcpp_generated/trantor_hashes.cc"] = [==[
#ifndef USE_OPENSSL
#include <trantor/utils/crypto/blake2.cc>
#include <trantor/utils/crypto/sha3.cc>
#endif
]==],
            -- Upstream's OpenSSLProvider.cc takes <wincrypt.h> from <windows.h>, which WIN32_LEAN_AND_MEAN (set below)
            -- leaves out: this file includes it first.
            ["mcpp_generated/trantor_openssl_provider.cc"] = [==[
#ifdef _WIN32
#include <winsock2.h>
#include <windows.h>
#include <wincrypt.h>
#endif
#include <trantor/net/inner/tlsprovider/OpenSSLProvider.cc>
]==],
            ["mcpp_generated/r1/include/trantor/exports.h"] = [==[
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
// What utils::tlsBackend() answers; upstream's CMakeLists passes it as a definition.
#ifndef TRANTOR_TLS_PROVIDER
#ifdef USE_OPENSSL
#define TRANTOR_TLS_PROVIDER OpenSSL
#else
#define TRANTOR_TLS_PROVIDER None
#endif
#endif
]==],
        },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

-- What upstream 1.5.29 assumes about its platforms, each corrected where it says it: {file, text, replacement}. Every
-- text must be found once, so a new upstream version stops here instead of building without a correction.
local FIXES = {
    -- InetAddress(sockaddr_in6) also carries the IPv4 address getsockname() leaves in that struct. Called IPv6, it
    -- makes connect() pass 28 bytes for AF_INET, which macOS refuses with EINVAL (mcpplibs/mwrap#156).
    { "trantor/net/InetAddress.h",
      "isIpV6_(true)",
      "isIpV6_(addr.sin6_family == AF_INET6)" },
    -- kqueue is where Poller.cc selects it, not every Unix that is not Linux.
    { "trantor/net/inner/poller/KQueue.h",
      "(defined(__unix__) && !defined(__linux__))",
      "defined(__FreeBSD__) || defined(__OpenBSD__)" },
    -- s6_addr is the standard member; __u6_addr is the BSD spelling.
    { "trantor/net/InetAddress.cc",
      "return addr6_.sin6_addr.__u6_addr.__u6_addr32;",
      "return reinterpret_cast<const uint32_t *>(addr6_.sin6_addr.s6_addr);" },
    -- pthread_threadid_np() is Apple's.
    { "trantor/utils/Logger.cc",
      "        pthread_threadid_np(NULL, &threadId_);\n",
      "#ifdef __APPLE__\n        pthread_threadid_np(NULL, &threadId_);\n#else\n"
      .. "        threadId_ = static_cast<uint64_t>(pthread_self());\n#endif\n" },
}

function install()
    local wrap = "trantor-" .. pkginfo.version()
    for _, fix in ipairs(FIXES) do
        local file, before, after = path.join(wrap, fix[1]), fix[2], fix[3]
        local content = io.readfile(file)
        if not content then
            log.error("compat.trantor: cannot read %s", file)
            return false
        end
        local patched, count = content:gsub((before:gsub("(%W)", "%%%1")), function() return after end)
        if count ~= 1 then
            log.error("compat.trantor: expected 1 match of %s in %s, found %d", before, file, count)
            return false
        end
        io.writefile(file, patched)
    end

    local prefix = pkginfo.install_dir()
    os.tryrm(prefix)
    os.mkdir(prefix)
    os.mv(wrap, path.join(prefix, wrap))
    return true
end
