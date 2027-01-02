-- openkal-windows --- an implementation for a system that shares no ancestry
-- with the one openkal was first written on.
--
-- No `deps`. The interfaces it uses are the ones every installation of that
-- system already has, and it names them in the objects it produces rather than
-- on a link line, so a project that selects it needs nothing further.
--
-- The package is listed for every platform because a descriptor's platform
-- table describes availability rather than applicability. A project selects
-- this implementation with a conditional dependency on `cfg(windows)`, and a
-- project that selects it elsewhere fails at compile time, which is the correct
-- place for that failure.
package = {
    spec        = "1",
    namespace   = "mcpplibs",
    name        = "openkal-windows",
    description = "An implementation of openkal for Windows, on the Win32 interfaces and the object manager beneath them, using no C runtime symbol",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/openkal-org/openkal-windows",
    type        = "package",

    xpm = {
        linux = {
            ["0.24.18"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.18.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.18/openkal-windows-0.24.18.tar.gz",
                },
                sha256 = "71136705ce5e81d6cbc5e5b425aa21d230210d71a4a8e5928b8afb2bc55da979",
            },
            ["0.24.17"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.17.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.17/openkal-windows-0.24.17.tar.gz",
                },
                sha256 = "584aba3fa3d2f4fe917c2ee3dc5f94b76790debc371ca1d6d2bcdf1144cfe323",
            },
            ["0.24.16"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.16.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.16/openkal-windows-0.24.16.tar.gz",
                },
                sha256 = "0ca8fff4757f5d4a0fd0819f9b4d6278a1f2ea53197c0f76b2fe73d8169adece",
            },
            ["0.24.15"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.15.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.15/openkal-windows-0.24.15.tar.gz",
                },
                sha256 = "9ddb3ed5a15c1fccf823bb4f98b64fb3af18db20f2668b72ec6b6585e828e1a9",
            },
            ["0.24.14"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.14.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.14/openkal-windows-0.24.14.tar.gz",
                },
                sha256 = "eaefbaf9ecf6c119ded084f78fd3c60663f32446ad6feb0046af6f53b9071013",
            },
            ["0.24.13"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.13.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.13/openkal-windows-0.24.13.tar.gz",
                },
                sha256 = "b5770e8d00e5f2355c06863d2f97107d7fe4e1a4cc610ea280840fad16660666",
            },
            ["0.24.12"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.12.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.12/openkal-windows-0.24.12.tar.gz",
                },
                sha256 = "7137c8746a7c2cf121186ce00e5dd4b0c8e2240f1a54bef0c986c545afac5f57",
            },
            ["0.24.11"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.11.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.11/openkal-windows-0.24.11.tar.gz",
                },
                sha256 = "cdbf593aa2595db9acbfc7a8817d525a2f3f7c813cdbe50e42c4b133faa34f6d",
            },
            ["0.24.10"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.10.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.10/openkal-windows-0.24.10.tar.gz",
                },
                sha256 = "c6e9541c75ae176137299ca9fb488d1e3f77e78d65f8855f00de7bf218e9e3e8",
            },
            ["0.24.9"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.9.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.9/openkal-windows-0.24.9.tar.gz",
                },
                sha256 = "edb0dc0f38394018b3dfa9362ee2e7f386dc56ca9ffc19fa4efa0703faa3c77f",
            },
            ["0.24.8"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.8.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.8/openkal-windows-0.24.8.tar.gz",
                },
                sha256 = "0ddfda8267b56f5e04ee510fb9626a00178cc6c8acdc59bcdfaef1d410d941a0",
            },
            ["0.24.7"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.7.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.7/openkal-windows-0.24.7.tar.gz",
                },
                sha256 = "c40c060021272b46adea5102f0f9c175dd48f3cfc1b975daa56b97c524d198b4",
            },
            ["0.24.6"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.6.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.6/openkal-windows-0.24.6.tar.gz",
                },
                sha256 = "6888557e8b7538413c68daa3fa5acd59d14cbb0d5147e8d834dab599c1d4ece5",
            },
            ["0.24.5"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.5/openkal-windows-0.24.5.tar.gz",
                },
                sha256 = "2032ce982315dc3d55b34a80def7b4475d30e981712919d90c25b8c9c1950451",
            },
            ["0.24.4"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.4/openkal-windows-0.24.4.tar.gz",
                },
                sha256 = "001129185fb8c55f974b3646796cd3702b29ad4b86cec8f5c4f5fd8b564daccd",
            },
            ["0.24.3"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.3/openkal-windows-0.24.3.tar.gz",
                },
                sha256 = "703e894bf768f046b2e5d4fb61ee9f954f033a4f545f448d194ba588288a6425",
            },
            ["0.24.2"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.2/openkal-windows-0.24.2.tar.gz",
                },
                sha256 = "8c24563415764659bdcb84a0f910c6a5664199ce6944f00712957b6b2d72b49f",
            },
            ["0.24.1"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-windows/archive/refs/tags/0.24.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.24.1/openkal-windows-0.24.1.tar.gz",
                },
                sha256 = "e15807f64c924c3e7b47305d5ea6a064a4a29d1376e97e4531b0ea1d7a55fbe6",
            },
            ["0.23.6"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.23.6.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.23.6/openkal-windows-0.23.6.tar.gz",
                },
                sha256 = "f4811dfc04300cefd92bcccb60b4599c94c9d51cf028a8b2af98246279f17191",
            },
            ["0.23.5"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.23.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.23.5/openkal-windows-0.23.5.tar.gz",
                },
                sha256 = "e6e3833a77eae2705959cb336fea6985f34ee3025a1e16d2c64a9648039a9574",
            },
            ["0.23.4"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.23.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.23.4/openkal-windows-0.23.4.tar.gz",
                },
                sha256 = "5f08e034fa2b13677a7781beb44595672a97e3b51893ee0d329086fcc50fff33",
            },
            ["0.23.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.23.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.23.3/openkal-windows-0.23.3.tar.gz",
                },
                sha256 = "a651dcbf62f551219c91fed01bf271e34a319d146e4dbad90008455d29905b69",
            },
            ["0.23.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.23.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.23.2/openkal-windows-0.23.2.tar.gz",
                },
                sha256 = "dfd3027d773045a2cfd976423cf6ae3e06d099f29ad5c7588fc86c707d18b23c",
            },
            ["0.23.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.23.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.23.1/openkal-windows-0.23.1.tar.gz",
                },
                sha256 = "eb1bca0416c65ca77a7b6ad56bbbec1e791a78ec1f2621606d187fc0a52dcd19",
            },
            ["0.23.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.23.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.23.0/openkal-windows-0.23.0.tar.gz",
                },
                sha256 = "82880c2f3c0770fb33feb74031565688ad35925c05a2cad14d84899768cd7bb6",
            },
            ["0.22.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.22.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.22.2/openkal-windows-0.22.2.tar.gz",
                },
                sha256 = "2ed786294cddbceecd8aa3cfa8e347d0f3215c932856c3f3a26dad51b7c97079",
            },
            ["0.22.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.22.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.22.1/openkal-windows-0.22.1.tar.gz",
                },
                sha256 = "90970a8eaac8ea6bb9815757f670617d82f9a38ec1a7af644a2c969d2cb38ddc",
            },
            ["0.21.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.21.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.21.2/openkal-windows-0.21.2.tar.gz",
                },
                sha256 = "5935a6fced92732aa260d3b4d8231486d025b1695d6b820cdf5d16c436dd1775",
            },
            ["0.21.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.21.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.21.1/openkal-windows-0.21.1.tar.gz",
                },
                sha256 = "c220fa8f190b0a7ffa1b6b30887b1013df3acd548113c007ece86fd2ae8c0e22",
            },
            ["0.21.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.21.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.21.0/openkal-windows-0.21.0.tar.gz",
                },
                sha256 = "585370e929875f996ec0283695c3d7768ce00f4c126be1c0cbd6d40ef1cc0757",
            },
            ["0.20.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.20.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.20.0/openkal-windows-0.20.0.tar.gz",
                },
                sha256 = "ae3f469d929eaf77f9e7a679132b68c42cd570a175b27fbdc608071b8831aaa6",
            },
            ["0.19.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.19.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.19.0/openkal-windows-0.19.0.tar.gz",
                },
                sha256 = "014f0032c79853b4d3037b53525d6c70a7f60f86964ca00a040546f5fbbec9ac",
            },
            ["0.18.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.18.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.18.0/openkal-windows-0.18.0.tar.gz",
                },
                sha256 = "5d3d849ea59c8c02b0f1bb3f5c07ce8bfb0d764f1919fada42986cfb6e370a96",
            },
            ["0.17.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.17.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.17.0/openkal-windows-0.17.0.tar.gz",
                },
                sha256 = "422c79cc05094ec095af76622d603cc97e024261592c8d07aac616e2adc8e8d7",
            },
            ["0.16.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.16.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.16.0/openkal-windows-0.16.0.tar.gz",
                },
                sha256 = "aaa324dca9a6795c9ffd13bc77b351f5bc7b6f445c9f5371af352080a9a9bb0a",
            },
            ["0.15.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.15.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.15.0/openkal-windows-0.15.0.tar.gz",
                },
                sha256 = "2836fe7f645a353dd94a92219a9b3025531ee72f9cfb7d3ec903b605b7e6eb29",
            },
            ["0.14.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.14.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.14.0/openkal-windows-0.14.0.tar.gz",
                },
                sha256 = "756112f71bd4a2cadd9273dd23d07415d61def3b2ef6e0188e271c27fdc645cd",
            },
            ["0.13.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.13.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.13.3/openkal-windows-0.13.3.tar.gz",
                },
                sha256 = "f308c812f3bf72d05d9c834f186ddf6592dbb885a6a527e803e035ee07e146f2",
            },
            ["0.13.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.13.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.13.2/openkal-windows-0.13.2.tar.gz",
                },
                sha256 = "9ec12007e9f509698a863512be8eb9ce4a279171579d3341bb779f1543caf93a",
            },
            ["0.13.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.13.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.13.1/openkal-windows-0.13.1.tar.gz",
                },
                sha256 = "8bc3dd196a4f5abb6746aedbe1ada6bbc7f4e18d6c6d626dc5c8aca2a9f705f7",
            },
            ["0.13.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.13.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.13.0/openkal-windows-0.13.0.tar.gz",
                },
                sha256 = "6fc7519fbe61a11249232949fe46c66d946ae3f55c15d0146cbedd048b4edb5d",
            },
            ["0.12.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.12.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.12.0/openkal-windows-0.12.0.tar.gz",
                },
                sha256 = "5ba523c3c34a0fe2257716bab3ce5196b38b98468283e93cc90b26feb65f6d46",
            },
            ["0.11.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.11.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.11.0/openkal-windows-0.11.0.tar.gz",
                },
                sha256 = "badb7a5bb9b97f4a5b5642512beb36faf5031cadac3842bcffe5276a25daf179",
            },
            ["0.10.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.10.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.10.2/openkal-windows-0.10.2.tar.gz",
                },
                sha256 = "3e05e62340c486e742a5ffc4cd5f460732e8b6c46a7151f5aa8971512a59a722",
            },
            ["0.10.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.10.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.10.1/openkal-windows-0.10.1.tar.gz",
                },
                sha256 = "7681325d2bc4df07d6fd4417fee03e8040f968f1a594b07cdfc2a42edf83f014",
            },
            ["0.10.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.10.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.10.0/openkal-windows-0.10.0.tar.gz",
                },
                sha256 = "e51c2add03cc5ab89b981421f43c4a85b04f2f46e4c2358f3fd3aff047b43b84",
            },
            ["0.9.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.9.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.9.0/openkal-windows-0.9.0.tar.gz",
                },
                sha256 = "27122bef192b14998ba603ad54031b8c454e0ca372ce907ed5487fe5f7f33d02",
            },
            ["0.8.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.8.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.8.0/openkal-windows-0.8.0.tar.gz",
                },
                sha256 = "82151a7896007c21428f5c4162d72d131a31c71a3d9bb607d5188eee9e424b37",
            },
            ["0.7.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.7.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.7.4/openkal-windows-0.7.4.tar.gz",
                },
                sha256 = "8880b885df7426f201d1026d1d1c60d033e33c4cec3411cfae3ae9175b83f3d8",
            },
            ["0.7.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.7.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.7.3/openkal-windows-0.7.3.tar.gz",
                },
                sha256 = "e629ca05ef2ae02d80e12b2177874d835274947d5f0c09ee9ec1fc18518abb54",
            },
            ["0.7.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.7.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.7.2/openkal-windows-0.7.2.tar.gz",
                },
                sha256 = "77bb337ac1d87cfaccaa0af6dcc1264f147f1d34700a15a8a9720bad4793a7a5",
            },
            ["0.7.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.7.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.7.1/openkal-windows-0.7.1.tar.gz",
                },
                sha256 = "0686c3b0bf1b6b0c3cc96806f1bcde07f88cc4bf79dd2dc4156ddcfee9619d17",
            },
            ["0.7.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.7.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.7.0/openkal-windows-0.7.0.tar.gz",
                },
                sha256 = "9b18d20263d7541399dc7a6f6b2d3c826aa2a34e47fc19658362a028dee690cf",
            },
            ["0.6.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.6.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.6.0/openkal-windows-0.6.0.tar.gz",
                },
                sha256 = "9427383d37874acd3ca7dd51d349d082192c15f7a120fe3404100e21d62a1376",
            },
            ["0.5.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.5.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.5.0/openkal-windows-0.5.0.tar.gz",
                },
                sha256 = "6bbb6d3ed5a82d847a4b24b90ff1e2e34277560dbadffff67829312b0f47ddb9",
            },
            ["0.4.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.4.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.4.0/openkal-windows-0.4.0.tar.gz",
                },
                sha256 = "5baa87943163998f9daa7b2ca2dd258bf746bfb6764291c671adead1d45ee798",
            },
            ["0.3.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.3.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.3.0/openkal-windows-0.3.0.tar.gz",
                },
                sha256 = "99b783e7d47fce29afe86ff298a915c3255a139ba211f2c8f17199ced3820400",
            },
            ["0.2.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.2.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.2.0/openkal-windows-0.2.0.tar.gz",
                },
                sha256 = "255e15e1829cd4ccca21cf1cb0e2cc9272b5c695b2fd3482d3a3b009a182e6e4",
            },
            ["0.1.5"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.1.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.1.5/openkal-windows-0.1.5.tar.gz",
                },
                sha256 = "504a64e2561e51cb6b6b77f17dbe01237f536c079780de687d8914934a9e3ead",
            },
            ["0.1.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.1.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.1.4/openkal-windows-0.1.4.tar.gz",
                },
                sha256 = "60921c72da51f84dda2a1e761cd45c9d736f6d24e4075360a216c20109569308",
            },
            ["0.1.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.1.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.1.3/openkal-windows-0.1.3.tar.gz",
                },
                sha256 = "371ce7e54104ddad749964681dfa6fdf0c584278090d754ac95fcb3625939030",
            },
            ["0.1.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.1.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.1.2/openkal-windows-0.1.2.tar.gz",
                },
                sha256 = "4e4104301ce2dea208de3fca64679bfe2c239aa63cd85fd816065b4dadb3d8b3",
            },
            ["0.1.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-windows/archive/refs/tags/0.1.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-windows/releases/download/0.1.1/openkal-windows-0.1.1.tar.gz",
                },
                sha256 = "e4e517c80d030eacd5427e85c4431a425d098a151c263554bf79d277f360d444",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    -- The package's own manifest, inside the tarball's wrap directory.
    mcpp = "*/mcpp.toml",
}
