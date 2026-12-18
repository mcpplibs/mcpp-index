-- TinyGLTF 3.1.0 is a built-in module of the official mwrap collection.
-- Forward to its feature so both spellings share one implementation and one C runtime.
package = {
    spec = "1",
    namespace = "mcpplibs.mwrap",
    name = "tinygltf",
    description = "TinyGLTF 3.1.0 C++23 module for glTF 2.0 and GLB, provided by the mwrap collection",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/mcpplibs/mwrap",
    type = "package",
    xpm = {
        linux = {
            ["3.1.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/mwrap/archive/refs/tags/v2026.12.18.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap/releases/download/2026.12.18.2/mwrap-2026.12.18.2.tar.gz",
                },
                sha256 = "c6b70b878af1ae78957e0f5db5b4083f79fda9c6c6ed715612b3eac366710ec0",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
    mcpp = {
        language = "c++23",
        -- The index requires a source. The collection owns both TinyGLTF module units.
        generated_files = {
            ["mcpp_generated/tinygltf.cpp"] = "import mcpplibs.mwrap;\n",
        },
        sources = { "mcpp_generated/tinygltf.cpp" },
        targets = { tinygltf = { kind = "lib" } },
        deps = { ["mcpplibs.mwrap"] = ">=2026.12.17.1,<=2026.12.18.2" },
        features = {
            default = { implies = { "tinygltf" } },
            tinygltf = { implies = { "mcpplibs.mwrap/tinygltf" } },
            fs = { implies = { "mcpplibs.mwrap/tinygltf-fs" } },
        },
    },
}
