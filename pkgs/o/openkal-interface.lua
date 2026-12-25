-- openkal-interface --- the interface by which a program of Linux, macOS or Windows uses a library published
-- as an ok image (openkal-image docs/interface.md).
--
-- A member of openkal-org/openkal-image from 0.10.0 (one tag, one archive). openkal-platform names its program
-- (`[platform] interface') and `mcpp pack' runs it for a library packed as images: nothing states it in a manifest.
-- Its module, `openkal.interface', is what the build plugin openkal-bind is made of.
package = {
    spec        = "1",
    namespace   = "mcpplibs",
    name        = "openkal-interface",
    description = "The interface by which a program of Linux, macOS or Windows uses a library published as an ok image (.okso), generated from the library's own headers.",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/openkal-org/openkal-image",
    type        = "package",

    xpm = {
        linux = {
            ["0.10.1"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.1/openkal-image-0.10.1.tar.gz",
                },
                sha256 = "e2f983c9f39a373fbd1bd933eaa883d2ad7628619fd175cdd123c070ab07cd4e",
            },
            ["0.10.0"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.0/openkal-image-0.10.0.tar.gz",
                },
                sha256 = "123975f0e77860f46c198d01bc0732148a032163c7fb2b8884a667ba973e228d",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/interface/mcpp.toml",
}
