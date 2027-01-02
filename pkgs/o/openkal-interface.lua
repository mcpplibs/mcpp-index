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
            ["0.10.15"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.15.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.15/openkal-image-0.10.15.tar.gz",
                },
                sha256 = "5363f43ce0e7b87bff3a57ef3da829df86dd62b2b1874c643787b2f34e04a873",
            },
            ["0.10.14"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.14.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.14/openkal-image-0.10.14.tar.gz",
                },
                sha256 = "d3cd79d528d079a02f7ce7a3a655171b1086608a9a04d0d9e321afa947b78f6f",
            },
            ["0.10.13"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.13.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.13/openkal-image-0.10.13.tar.gz",
                },
                sha256 = "e778bc1f6faff94133e8ca0b3c77a5b81e25b9791003ba78a0e41ab9d1efb1f9",
            },
            ["0.10.12"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.12.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.12/openkal-image-0.10.12.tar.gz",
                },
                sha256 = "da42676bbf559d08e30c9822261fae5b863259fee23d327ccc623bb4df9552b1",
            },
            ["0.10.11"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.11.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.11/openkal-image-0.10.11.tar.gz",
                },
                sha256 = "a9f8636881b9d419cfd66046071181c22ba4df499cc5b715ffaafcc83aa228a5",
            },
            ["0.10.10"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.10.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.10/openkal-image-0.10.10.tar.gz",
                },
                sha256 = "a6b517cf7ff040ad2cfed3e2c419d97379aa1372965bf2c1bc8ab5d3c8f0ed1b",
            },
            ["0.10.9"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.9.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.9/openkal-image-0.10.9.tar.gz",
                },
                sha256 = "c3ad761ea91e3b237abed861f0ff5bb9fbd9914a046a314848b7678cf73c5c1a",
            },
            ["0.10.8"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.8.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.8/openkal-image-0.10.8.tar.gz",
                },
                sha256 = "19768ef962fc27c70a6d835e1144c9fb2089194beef5838bcb76868b513a7ef5",
            },
            ["0.10.7"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.7.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.7/openkal-image-0.10.7.tar.gz",
                },
                sha256 = "3fd4f044bb5422fa056884c5fd97f1916ba59822def288dc3fdd203b62ee7a4e",
            },
            ["0.10.5"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.5/openkal-image-0.10.5.tar.gz",
                },
                sha256 = "968c91ed239fe48fce49c782e2b8d32f6af7ffd202e014ff07d5f17f44986c2a",
            },
            ["0.10.4"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.4/openkal-image-0.10.4.tar.gz",
                },
                sha256 = "fd770f4753e5cf597e3ae190276d5389538cdc9169a6037343b4c6477cea50e2",
            },
            ["0.10.3"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.3/openkal-image-0.10.3.tar.gz",
                },
                sha256 = "aef6161dcf016cdcae3a3a15c4306517924489d7abf008cb8fbef3f92204a306",
            },
            ["0.10.2"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-image/archive/refs/tags/0.10.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-image/releases/download/0.10.2/openkal-image-0.10.2.tar.gz",
                },
                sha256 = "56face42cfe5576451e2c3d63d76dc9a784847d3398f5c011af7cec1d69e1cc9",
            },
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
