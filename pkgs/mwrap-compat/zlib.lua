-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "zlib",
    description = "A compression library",
    licenses    = {"Zlib"},
    repo        = "https://github.com/madler/zlib",
    type        = "package",

    xpm = {
        linux = {
            ["1.3.2"] = {
                url    = {
                    GLOBAL = "https://github.com/madler/zlib/archive/refs/tags/v1.3.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/zlib/releases/download/1.3.2/zlib-1.3.2.tar.gz",
                },
                sha256 = "b99a0b86c0ba9360ec7e78c4f1e43b1cbdf1e6936c8fa0f6835c0cd694a495a1",
            },
            ["1.4"] = {
                mcpp_prebuilt = "xim:zlib-dev@1.4",
                url    = {
                    GLOBAL = "https://github.com/madler/zlib/archive/refs/tags/v1.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/zlib/releases/download/1.4/zlib-1.4.tar.gz",
                },
                sha256 = "4331355048e286908260fdbeaa0b8cf75ceaf2907c75855a093a6487c7032aaa",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = {"*", "mcpp_generated/include"},
        -- GCC/Clang-only, safe unconditionally: the header's own guard
        -- (`#if !defined(_WIN32)`) is the real platform test, this placement
        -- is not. It used to sit only in the linux/macosx blocks below,
        -- because on native Windows _WIN32 is always true and the header
        -- defines nothing there -- and on Windows with musl as the C library
        -- (an openkal graph) _WIN32 used to be true too, so a `target_cfg`
        -- carried a hand-written `-U_WIN32 -include unistd.h` to reach the
        -- same POSIX-shaped compile that Linux and macOS already got from
        -- this same header. openkal-musl now declares `[c-abi] presents =
        -- "posix"` (design:
        -- openkal/.agents/docs/2026-09-18-openkal-c-environment-and-personalities-design.md
        -- §3.2), and mcpp realises that declaration for the whole target, so
        -- _WIN32 is simply absent there to begin with; this one line, applied
        -- everywhere, now reaches openkal-Windows exactly as it already
        -- reaches Linux and macOS, and the `target_cfg` is withdrawn rather
        -- than reproduced. zconf.h computes z_off_t as `off_t`
        -- wherever this header's guard is open; where it is not, as `long long`
        -- up to 1.3.2 and as `long` from 1.4.
        --
        -- This `cflags` is package-private: it reaches zlib's own
        -- translation units (gzlib.c, zutil.c, ...) but not a consumer
        -- compiling zlib.h (verified against tests/examples/zlib's
        -- compile_commands.json -- the flag is absent from tests/zlib.cpp's
        -- own command line). A consumer whose C library defines
        -- _LARGEFILE64_SOURCE (every C++ translation unit on Linux and
        -- Emscripten, through _GNU_SOURCE) still arrives at `off_t`. One
        -- that does not (openkal-Windows, strict ISO C) takes the fallback,
        -- which agrees with the library's `off_t` on LP64, what every target
        -- this index measures is (x86_64-linux-gnu, x86_64-windows-gnu; see
        -- tests/openkal/pins.toml and the platforms xpm above). On native
        -- Windows both sides skip this header's definition and agree: `long
        -- long` up to 1.3.2, `long` from 1.4, upstream's change. On an ILP32
        -- target with a 64-bit off_t such a consumer and the library would
        -- disagree, silently, in the type gzseek/gztell pass across the
        -- package boundary. Rule 3 of docs/openkal-compat.md is exactly this
        -- situation (a macro that changes a public header's declaration and
        -- cannot reach the consumer), and rule 4 is why tests/examples/zlib
        -- already asserts the agreement at run time via zlibCompileFlags()
        -- against the consumer's own sizeof(z_off_t) -- add an ILP32 target
        -- to this descriptor only once that assertion has actually been run
        -- there, not on the strength of this comment. gzopen_w stays declared
        -- for a consumer and is not defined: a call to it fails at the link
        -- rather than at run time.
        cflags = { "-include", "mcpp_zlib_config.h" },
        linux = {
            cflags = { "-D_GNU_SOURCE" },
        },
        generated_files = {
            ["mcpp_generated/include/mcpp_zlib_config.h"] = "#ifndef MCPP_ZLIB_CONFIG_H\n#define MCPP_ZLIB_CONFIG_H\n#if !defined(_WIN32)\n#define Z_HAVE_UNISTD_H 1\n#endif\n#endif\n",
        },
        sources = {
            "*/adler32.c",
            "*/compress.c",
            "*/crc32.c",
            "*/deflate.c",
            "*/gzclose.c",
            "*/gzlib.c",
            "*/gzread.c",
            "*/gzwrite.c",
            "*/inflate.c",
            "*/infback.c",
            "*/inftrees.c",
            "*/inffast.c",
            "*/trees.c",
            "*/uncompr.c",
            "*/zutil.c",
        },
        -- `soname` applies when a consumer asks for `linkage = "shared"`: the library then
        -- carries the SONAME `libz.so.1`, so a prebuilt library that needs `libz.so.1`
        -- (libgio, libpng, ...) is satisfied by this one instead of loading a second zlib
        -- whose symbols collide with it (mcpp-index#270). A static consumer ignores it.
        targets = { ["zlib"] = { kind = "lib", soname = "libz.so.1" } },
        deps    = {},
    },
}
