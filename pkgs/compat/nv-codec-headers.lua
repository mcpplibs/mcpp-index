-- compat.nv-codec-headers — the interfaces of NVIDIA's video encoder and decoder and of CUDA, as FFmpeg keeps them.
--
-- Header-only, the same shape as `compat.vulkan-headers`. NVIDIA's own SDK is behind an agreement and a login; these are its headers
-- under the MIT licence each of them states, with the parts of CUDA that video needs written out so that no CUDA toolkit is asked for.
--
-- NOTHING IS LINKED. The functions are in the libraries of the graphics driver (`libnvidia-encode.so.1`, `nvEncodeAPI64.dll`), which a
-- program loads while it runs, and does without where there is none.
--
-- THE VERSION DECIDES WHICH DRIVERS ARE ENOUGH. A program tells the driver which version of the interface it was written for, and an older
-- driver refuses it: 12.1 is taken from 530.41 (Linux) and 531.61 (Windows) on, 13.0 from 570 on. 12.1 stays here for that reason.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "nv-codec-headers",
    description = "NVIDIA's video codec and CUDA interfaces as headers, for libraries loaded at run time",
    licenses    = {"MIT"},
    repo        = "https://github.com/FFmpeg/nv-codec-headers",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "n${version}",
            url = "https://github.com/FFmpeg/nv-codec-headers/releases/download/${tag}/nv-codec-headers-${version}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["12.1.14.1"] = {
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
                url = {
                    GLOBAL = "https://github.com/FFmpeg/nv-codec-headers/releases/download/n12.1.14.1/nv-codec-headers-12.1.14.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res-1/nv-codec-headers/releases/download/12.1.14.1/nv-codec-headers-12.1.14.1.tar.gz",
                },
                sha256 = "043e46265517855f13bcb98b3a225b2761b2a83983b1645fa1d05876f1c3a781",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = { "*/include" },
        generated_files = {
            ["mcpp_generated/nv_codec_headers_anchor.c"] =
                "int mcpp_compat_nv_codec_headers_anchor(void) { return 0; }\n",
        },
        sources = { "mcpp_generated/nv_codec_headers_anchor.c" },
        targets = { ["nv-codec-headers"] = { kind = "lib" } },
        deps    = {},
    },
}
