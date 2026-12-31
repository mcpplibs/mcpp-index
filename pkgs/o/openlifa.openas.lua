-- openlifa.openas --- the openas specification, an OpenLifa standard, and the
-- C++ modules that declare it.
--
-- Actors and what they do with a system: who did it and for whom (the actor
-- and its delegation), the effect class of a verb, grants under a system's cap
-- and the decision for one request, and the envelope a run is reported in.
-- The modules are `openas` and `openas.conformance`, named for the
-- specification rather than the organization that publishes it.
--
-- No `deps`. Standard library only.
package = {
    spec        = "1",
    namespace   = "openlifa",
    name        = "openas",
    description = "openas: actors, effects, grants and the run envelope --- an OpenLifa specification and its C++ modules",
    licenses    = {"Apache-2.0", "CC-BY-SA-4.0"},
    repo        = "https://github.com/openlifa/openas",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "${version}",
            url = "https://github.com/openlifa/openas/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.5.0"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openas/archive/refs/tags/0.5.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openas/releases/download/0.5.0/openas-0.5.0.tar.gz",
                },
                sha256 = "599d91947c4d48862fb38d998512d926014bfa26096ca6bef72e39c023ebcb4d",
            },
            ["0.4.0"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openas/archive/refs/tags/0.4.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openas/releases/download/0.4.0/openas-0.4.0.tar.gz",
                },
                sha256 = "aeb45a07c8deddc9be487a01799a45f89219efb4001e0048e183869ce29ce439",
            },
            ["0.2.8"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openas/archive/refs/tags/0.2.8.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openas/releases/download/0.2.8/openas-0.2.8.tar.gz",
                },
                sha256 = "910a40520449fbeefcad6655256c6a549df8547bb80d7f498899332667e762c1",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.2.7"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openas/archive/refs/tags/0.2.7.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openas/releases/download/0.2.7/openas-0.2.7.tar.gz",
                },
                sha256 = "4944197db932571eeb56de9016295956c42ad5c95a63f3380fe8d485b37fce9f",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.2.6"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openas/archive/refs/tags/0.2.6.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openas/releases/download/0.2.6/openas-0.2.6.tar.gz",
                },
                sha256 = "bf578cf17eeca34e92ee4e4a016c3587add5ec173df6cb2f28f0d3e4fe3dede7",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.2.5"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openas/archive/refs/tags/0.2.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openas/releases/download/0.2.5/openas-0.2.5.tar.gz",
                },
                sha256 = "4776244151575cd127541b88ff97ad973f02c3943a78ba9cd7446de47466a567",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.2.4"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openas/archive/refs/tags/0.2.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openas/releases/download/0.2.4/openas-0.2.4.tar.gz",
                },
                sha256 = "9058bd52277dee2c1430c0be5d85d19f9741633eba05fa9b7c839600546547cd",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.2.3"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openas/archive/refs/tags/0.2.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openas/releases/download/0.2.3/openas-0.2.3.tar.gz",
                },
                sha256 = "5fc9154b78b451aaa1a6625d9b9e08d743986645c90a5c421cf9c4610f38bf9f",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.2.2"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openas/archive/refs/tags/0.2.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openas/releases/download/0.2.2/openas-0.2.2.tar.gz",
                },
                sha256 = "00d56df847e12aec45b33ce0ea10d99d3c0b7454cd5eb5e88c09885550cd1d22",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.2.1"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openas/archive/refs/tags/0.2.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openas/releases/download/0.2.1/openas-0.2.1.tar.gz",
                },
                sha256 = "dc32b374123d467b5d7344ef0ed6543bcc6072e06a2194e24317cf0b7291cf20",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.2.0"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openas/archive/refs/tags/0.2.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openas/releases/download/0.2.0/openas-0.2.0.tar.gz",
                },
                sha256 = "110f135810ec5f0878373e1bda336e04054a3805859b068b76af5e7aebf9b647",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
