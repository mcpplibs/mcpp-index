-- aimol.tensorvia — C++23 module tensor library with CPU, Vulkan, CUDA and SYCL
-- backends (`import tensorvia;`).
--
-- Emitted by `mcpp emit xpkg` from the package's own manifest @ v0.3.2, then
-- hand-maintained: `name` is the single atomic segment with the namespace
-- beside it, `maintainers` stays here (mcpp.toml has no such key), and the
-- `mcpp` pointer is the literal path rather than a `*/` glob. Those edits are
-- deliberate, so the "AUTO-GENERATED / do not edit by hand" banner is not
-- carried on this file.
--
-- NO `macosx` TABLE. The CPU backend is AVX2 (`_simd_math.h` includes
-- `<immintrin.h>`), so the package's own `platforms` names linux and windows
-- only; 0.3.1 withdrew the macOS claim rather than publishing a tarball that
-- cannot compile on Apple silicon.
package = {
    spec = "1",
    namespace = "aimol",
    name = "tensorvia",
    description = "Tensorvia: C++23 module tensor library with CPU, Vulkan, CUDA and SYCL backends",
    licenses = {"MIT"},
    repo = "https://github.com/Aimol-l/Tensorvia",
    type = "package",
    maintainers = {"Aimol-l"},

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/Aimol-l/Tensorvia/releases/download/${tag}/tensorvia-${version}.tar.gz",
        },
    },

    xpm = {
        linux   = {
        ['0.3.2'] = {
            url = {
                GLOBAL = "https://github.com/Aimol-l/Tensorvia/releases/download/v0.3.2/tensorvia-0.3.2.tar.gz",
                CN = "https://gitcode.com/mcpp-res/tensorvia/releases/download/0.3.2/tensorvia-0.3.2.tar.gz",
            },
            sha256 = "f5170e419fa4b37a04f02fdd71d66332a83031c4b823f09128c0066f980b9cf5",
            -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
            revision = 1,
        },
        },
        windows = { ref = "linux" },
    },

    -- Form A: the tarball carries the library's own manifest at its root;
    -- modules, features and the build program are declared there. The release
    -- asset is `git archive v0.3.2` with no `<repo>-<tag>/` wrap layer, so the
    -- pointer is the literal path (same as gcc.libstdcxx).
    mcpp = "mcpp.toml",
}
