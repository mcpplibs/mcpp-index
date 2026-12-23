-- Upstream v0.3.0: header-only target with a trivial C anchor.
-- No verified CN mirror is available; CN clients fall back to upstream.
package = {
    spec = "1",
    namespace = "compat",
    name = "beman-execution",
    description = "Beman P2300 sender/receiver execution library (C++23 headers)",
    licenses = {"Apache-2.0 WITH LLVM-exception"},
    repo = "https://github.com/bemanproject/execution",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/bemanproject/execution/archive/refs/tags/${tag}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["0.3.0"] = {
                url = {
                    GLOBAL = "https://github.com/bemanproject/execution/archive/refs/tags/v0.3.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/beman-execution/releases/download/0.3.0/beman-execution-0.3.0.tar.gz",
                },
                sha256 = "0d39803334acca5177ce5bde306a4260eed5b4d1df8c690d4cd50144e793ac28",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
    mcpp = {
        language = "c++23",
        include_dirs = { "*/include" },
        import_std = false,
        c_standard = "c11",
        generated_files = {
            ["mcpp_generated/beman_execution_anchor.c"] = "int mcpp_compat_beman_execution_anchor(void) { return 0; }\n",
        },
        sources = { "mcpp_generated/beman_execution_anchor.c" },
        targets = { ["beman_execution_headers"] = { kind = "lib" } },
        deps = { },
    },
}
