-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- backward-cpp, a header-only stack-trace printer (backward.hpp). Nothing is taken from the host: on Linux and
-- macOS the header's own choice is <unwind.h> for the frames and backtrace_symbols for their names (no
-- libdw, libbfd or libdwarf, so no source snippets), on Windows dbghelp and psapi of the SDK.
-- upstream's backward.cpp, which installs the crash handlers at start-up, is not compiled: a program that
-- wants them defines `backward::SignalHandling sh;` itself.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "backward-cpp",
    description = "backward-cpp 1.6, stack traces with readable names (header-only)",
    licenses    = { "MIT" },
    repo        = "https://github.com/bombela/backward-cpp",
    type        = "package",

    xpm = {
        linux = {
            ["1.6"] = {
                url = {
                    GLOBAL = "https://github.com/bombela/backward-cpp/archive/refs/tags/v1.6.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/backward-cpp/releases/download/1.6/backward-cpp-1.6.tar.gz",
                },
                sha256 = "c654d0923d43f1cea23d086729673498e4741fb2457e806cfaeaea7b20c97c10",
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
        license_files = { "*/LICENSE.txt" },
        -- Consumers get upstream's public header only: the archive root is private and backward.hpp is forwarded.
        include_dirs         = { "mcpp_generated/public", "*" },
        private_include_dirs = { "*" },
        generated_files = {
            ["mcpp_generated/public/backward.hpp"] =
                '#include "../../backward-cpp-1.6/backward.hpp"\n',
            ["mcpp_generated/backward_anchor.cpp"] = [==[
// backward.hpp is header-only; a static library needs one translation unit.
extern "C" int mcpp_compat_backward_anchor(void) { return 0; }
]==],
        },
        sources       = { "mcpp_generated/backward_anchor.cpp" },
        windows       = { runtime = { libraries = { "dbghelp", "psapi" } } },
        targets       = { ["backward-cpp"] = { kind = "lib" } },
        deps          = {},
    },
}
