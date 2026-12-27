-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.qdldl — QDLDL 0.1.8, the LDL^T factorization of sparse quasidefinite matrices (Apache-2.0), the direct
-- solver of OSQP (compat.osqp), a package of its own so that a program has one copy of it. qdldl_types.h is upstream's
-- qdldl_types.h.in with double values and the index type upstream's CMake and OSQP choose: long long on 64-bit
-- targets, int elsewhere.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "qdldl",
    description = "QDLDL: LDL^T factorization of sparse quasidefinite matrices (static)",
    licenses    = { "Apache-2.0" },
    repo        = "https://github.com/osqp/qdldl",
    type        = "package",

    xpm = {
        linux = {
            ["0.1.8"] = {
                url    = {
                    GLOBAL = "https://github.com/osqp/qdldl/archive/refs/tags/v0.1.8.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/qdldl/releases/download/0.1.8/qdldl-0.1.8.tar.gz",
                },
                sha256 = "ecf113fd6ad8714f16289eb4d5f4d8b27842b6775b978c39def5913f983f6daa",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        c_standard      = "c99",
        license_files   = { "*/LICENSE" },
        include_dirs    = { "*/include", "mcpp_generated/include" },
        generated_files = {
            ["mcpp_generated/include/qdldl_types.h"] = [==[
/* Written by compat.qdldl from upstream's qdldl_types.h.in. */
#ifndef QDLDL_TYPES_H
#define QDLDL_TYPES_H

#ifdef __cplusplus
extern "C" {
#endif

#include <limits.h>

#if defined(_WIN64) || defined(__LP64__)
typedef long long QDLDL_int;
#define QDLDL_INT_MAX LLONG_MAX
#define QDLDL_LONG
#else
typedef int QDLDL_int;
#define QDLDL_INT_MAX INT_MAX
#endif
typedef double        QDLDL_float;
typedef unsigned char QDLDL_bool;

#ifdef __cplusplus
}
#endif

#endif
]==],
            ["mcpp_generated/include/qdldl_version.h"] = [==[
/* Written by compat.qdldl from upstream's qdldl_version.h.in. */
#ifndef QDLDL_VERSION_H_
#define QDLDL_VERSION_H_

#define QDLDL_VERSION_MAJOR 0
#define QDLDL_VERSION_MINOR 1
#define QDLDL_VERSION_PATCH 8

#endif
]==],
        },
        sources         = { "*/src/qdldl.c" },
        targets         = { qdldl = { kind = "lib" } },
        deps            = {},
    },
}
