-- libc++ and libc++abi as a SOURCE package, for a hosted target whose toolchain
-- payload cannot supply a static libc++ built for that target.
--
-- THE CASE THAT CREATED IT. mcpp's LLVM payload ships libc++ headers, a std
-- module source and static archives built for the machine the payload runs on.
-- On the iOS rows the archives are macOS objects and ld64 refuses them, so the
-- engine linked the SDK's libc++ under the payload's newer headers, and an
-- inline function in libc++ 22's headers referenced a symbol the SDK's libc++
-- 19 does not export (`__hash_memory`; mcpp-community/mcpp#630). A standard
-- library is configured for one C library and compiled against its headers;
-- this package carries the whole library, so the headers a unit is compiled
-- against, the module it imports and the objects it links are one release.
--
-- THE MECHANISM IS THE ONE `openkal-llvm-runtime` USES: `provides` declares the
-- C++ layer, the engine broadcasts the headers, adopts the std module, and
-- links with `-nostdlib++`. The C library beneath stays the target's own, and
-- nothing here is Apple-specific.
--
-- THE NAMESPACE AND THE VERSION ARE UPSTREAM'S, as `llvm.compiler-rt-builtins`
-- established: every file under llvm/ is byte-identical to the upstream release
-- its tag names (`llvmorg-22.1.8` for the 22.1.8.x entries, `llvmorg-23.1.3`
-- for 23.1.3 and 23.1.3.1), and the fourth segment is the packaging revision. A consumer
-- writes the version out in full, because a bare requirement in mcpp is an
-- exact pin. libc++ 23 builds its own sources at C++26 (`standard = "c++26"`),
-- while consumers may still compile at c++20/c++23.
--
-- #2116 (llvm/llvm-project#219926, on main since 2026-08-31, absent from
-- release/23.x): the 23.1.3 source keeps upstream's duplicate `using
-- std::remove` in llvm/libcxx/modules/std/cstdio.inc. This descriptor does not
-- patch it; a project that hits the std-module hang adds a dependency-edge
-- `patches` entry on llvm.libcxx (see tests/members/llvm-libcxx-patch and
-- .agents/docs/2026-12-16-add-llvm-2313-source-packages.md).
--
-- 23.1.3.1: whether the C library is musl is asked of its headers, so that a row of a system over musl (OpenHarmony's
-- `x86_64-linux-ohos`) is configured as musl is, without a name for each such row (mcpplibs/libcxx#3).
package = {
    spec        = "1",
    namespace   = "llvm",
    name        = "libcxx",
    description = "libc++ and libc++abi as a source package: the C++ standard library compiled with the consuming program's own flags, for a hosted target whose toolchain payload cannot supply a static libc++ built for it",
    licenses    = {"Apache-2.0 WITH LLVM-exception"},
    repo        = "https://github.com/mcpplibs/libcxx",
    type        = "package",

    xpm = {
        linux = {
            ["23.1.3.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/libcxx/archive/refs/tags/23.1.3.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libcxx/releases/download/23.1.3.1/libcxx-23.1.3.1.tar.gz",
                },
                sha256 = "e47a563f4adfcf6397fa553016a0d70c127186dfa9abc314df12efa110ad7542",
            },
            ["23.1.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/libcxx/archive/refs/tags/23.1.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libcxx/releases/download/23.1.3/libcxx-23.1.3.tar.gz",
                },
                sha256 = "e65917ecf63e9496312093d39f6bfbfeda923977c0c17c58772b534e79127f83",
            },
            ["22.1.8.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/libcxx/archive/refs/tags/22.1.8.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libcxx/releases/download/22.1.8.3/libcxx-22.1.8.3.tar.gz",
                },
                sha256 = "b73607978b37202c89f68bc3151c07d19d1925bb454adb2c10607b601f15071a",
            },
            ["22.1.8.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/libcxx/archive/refs/tags/22.1.8.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libcxx/releases/download/22.1.8.2/libcxx-22.1.8.2.tar.gz",
                },
                sha256 = "c4cdbeb0d44db9a261fd246e2d4b4247980fa958f17f8101f78bc4e419390bb7",
            },
            ["22.1.8.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/libcxx/archive/refs/tags/22.1.8.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libcxx/releases/download/22.1.8.1/libcxx-22.1.8.1.tar.gz",
                },
                sha256 = "829f9cc00d21262b24244ddbb195aed632941f68eaf51c9c7bae835e8e149f0e",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    -- The package's own manifest, inside the tarball's wrap directory.
    mcpp = "*/mcpp.toml",
}
