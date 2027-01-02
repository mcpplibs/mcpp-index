-- openkal-platform --- the platform of the ok-image targets (mcpp SPEC-013).
--
-- A data package mcpp reads: the configuration of `x86_64-openkal` and
-- `aarch64-openkal` -- their toolchain, C library, C++ and compiler run-time,
-- tools, compile and link conventions, seal, runner and carrier -- and the
-- version group of the openkal family. mcpp's target table selects it for
-- both targets, so a project for an ok image declares nothing but its
-- sources; a project selects another release with
--   [target.'cfg(os = "openkal")'] platform = "openkal-platform@<version>"
-- Read by mcpp 2026.10.27.1 and later (the package states the floor).
package = {
    spec        = "1",
    namespace   = "mcpplibs",
    name        = "openkal-platform",
    description = "The platform of ok images (<arch>-openkal): toolchain, C library and C++ run-time, tools, compile and link conventions, seal, runner and carrier, and the openkal family's version group, as one versioned statement mcpp reads",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/openkal-org/openkal-platform",
    type        = "package",

    -- The rows this platform serves, for mcpp's platform column (SPEC-013 §14): derived
    -- from the newest version's manifest by tools/platform_rows.py, never written by hand.
    platform_rows = { "aarch64-freebsd-musl", "aarch64-openkal", "i686-dos-musl", "i686-linux-musl", "i686-openkal", "i686-svr4-musl", "riscv64-linux-musl", "riscv64-none-musl", "x86_64-freebsd-musl", "x86_64-macos", "x86_64-openkal", "x86_64-uefi", "x86_64-windows-musl" },
    extensions = {
        autoupdate = {
            tag = "${version}",
            url = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.34.11"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.34.11.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.34.11/openkal-platform-0.34.11.tar.gz",
                },
                sha256 = "12c652b412488af62a88d0254022bddee121aa1d19d4adc9ef6bb0b520f836c5",
            },
            ["0.34.10"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.34.10.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.34.10/openkal-platform-0.34.10.tar.gz",
                },
                sha256 = "ba9c869c9eb84d1829d9c671cbc7cf51fd64778973a51becd6f09197056f65ce",
            },
            ["0.34.9"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.34.9.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.34.9/openkal-platform-0.34.9.tar.gz",
                },
                sha256 = "cc8f97d45434e1944af88fba842b0f34a0877ad6ac8252abd9fbc220ea4fa953",
            },
            ["0.34.8"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.34.8.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.34.8/openkal-platform-0.34.8.tar.gz",
                },
                sha256 = "9fd3e216aad415925e427f54837816241eec4f899ef6b05b776c6f5b45ed4493",
            },
            ["0.34.7"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.34.7.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.34.7/openkal-platform-0.34.7.tar.gz",
                },
                sha256 = "dfad1f9ddd40d867670efa50946d0869e9bfb2f78a3cd4b3ee9ce8bac1ad0105",
            },
            ["0.34.6"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.34.6.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.34.6/openkal-platform-0.34.6.tar.gz",
                },
                sha256 = "870e6d411f81f387d2738cc677e11867ce5fe67254a125f5c4d0c7d481e10f82",
            },
            ["0.34.5"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.34.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.34.5/openkal-platform-0.34.5.tar.gz",
                },
                sha256 = "b2d5f3d67b9e7b2cc4c640a4e8dd9229156d1122b0e0f8c5d9b9c9307facdfe0",
            },
            ["0.34.4"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.34.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.34.4/openkal-platform-0.34.4.tar.gz",
                },
                sha256 = "02a405407cbb45d50c715959614b1345225dd725c1ed175199fe3950035fb1e4",
            },
            ["0.34.3"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.34.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.34.3/openkal-platform-0.34.3.tar.gz",
                },
                sha256 = "801867ab462a6a0308ffbc069614bee0893d64e7363b03c691d44ea49a2c8d95",
            },
            ["0.34.2"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.34.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.34.2/openkal-platform-0.34.2.tar.gz",
                },
                sha256 = "6e8321febd704254cb78ce6e16aa468962f3f674570a8445464c72a6ba24dd83",
            },
            ["0.34.1"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.34.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.34.1/openkal-platform-0.34.1.tar.gz",
                },
                sha256 = "2ceeab62d5092f8d334a6d0cc0a00789230fbe62414670e02e6079af44742343",
            },
            ["0.34.0"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.34.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.34.0/openkal-platform-0.34.0.tar.gz",
                },
                sha256 = "f6f8e5823d57373d1fe86fc64205cb401888c0896109b757d8f7bf0d675809d8",
            },
            ["0.33.14"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.14.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.14/openkal-platform-0.33.14.tar.gz",
                },
                sha256 = "15369805793ece3822ce17045aeeef8ec55e0c8e80917c5211a1b62bde238e11",
            },
            ["0.33.13"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.13.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.13/openkal-platform-0.33.13.tar.gz",
                },
                sha256 = "fb60f4f7c5f7c06dc42f9950b8599a25a91eef1eb1c56a08e0958ce5598bf8eb",
            },
            ["0.33.12"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.12.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.12/openkal-platform-0.33.12.tar.gz",
                },
                sha256 = "a5ca2ff56bced3570a1fbfddd9df4ffe01f415f84dc73bc5cb66c05080024bf0",
            },
            ["0.33.11"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.11.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.11/openkal-platform-0.33.11.tar.gz",
                },
                sha256 = "369c708b1a982ad0229804f680a12f675118aae1e3f9c4e54603a32c59e469c1",
            },
            ["0.33.10"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.10.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.10/openkal-platform-0.33.10.tar.gz",
                },
                sha256 = "1700a158bf08799beaa695f1d0b60586174d9e40d9dd2ad0978952ba789705db",
            },
            ["0.33.9"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.9.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.9/openkal-platform-0.33.9.tar.gz",
                },
                sha256 = "e0501e663bb0188d38a4fa3cb58736108140d7635a537914af7cd6b41ce85a38",
            },
            ["0.33.8"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.8.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.8/openkal-platform-0.33.8.tar.gz",
                },
                sha256 = "b462227e5fe747a942a2295d7acd483f74332b13f1ddadd207ce7268f3616646",
            },
            ["0.33.7"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.7.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.7/openkal-platform-0.33.7.tar.gz",
                },
                sha256 = "bed7e7545f17764ad02c7845f5da3107e65b7a638219cca4f58760e3a3c5df12",
            },
            ["0.33.6"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.6.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.6/openkal-platform-0.33.6.tar.gz",
                },
                sha256 = "2e10f6f728d5e4e8eab24467131bf4fa4c61a05c10258b491baaf69698123e4b",
            },
            ["0.33.5"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.5/openkal-platform-0.33.5.tar.gz",
                },
                sha256 = "df1b195b8cf362a4ac684815ce9944ef160f8198f494bd086c315b11548c11c9",
            },
            ["0.33.4"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.4/openkal-platform-0.33.4.tar.gz",
                },
                sha256 = "af05b7a31f219699ead616582e482943ab70103a3848eddfaf4a9a00c60732f3",
            },
            ["0.33.3"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.3/openkal-platform-0.33.3.tar.gz",
                },
                sha256 = "744354ed453568484807b8d2867449d81d3d966d627357aa79218ad0bd59feaf",
            },
            ["0.33.2"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.2/openkal-platform-0.33.2.tar.gz",
                },
                sha256 = "91654ad7665e3bdb74d43f1960ce1c14bcde3e09967c406298a620c9ea935318",
            },
            ["0.33.1"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.1/openkal-platform-0.33.1.tar.gz",
                },
                sha256 = "439a1f91f6f35ac71d77f80f50584c88b7bf325acada5c529c54e46d45056606",
            },
            ["0.33.0"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-platform/archive/refs/tags/0.33.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.33.0/openkal-platform-0.33.0.tar.gz",
                },
                sha256 = "fefd400e29b9c661d762967f970fd8b409dcee55e71bee1f0ae18d162f5eb336",
            },
            ["0.32.6"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.32.6.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.32.6/openkal-platform-0.32.6.tar.gz",
                },
                sha256 = "cdfc5a70afd39a770d26e2eb750a35d3cade811c30ecaa59044d1365c04e88c2",
            },
            ["0.32.5"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.32.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.32.5/openkal-platform-0.32.5.tar.gz",
                },
                sha256 = "1b81c92d6d6b4cc0ed0db2ba349f1270249f96390f87f395d98b2cce5f40f1ca",
            },
            ["0.32.4"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.32.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.32.4/openkal-platform-0.32.4.tar.gz",
                },
                sha256 = "3ca5145e0102b87bf2474d8af4f28f1e2ddf1f850c1cf0be61c178038316e826",
            },
            ["0.32.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.32.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.32.3/openkal-platform-0.32.3.tar.gz",
                },
                sha256 = "7d84f51a5a770ccd1a5805e26d57161cc7127bb829167627e7384412fee8537c",
            },
            ["0.32.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.32.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.32.2/openkal-platform-0.32.2.tar.gz",
                },
                sha256 = "c6e389810762e3cca55476a822130fdc56a887d1d59cd1c328266d037f5cb475",
            },
            ["0.32.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.32.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.32.1/openkal-platform-0.32.1.tar.gz",
                },
                sha256 = "cf6ff50dba8143628ad241ecbe778988d7133216ca1a44b38452ac66de3cccec",
            },
            ["0.32.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.32.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.32.0/openkal-platform-0.32.0.tar.gz",
                },
                sha256 = "5408eed6949db16ecd7dc1606f773844d5de2d2ee2dad64b0721d0f15fe56440",
            },
            ["0.31.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.31.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.31.2/openkal-platform-0.31.2.tar.gz",
                },
                sha256 = "3014253cdad531238947a48e238a228a7c19f40cc14675077350f5b964824238",
            },
            ["0.31.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.31.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.31.1/openkal-platform-0.31.1.tar.gz",
                },
                sha256 = "0a57f3523c58da23b545de10bbe8e06823928d485c659620bda32782f5104303",
            },
            ["0.31.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.31.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.31.0/openkal-platform-0.31.0.tar.gz",
                },
                sha256 = "e45622ce75daae0f4953e1dc9f559bf01b5b9aa0163789ea3685fa5d1f339d5b",
            },
            ["0.30.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.30.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.30.1/openkal-platform-0.30.1.tar.gz",
                },
                sha256 = "9766ad47d1e5d1fe00048e061782296e7e6eb997f452357ebc3b0089a022d0a8",
            },
            ["0.30.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.30.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.30.0/openkal-platform-0.30.0.tar.gz",
                },
                sha256 = "d10ca69145cce729b739634441a79d56f64b9fe39e4b92af2d8d049be65f36e8",
            },
            ["0.29.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.29.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.29.2/openkal-platform-0.29.2.tar.gz",
                },
                sha256 = "8bef73cfd93ba7d3d11124ea6c066ceca8529b3452a9f8f7afb511a08400e0a9",
            },
            ["0.29.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.29.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.29.1/openkal-platform-0.29.1.tar.gz",
                },
                sha256 = "790eab16b65dc8522648ad5bc0c37dc43bf83526d2248a2b423f4a72c38ae1fb",
            },
            ["0.29.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.29.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.29.0/openkal-platform-0.29.0.tar.gz",
                },
                sha256 = "2efbe055542c26d36fed5b27943bcd1a8c22d3f4230dd4fab89034d50bc2e1fd",
            },
            ["0.28.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.28.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.28.1/openkal-platform-0.28.1.tar.gz",
                },
                sha256 = "8a7936308909b5adf9ce62324c005f6cdce1b864b6f5d69efbbcf881b02772e6",
            },
            ["0.28.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.28.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.28.0/openkal-platform-0.28.0.tar.gz",
                },
                sha256 = "94fe7ce6d60b76863fc44afe6eafbc671b01798bf73f726f7ecf93859e62b595",
            },
            ["0.27.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.27.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.27.1/openkal-platform-0.27.1.tar.gz",
                },
                sha256 = "82c279e10a4822967e3b134e6bef0f55b776a2347f315d13b5f0645cc0f4f44a",
            },
            ["0.27.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.27.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.27.0/openkal-platform-0.27.0.tar.gz",
                },
                sha256 = "7cb6de33226627f7fd92d1c7c6770590cac5ae923a22ed792b9182188f2be399",
            },
            ["0.26.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.26.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.26.0/openkal-platform-0.26.0.tar.gz",
                },
                sha256 = "58a5c0082bf66f53027008be5ca85903390115528f6b896c2cbf8e9cda14f78b",
            },
            ["0.25.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.25.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.25.0/openkal-platform-0.25.0.tar.gz",
                },
                sha256 = "0aa450e9db43dc5f694a6b0f0b50fa893b76abf2b5ad170679e99b4c8af74759",
            },
            ["0.24.5"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.24.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.24.5/openkal-platform-0.24.5.tar.gz",
                },
                sha256 = "6fabf0e72b9549a65e4d5aba8bee58eb88cfe49cea1ddd4694686f2faf92350b",
            },
            ["0.24.4"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.24.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.24.4/openkal-platform-0.24.4.tar.gz",
                },
                sha256 = "966a703d97c7f9acdd6c954a02d8eed23bc0ddbf9c1272a65815a2df9075724e",
            },
            ["0.24.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.24.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.24.3/openkal-platform-0.24.3.tar.gz",
                },
                sha256 = "2e9325259b95e8b4c01a652640e65a80969d38ed3fff5eeef98bbbbef7fe027d",
            },
            ["0.24.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.24.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.24.2/openkal-platform-0.24.2.tar.gz",
                },
                sha256 = "a9fc68e4b9e7ddaf546c1a8b545032710d10efcbc64ad489b1a050443746e699",
            },
            ["0.24.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.24.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.24.1/openkal-platform-0.24.1.tar.gz",
                },
                sha256 = "fe1854c370c46c255795f93a382f0ab3b0f44ef68b74a395926c3c8e8feb0a10",
            },
            ["0.24.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.24.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.24.0/openkal-platform-0.24.0.tar.gz",
                },
                sha256 = "ef194b4bd284ce5539e1962b9ac3c945ff2413e4ca6e26e7f44fc067e361b8a2",
            },
            ["0.23.7"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.23.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.23.7/openkal-platform-0.23.7.tar.gz",
                },
                sha256 = "9150f75a77cb7074ea058c8084ad7a938913900f5e4d3af6dfc87a8478436707",
            },
            ["0.23.6"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.23.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.23.6/openkal-platform-0.23.6.tar.gz",
                },
                sha256 = "51903d50b436e81047b74b460ea1e7e23be25704ab601438b160b9370a7017c2",
            },
            ["0.23.5"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.23.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.23.5/openkal-platform-0.23.5.tar.gz",
                },
                sha256 = "e533ce5c9c68ff10f8b8748312a7e25180ae691713498aa5378e9a38ff27b01e",
            },
            ["0.23.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.23.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.23.4/openkal-platform-0.23.4.tar.gz",
                },
                sha256 = "dd1ea3ae41fd0607ccb02f1dbf2fe7aced073107b8442a81f33bfe74c96454d7",
            },
            ["0.23.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.23.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.23.3/openkal-platform-0.23.3.tar.gz",
                },
                sha256 = "83968cd52726dc30522a55779c48db584ca24a986eadac18e655813da6625422",
            },
            ["0.23.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.23.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.23.2/openkal-platform-0.23.2.tar.gz",
                },
                sha256 = "d81be8ad6edef9e2adf0dd920863f6b98e4d3a9ce776d57aaeaab3cdb5744dad",
            },
            ["0.23.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.23.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.23.1/openkal-platform-0.23.1.tar.gz",
                },
                sha256 = "fcad8f53ab7d0cff3b34746fae02ce7cf8182aead191389aaafd12025b7f7d70",
            },
            ["0.23.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.23.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.23.0/openkal-platform-0.23.0.tar.gz",
                },
                sha256 = "62c9b7e6f96129d93f666465ed60b7fd4e13726d0d4febbe2b0ac26ebd15fc03",
            },
            ["0.21.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.21.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.21.1/openkal-platform-0.21.1.tar.gz",
                },
                sha256 = "c15b6c31efb27a9eddc435fa43194016bfc1f88cb9fd50ac804457bea0b892c2",
            },
            ["0.21.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.21.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.21.0/openkal-platform-0.21.0.tar.gz",
                },
                sha256 = "278792651d83e585820dd2b243ba9ca53fb7b0371f1cfed212311e2f00495448",
            },
            ["0.20.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.20.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.20.2/openkal-platform-0.20.2.tar.gz",
                },
                sha256 = "ea81abe096524d9581de8399af2a084f2423d674bf8313640cfff8641dfb74e9",
            },
            ["0.20.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.20.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.20.1/openkal-platform-0.20.1.tar.gz",
                },
                sha256 = "feee95368c431d7140c01a196c8c77dbed9dcbb4725d5c31a5eabc0c4da2181a",
            },
            ["0.20.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.20.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.20.0/openkal-platform-0.20.0.tar.gz",
                },
                sha256 = "3c5e6eaaf4cc19dc2f4baa801b42f5a730d6621e3afb34f9acd05172c7f09329",
            },
            ["0.19.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.19.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.19.2/openkal-platform-0.19.2.tar.gz",
                },
                sha256 = "526c58958f31cc55d5e29b861da57c3c528d34cb2c773a4f608cd77d9778f1db",
            },
            ["0.19.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.19.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.19.1/openkal-platform-0.19.1.tar.gz",
                },
                sha256 = "09d44014d48bc65ac1b59a7c6c8d034c4e6315c8d0d8e76657282501fd10e237",
            },
            ["0.19.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.19.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.19.0/openkal-platform-0.19.0.tar.gz",
                },
                sha256 = "90f435a8e51def20f93cbbec84f93c06ddc20f65a0b10a460d74bea4a5f26f3a",
            },
            ["0.18.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.18.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.18.0/openkal-platform-0.18.0.tar.gz",
                },
                sha256 = "8a25e101e1a7b15c41756134cb7f83d7f55864eeaa9e24a416e0fd3b0bc2f103",
            },
            ["0.17.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.17.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.17.3/openkal-platform-0.17.3.tar.gz",
                },
                sha256 = "36dcf9aa34cc664e12627176c5844bc64c2d386b576712022955c884577ba4ea",
            },
            ["0.17.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.17.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.17.2/openkal-platform-0.17.2.tar.gz",
                },
                sha256 = "e6f920b1907c1c6927e90b993ea4917620bfa1bec41ebf78b29cb79aec322038",
            },
            ["0.17.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-platform/archive/refs/tags/0.17.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-platform/releases/download/0.17.1/openkal-platform-0.17.1.tar.gz",
                },
                sha256 = "db006660fff2b34ff39dfa570774afac15b392e30ebcadd34675f88ea6a60b50",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = "*/mcpp.toml",
}
