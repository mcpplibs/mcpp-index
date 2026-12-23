-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.open62541-header -- <open62541.h> of open62541 1.5.11, the single-file amalgamation upstream publishes as a
-- release asset (MPL-2.0). The release has two files, open62541.h and open62541.c, and a package has one archive:
-- this one is the header, compat.open62541 builds the source against it. Use compat.open62541, which brings it.
--
-- The asset is a bare file, so install() only puts it under include/.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "open62541-header",
    description = "open62541: the amalgamated public header of the OPC UA stack",
    licenses    = { "MPL-2.0" },
    repo        = "https://github.com/open62541/open62541",
    type        = "package",

    xpm = {
        linux = {
            ["1.5.11"] = {
                url    = {
                    GLOBAL = "https://github.com/open62541/open62541/releases/download/v1.5.11/open62541.h",
                    CN     = "https://gitcode.com/mcpp-res/open62541-header/releases/download/1.5.11/open62541-header-1.5.11.h",
                },
                sha256 = "30f16cfe0930bfea830c2dcb70310957a2d68550f3ef7ac6e65b2607bae353db",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        c_standard      = "c99",
        include_dirs    = { "include" },
        -- A package needs a unit of its own; the header's code is in compat.open62541.
        generated_files = { ["mcpp_generated/header.c"] = "typedef int mcpp_open62541_header;\n" },
        sources         = { "mcpp_generated/header.c" },
        targets         = { ["open62541-header"] = { kind = "lib" } },
        deps            = {},
    },
}

import("xim.libxpkg.pkginfo")

function install()
    local include = path.join(pkginfo.install_dir(), "include")
    os.mkdir(pkginfo.install_dir())
    os.mkdir(include)
    os.cp(pkginfo.install_file(), path.join(include, "open62541.h"))
    return os.isfile(path.join(include, "open62541.h"))
end
