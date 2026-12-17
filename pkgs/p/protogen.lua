-- protogen: protoc as an importable mcpp build rule, the generic,
-- protobuf-owned layer of code generation: named C++ modules (`.pb`) by
-- default, C++ headers, any protoc plugin as a parameter.
--
--   [build-dependencies]
--   mcpplibs.protogen = { version = "35.1.1" }
--
--   // build.mcpp
--   import mcpp;
--   import protogen;
--   int main() { return protogen::generate_all() ? 0 : 1; }
--
-- mcpplibs.mwrap.protobuf's `codegen` feature brings it (and protoc) with one
-- line. Its version is protobuf's: the rule, the protoc it drives and the
-- runtime the generated code links are one release. It is the rules/ package
-- of the protobuf-m release (mwrap-35.1 and mwrap-35.1.1), the same bytes as
-- pkgs/mwrap/protobuf.lua; grpcgen (pkgs/g/grpcgen.lua) is its gRPC
-- counterpart, with the same API and the gRPC plugin added.
--
-- 35.1 generates headers by default; 35.1.1 generates `addressbook.pb` modules
-- by default (and needs compat.protobuf's protoc-gen-cppm host tool).
package = {
    spec = "1",
    namespace = "mcpplibs",
    name = "protogen",
    description = "protoc as an importable mcpp build rule: named C++ modules (`.pb`), C++ headers, any protoc plugin",
    licenses = { "Apache-2.0" },
    repo = "https://github.com/mcpplibs/protobuf-m",
    type = "package",
    extensions = {
        autoupdate = {
            tag = "mwrap-${version}",
            url = "https://github.com/mcpplibs/protobuf-m/releases/download/${tag}/protobuf-m-${version}.tar.gz",
        },
    },
    xpm = {
        linux = {
            ["35.1.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/protobuf-m/releases/download/mwrap-35.1.1/protobuf-m-35.1.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-protobuf/releases/download/35.1.1/protobuf-m-35.1.1.tar.gz",
                },
                sha256 = "61f61d3bbdac7053cdafa1bfe9a2832ed136017d6d3b1fb8d32b3599dfa255e3",
            },
            ["35.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/protobuf-m/releases/download/mwrap-35.1/protobuf-m-35.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mwrap-protobuf/releases/download/35.1/protobuf-m-35.1.tar.gz",
                },
                sha256 = "26b0305e7d602e049391aa579e7e3cef17ebedff27c4ff416054c03df9c687ed",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
    mcpp = "*/rules/mcpp.toml",
}
