package = {
    spec = "1",
    namespace = "compat",
    name = "polyclipping",
    description = "Clipper (polyclipping) 2D polygon clipping and offsetting library",
    licenses = { "BSL-1.0" },
    repo = "https://sourceforge.net/projects/polyclipping/",
    type = "package",
    xpm = {
        linux = {
            ["6.4.2"] = {
                url = {
                    GLOBAL = "https://paddle-model-ecology.bj.bcebos.com/paddlex/cpp/libs/clipper_ver6.4.2.tgz",
                    CN = "https://gitcode.com/mcpp-res/polyclipping/releases/download/6.4.2/polyclipping-6.4.2.tgz",
                },
                sha256 = "54ae753a24fcac5386416ea30ac1599cac60b00c27dab0d4f66696155b01e2be",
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
        include_dirs = { "cpp" },
        sources = { "cpp/clipper.cpp" },
        license_files = { "License.txt" },
        targets = {
            ["polyclipping"] = { kind = "lib" },
        },
    },
}
