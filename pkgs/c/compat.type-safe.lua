-- Form B inline descriptor for foonathan/type_safe.
--
-- The upstream CMake INTERFACE target exposes include/ and links the bundled
-- debug_assert header from external/debug_assert/. Keep both include roots
-- available to consumers; the package itself has no compiled component.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "type-safe",
    description = "Strongly typed wrappers and type-safe utility types for C++ (header-only)",
    licenses    = {"MIT", "Zlib"},
    repo        = "https://github.com/foonathan/type_safe",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/foonathan/type_safe/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.2.4"] = {
                url    = "https://github.com/foonathan/type_safe/archive/refs/tags/v0.2.4.tar.gz",
                sha256 = "a631d03c18c65726b3d1b7d41ac5806e9121367afe10dd2f408a2d75e144b734",
            },
        },
        macosx = {
            ["0.2.4"] = {
                url    = "https://github.com/foonathan/type_safe/archive/refs/tags/v0.2.4.tar.gz",
                sha256 = "a631d03c18c65726b3d1b7d41ac5806e9121367afe10dd2f408a2d75e144b734",
            },
        },
        windows = {
            ["0.2.4"] = {
                url    = "https://github.com/foonathan/type_safe/archive/refs/tags/v0.2.4.tar.gz",
                sha256 = "a631d03c18c65726b3d1b7d41ac5806e9121367afe10dd2f408a2d75e144b734",
            },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = { "*/include", "*/external/debug_assert" },
        generated_files = {
            ["mcpp_generated/type_safe_anchor.c"] = [==[
int mcpp_compat_type_safe_headers_anchor(void) { return 0; }
]==],
        },
        sources      = { "mcpp_generated/type_safe_anchor.c" },
        targets      = { ["type_safe"] = { kind = "lib" } },
        deps         = { },
    },
}
