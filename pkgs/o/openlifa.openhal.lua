-- openlifa.openhal --- the openhal specification, an OpenLifa standard, and the C++ modules that declare it.
--
-- One model for every device, a class each for displays, input, sound, GPUs, terminals and disks, and the processors and
-- devices of a virtual machine. It opens no device; an implementation is a package of its own.
--
-- No `deps'. Standard library only.
package = {
    spec        = "1",
    namespace   = "openlifa",
    name        = "openhal",
    description = "openhal: the devices a system and a desktop use --- an OpenLifa specification and its C++ modules",
    licenses    = {"Apache-2.0", "CC-BY-SA-4.0"},
    repo        = "https://github.com/openlifa/openhal",
    type        = "package",

    xpm = {
        linux = {
            ["0.7.0"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openhal/archive/refs/tags/0.7.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openhal/releases/download/0.7.0/openhal-0.7.0.tar.gz",
                },
                sha256 = "b619902ede6c5d600818fdadea27c210d4626d8ca6205ff51fdeeb826da44cb5",
            },
            ["0.8.0"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openhal/archive/refs/tags/0.8.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openhal/releases/download/0.8.0/openhal-0.8.0.tar.gz",
                },
                sha256 = "0adf1193d06f1be47ae3936d52a3562028b3b53143e8d692e7f5e5e94956d908",
            },
            ["0.8.1"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openhal/archive/refs/tags/0.8.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openhal/releases/download/0.8.1/openhal-0.8.1.tar.gz",
                },
                sha256 = "89060b9c9b8ce7b701120d237e1f842997030794d4faca46c8a384fcdb19443f",
            },
            ["0.8.3"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openhal/archive/refs/tags/0.8.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openhal/releases/download/0.8.3/openhal-0.8.3.tar.gz",
                },
                sha256 = "062cb37d5f47eb7690568adb00e0b7bf320316626d0cbae2d3952d66b87030a9",
            },
            ["0.8.4"] = {
                url    = {
                    GLOBAL = "https://github.com/openlifa/openhal/archive/refs/tags/0.8.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/openhal/releases/download/0.8.4/openhal-0.8.4.tar.gz",
                },
                sha256 = "16fd3b96028fa740d2e616fbd7b7960616807636c667066bdf483886cb857ec9",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
