-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- bdwgc, the Boehm-Demers-Weiser conservative garbage collector, with its cord library, built as upstream's
-- CMakeLists builds it by default: a static collector with threads, parallel marking, thread-local allocation,
-- disclaim and Java-style finalization, and unmapping of empty blocks. The collector is one translation unit,
-- upstream's extra/gc.c, which includes every source and lets each guard itself by system. The atomics are the
-- compiler's (GC_BUILTIN_ATOMIC), so libatomic_ops is not needed; cl.exe has none, and the package does not build
-- with it. The C++ libraries (gccpp and gctba) are not built, as upstream's default; gc_cpp.h and
-- gc_allocator.h are headers that work without them, because GC_INCLUDE_NEW makes a failed `new` of gc_cpp.h
-- throw std::bad_alloc itself instead of calling GC_throw_bad_alloc of gctba.
--
-- What CMake's probes define is fixed per system. A program that includes gc.h takes GC_THREADS, GC_NOT_DLL and
-- GC_INCLUDE_NEW from the feature `staticlib`, on by default.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "bdwgc",
    description = "Boehm-Demers-Weiser conservative garbage collector and cords (static, threads)",
    licenses    = { "Boehm-GC" },
    repo        = "https://github.com/bdwgc/bdwgc",
    type        = "package",

    xpm = {
        linux = {
            ["8.2.12"] = {
                url = {
                    GLOBAL = "https://github.com/bdwgc/bdwgc/releases/download/v8.2.12/gc-8.2.12.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/bdwgc/releases/download/8.2.12/bdwgc-8.2.12.tar.gz",
                },
                sha256 = "42e5194ad06ab6ffb806c83eb99c03462b495d979cda782f3c72c08af833cd4e",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c11",
        license_files = { "*/README.md" },
        include_dirs  = { "*/include" },
        sources       = {
            "*/extra/gc.c",
            "*/cord/cordbscs.c",
            "*/cord/cordprnt.c",
            "*/cord/cordxtra.c",
        },
        cflags        = {
            "-DGC_THREADS", "-DGC_NOT_DLL", "-DGC_BUILTIN_ATOMIC", "-DALL_INTERIOR_POINTERS",
            "-DNO_EXECUTE_PERMISSION", "-DPARALLEL_MARK", "-DTHREAD_LOCAL_ALLOC", "-DGC_GCJ_SUPPORT",
            "-DGC_ENABLE_SUSPEND_THREAD", "-DENABLE_DISCLAIM", "-DJAVA_FINALIZATION", "-DGC_ATOMIC_UNCOLLECTABLE",
            "-DUSE_MMAP", "-DUSE_MUNMAP",
        },
        linux         = {
            cflags  = {
                "-D_GNU_SOURCE", "-D_REENTRANT", "-DHANDLE_FORK", "-DHAVE_DL_ITERATE_PHDR", "-DHAVE_DLADDR",
                "-DHAVE_PTHREAD_SETNAME_NP_WITH_TID", "-fno-strict-aliasing",
            },
            ldflags = { "-pthread", "-ldl" },
        },
        macosx        = {
            cflags = {
                "-D_REENTRANT", "-DHANDLE_FORK", "-DHAVE_DLADDR", "-DHAVE_PTHREAD_SETNAME_NP_WITHOUT_TID",
                "-DNO_GETCONTEXT", "-fno-strict-aliasing",
            },
        },
        windows       = {
            cflags = {
                "-DEMPTY_GETENV_RESULTS", "-DDONT_USE_USER32_DLL", "-D_CRT_SECURE_NO_DEPRECATE", "-DNO_GETCONTEXT",
                "-DGC_MISSING_EXECINFO_H",
            },
        },
        features      = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "GC_NOT_DLL", "GC_THREADS", "GC_INCLUDE_NEW" } },
        },
        target_cfg    = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
        targets       = { gc = { kind = "lib" } },
        deps          = {},
    },
}
