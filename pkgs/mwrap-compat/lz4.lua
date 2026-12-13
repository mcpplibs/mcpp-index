-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- INCLUDE LAYOUT. Upstream installs five headers (lz4.h, lz4hc.h, lz4frame.h, lz4frame_static.h,
-- lz4file.h), but the tarball keeps them in `lib/` beside xxhash.h and xxhash.c, lz4frame's private copy
-- of xxHash. Putting `*/lib` on the include path therefore SHADOWED the real xxHash for every consumer TU:
-- with compat.lz4 in the graph, `#include <xxhash.h>` found lz4's older copy (no XXH_AVX512, XXH_NEON, ...),
-- and a program or wrapper built against compat.xxhash failed to compile. So the package ships a
-- one-line forwarder per public header through `generated_files` and exposes only the directory that holds
-- them (the compat.libaio and compat.gmp pattern). The copy also defined its functions under xxHash's own
-- names; see XXH_NAMESPACE below. The package's own sources include their neighbours in
-- quote form, which resolves next to the including .c, so they need no -I into `lib/` at all.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "lz4",
    description = "LZ4 extremely fast compression",
    licenses    = {"BSD-2-Clause"},
    repo        = "https://github.com/lz4/lz4",
    type        = "package",

    xpm = {
        linux = {
            ["1.10.0"] = {
                url    = {
                    GLOBAL = "https://github.com/lz4/lz4/archive/refs/tags/v1.10.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/lz4/releases/download/1.10.0/lz4-1.10.0.tar.gz",
                },
                sha256 = "537512904744b35e232912055ccf8ec66d768639ff3abe5788d90d792ec5f48b",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        c_standard   = "c11",
        include_dirs = {"*/mcpp/include"},
        -- XXH_NAMESPACE: lib/xxhash.c is part of upstream's SRCFILES and defines XXH32_digest, XXH64_digest, ...
        -- under xxHash's own names, so any program that also links compat.xxhash got "multiple definition".
        -- xxHash's namespace emulation prefixes every one of them (xxhash.h and lz4frame.c see the same macro),
        -- which keeps lz4's private copy private.
        cflags       = { "-D_GNU_SOURCE", "-DXXH_NAMESPACE=LZ4_" },
        sources      = {"*/lib/*.c"},
        targets      = { ["lz4"] = { kind = "lib" } },
        deps         = {},

        -- The public headers, as installed by upstream's lib/Makefile; nothing else of `lib/` is exposed.
        generated_files = {
            ["lz4-1.10.0/mcpp/include/lz4.h"] = '#pragma once\n#include "../../lib/lz4.h"\n',
            ["lz4-1.10.0/mcpp/include/lz4hc.h"] = '#pragma once\n#include "../../lib/lz4hc.h"\n',
            ["lz4-1.10.0/mcpp/include/lz4frame.h"] = '#pragma once\n#include "../../lib/lz4frame.h"\n',
            ["lz4-1.10.0/mcpp/include/lz4frame_static.h"] = '#pragma once\n#include "../../lib/lz4frame_static.h"\n',
            ["lz4-1.10.0/mcpp/include/lz4file.h"] = '#pragma once\n#include "../../lib/lz4file.h"\n',
        },
    },
}
