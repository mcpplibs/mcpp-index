-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- cpu_features, run-time detection of the instruction sets of the processor, built as upstream's CMakeLists builds
-- it. Every file of src/ guards itself by architecture and system, so one source list serves all of them. What
-- CMake's probes define is fixed per system: getauxval and dlfcn.h on Linux, sysctlbyname on macOS.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "cpu_features",
    description = "Google cpu_features: CPU feature detection at run time (static)",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/google/cpu_features",
    type        = "package",

    xpm = {
        linux = {
            ["0.11.0"] = {
                url = {
                    GLOBAL = "https://github.com/google/cpu_features/archive/refs/tags/v0.11.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/cpu_features/releases/download/0.11.0/cpu_features-0.11.0.tar.gz",
                },
                sha256 = "ab2463f2d38fcaff1ce806be8e4c91333449931f5e02009d543b2569a3fa471a",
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
        c_standard    = "c99",
        license_files = { "*/LICENSE" },
        include_dirs  = { "*/include" },
        cflags        = { "-DSTACK_LINE_READER_BUFFER_SIZE=1024" },
        sources       = { "*/src/*.c" },
        linux         = {
            cflags = { "-D_DEFAULT_SOURCE", "-DHAVE_STRONG_GETAUXVAL", "-DHAVE_DLFCN_H" },
        },
        macosx        = {
            cflags = { "-DHAVE_SYSCTLBYNAME" },
        },
        target_cfg    = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
        targets       = { cpu_features = { kind = "lib" } },
        deps          = {},
    },
}
