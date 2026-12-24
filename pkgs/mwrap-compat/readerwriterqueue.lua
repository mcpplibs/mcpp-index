-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.readerwriterqueue — Header-only C++ single-producer single-consumer lock-free queue (BSD-2-Clause).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "readerwriterqueue",
    description = "Fast single-producer, single-consumer lock-free queue for C++ (header-only)",
    licenses    = { "BSD-2-Clause", "Zlib" },   -- Zlib: the semaphore in atomicops.h
    repo        = "https://github.com/cameron314/readerwriterqueue",
    type        = "package",

    xpm = {
        linux = {
            ["1.0.7"] = {
                url = {
                    GLOBAL = "https://github.com/cameron314/readerwriterqueue/archive/refs/tags/v1.0.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/readerwriterqueue/releases/download/1.0.7/readerwriterqueue-1.0.7.tar.gz",
                },
                sha256 = "532224ed052bcd5f4c6be0ed9bb2b8c88dfe7e26e3eb4dd9335303b059df6691",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        license_files   = { "*/LICENSE.md" },
        -- Consumers see the public headers alone (mcpp_generated/public); the other directories are the build's own.
        include_dirs         = { "mcpp_generated/public", "*" },
        private_include_dirs = { "*" },
        generated_files = {
            ["mcpp_generated/public/readerwriterqueue.h"] = '#include "../../readerwriterqueue-1.0.7/readerwriterqueue.h"\n',
            ["mcpp_generated/public/readerwritercircularbuffer.h"] = '#include "../../readerwriterqueue-1.0.7/readerwritercircularbuffer.h"\n',
            ["mcpp_generated/public/atomicops.h"] = '#include "../../readerwriterqueue-1.0.7/atomicops.h"\n',
            ["mcpp_generated/readerwriterqueue_anchor.c"] = "int mcpp_compat_readerwriterqueue_anchor(void) { return 0; }\n",
        },
        sources         = { "mcpp_generated/readerwriterqueue_anchor.c" },
        targets         = { readerwriterqueue = { kind = "lib" } },
        deps            = {},
    },
}
