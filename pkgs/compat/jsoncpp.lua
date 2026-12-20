package = {
    spec = "1",
    namespace = "compat",
    name = "jsoncpp",
    description = "JsonCpp JSON parser and writer",
    licenses = { "MIT" },
    repo = "https://github.com/open-source-parsers/jsoncpp",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "${version}",
            url = "https://github.com/open-source-parsers/jsoncpp/archive/refs/tags/${tag}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["1.9.8"] = {
                url = "https://github.com/open-source-parsers/jsoncpp/archive/refs/tags/1.9.8.tar.gz",
                sha256 = "51828cf3574281d2b79ec2a1c56a9e4c20cc1103711321ea96384cffb8d2d904",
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
