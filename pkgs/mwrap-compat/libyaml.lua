-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
-- compat.libyaml — libyaml 0.2.7, C YAML 1.1 parser and emitter (MIT).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "libyaml",
    description = "C library for parsing and emitting YAML 1.1 (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/yaml/libyaml",
    type        = "package",

    xpm = {
        linux = {
            ["0.2.7"] = {
                url = {
                    GLOBAL = "https://github.com/yaml/libyaml/releases/download/0.2.7/yaml-0.2.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/libyaml/releases/download/0.2.7/libyaml-0.2.7.tar.gz",
                },
                sha256 = "0c39256b8be0fc689f5c7bfdea1bc9f3fb1fd648468fd3cc6fd375e09ffb6f13",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language        = "c++23",
        import_std      = false,
        c_standard      = "c99",
        license_files   = { "*/License" },
        include_dirs    = { "*/include" },
        cflags          = { "-DHAVE_CONFIG_H", "-DYAML_DECLARE_STATIC" },
        generated_files = {
            ["mcpp_generated/config/config.h"] = [==[
#ifndef MCPP_LIBYAML_CONFIG_H
#define MCPP_LIBYAML_CONFIG_H
#define YAML_VERSION_MAJOR 0
#define YAML_VERSION_MINOR 2
#define YAML_VERSION_PATCH 7
#define YAML_VERSION_STRING "0.2.7"
#endif
]==],
        },
        sources         = {
            "*/src/api.c",
            "*/src/dumper.c",
            "*/src/emitter.c",
            "*/src/loader.c",
            "*/src/parser.c",
            "*/src/reader.c",
            "*/src/scanner.c",
            "*/src/writer.c",
        },
        linux           = {
            include_dirs         = { "mcpp_generated/config" },
            private_include_dirs = { "mcpp_generated/config" },
            cflags               = { "-D_POSIX_C_SOURCE=200809L" },
        },
        macosx          = {
            include_dirs         = { "mcpp_generated/config" },
            private_include_dirs = { "mcpp_generated/config" },
        },
        windows         = {
            include_dirs         = { "mcpp_generated/config" },
            private_include_dirs = { "mcpp_generated/config" },
            cflags               = { "-D_CRT_SECURE_NO_WARNINGS" },
        },
        features        = {
            ["default"]   = { implies = { "staticlib" } },
            ["staticlib"] = { defines = { "YAML_DECLARE_STATIC" } },
        },
        targets         = { yaml = { kind = "lib" } },
        deps            = {},
    },
}
