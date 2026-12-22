-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
package = {
    spec = "1",
    namespace = "compat",
    name = "jsoncpp",
    description = "JsonCpp JSON parser and writer",
    licenses = { "MIT" },
    repo = "https://github.com/open-source-parsers/jsoncpp",
    type = "package",
    xpm = {
        linux = {
            ["1.9.8"] = {
                url    = {
                    GLOBAL = "https://github.com/open-source-parsers/jsoncpp/archive/refs/tags/1.9.8.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/jsoncpp/releases/download/1.9.8/jsoncpp-1.9.8.tar.gz",
                },
                sha256 = "51828cf3574281d2b79ec2a1c56a9e4c20cc1103711321ea96384cffb8d2d904",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
    mcpp = {
        language = "c++23",
        import_std = false,
        license_files = { "*/LICENSE" },
        include_dirs = { "*/include" },
        sources = { "*/src/lib_json/json_reader.cpp", "*/src/lib_json/json_value.cpp", "*/src/lib_json/json_writer.cpp" },
        targets = { jsoncpp = { kind = "lib" } },
        deps = {},
    },
}
