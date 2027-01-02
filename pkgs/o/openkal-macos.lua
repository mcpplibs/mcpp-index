-- openkal-macos --- a second implementation.
--
-- Its purpose is as much to test the specification as to be used. A
-- specification satisfied only by the system it was written against has not
-- been shown to be portable, however many programs that system hosts.
--
-- Listed for every platform because a platform table describes availability
-- rather than applicability. A project selects this implementation with a
-- conditional dependency on cfg(os = "macos"); one that selects it elsewhere
-- fails at compile time, which is the correct place for that failure.
package = {
    spec        = "1",
    namespace   = "mcpplibs",
    name        = "openkal-macos",
    description = "An implementation of openkal for macOS, which exists as much to test the specification as to be used",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/openkal-org/openkal-macos",
    type        = "package",

    xpm = {
        linux = {
            ["0.25.14"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.14.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.14/openkal-macos-0.25.14.tar.gz",
                },
                sha256 = "5178f3f86bbe304d02de3b95f0d61be5708779216d35c2361c31c802a8eb9bda",
            },
            ["0.25.13"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.13.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.13/openkal-macos-0.25.13.tar.gz",
                },
                sha256 = "329e15716d757c888e40cb563bf85c82ff967172b8fe2a2636febc503759a50b",
            },
            ["0.25.12"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.12.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.12/openkal-macos-0.25.12.tar.gz",
                },
                sha256 = "120919b0505340e8436b1f8967f4a607b0bc0af4c20355d58150c294d849a242",
            },
            ["0.25.11"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.11.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.11/openkal-macos-0.25.11.tar.gz",
                },
                sha256 = "731814beed50196dda813222496e0c2a7c09b7eb349737fcffabd4742ecafe82",
            },
            ["0.25.10"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.10.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.10/openkal-macos-0.25.10.tar.gz",
                },
                sha256 = "96b7ce95bfe41a81728fa1d9a0057f2c8f94afbc967036e0877a71fd519e6dcd",
            },
            ["0.25.9"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.9.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.9/openkal-macos-0.25.9.tar.gz",
                },
                sha256 = "ea8e6db911e8df427237092240777d3d6571b7c91541195c3369e708a06b13f7",
            },
            ["0.25.8"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.8.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.8/openkal-macos-0.25.8.tar.gz",
                },
                sha256 = "8b4fb0a84667b14fd2fac08bbabfb8c1f0d44ac9b68a4945c0ecbf4954084904",
            },
            ["0.25.7"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.7.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.7/openkal-macos-0.25.7.tar.gz",
                },
                sha256 = "d7076fca280c3b72f62dde272802e59d801a9fe19cfc7b63e9d900045366ad66",
            },
            ["0.25.6"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.6.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.6/openkal-macos-0.25.6.tar.gz",
                },
                sha256 = "c896081a6fc10c8214f8682c5db2e5c3d193a3709bc8be78f3cdb310429eafe4",
            },
            ["0.25.4"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.4/openkal-macos-0.25.4.tar.gz",
                },
                sha256 = "ce910e08616419ee836af835a3a6d28ec275198554fda53dd7b2c64c630b8d0f",
            },
            ["0.25.3"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.3/openkal-macos-0.25.3.tar.gz",
                },
                sha256 = "d3d9ea49838c00a97651508ff069e707e37b9bd4e1738b7ef6030e5cd92c8655",
            },
            ["0.25.2"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.2/openkal-macos-0.25.2.tar.gz",
                },
                sha256 = "24501605c09ebd7ade61f60b774eed532d922328d865d9dcfcc594ef0adc6739",
            },
            ["0.25.1"] = {
                url = {
                    GLOBAL = "https://github.com/openkal-org/openkal-macos/archive/refs/tags/0.25.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.25.1/openkal-macos-0.25.1.tar.gz",
                },
                sha256 = "c591db19bc42864499c726fd71529826c908be71310cebb4af42215c6e725e21",
            },
            ["0.24.5"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.24.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.24.5/openkal-macos-0.24.5.tar.gz",
                },
                sha256 = "53113974eb5aa088a84e3409a27f5f3c3c0947e278e1f78d138ae01410b52a38",
            },
            ["0.24.4"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.24.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.24.4/openkal-macos-0.24.4.tar.gz",
                },
                sha256 = "943d4215cf3817c75f90121d8b7839b3c5ee9c837bb1506c73e12c5a2772bf34",
            },
            ["0.24.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.24.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.24.3/openkal-macos-0.24.3.tar.gz",
                },
                sha256 = "8001e4e8bab3d65df08fb637ffe0aa6675a1819713fda40b5d8eff4643338dc2",
            },
            ["0.24.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.24.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.24.2/openkal-macos-0.24.2.tar.gz",
                },
                sha256 = "2c1606f2e8e6122dec64b35fc781fb47766375822965915c6f999f6b8b265d64",
            },
            ["0.24.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.24.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.24.1/openkal-macos-0.24.1.tar.gz",
                },
                sha256 = "0faf3dafa9525df3496397d4bdfbf5ae857e6f91b14a4b6c30726cc3af7482a4",
            },
            ["0.24.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.24.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.24.0/openkal-macos-0.24.0.tar.gz",
                },
                sha256 = "e4cce945171bce7a1e69f79b19dc27c3ac49a5714873ab9a925191e4c0557517",
            },
            ["0.23.4"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.23.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.23.4/openkal-macos-0.23.4.tar.gz",
                },
                sha256 = "056b7aafbd86677194dfbf77754f0fc4fb941b748a1a8df37dd88482c2cd747d",
            },
            ["0.23.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.23.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.23.3/openkal-macos-0.23.3.tar.gz",
                },
                sha256 = "f920aedb07540944dfc62ae16f1d4de5c601574ee4ea116cb66f88945ee2beb1",
            },
            ["0.23.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.23.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.23.2/openkal-macos-0.23.2.tar.gz",
                },
                sha256 = "4258355c36fd86a0462607f055f9f75226b6ce0699748629be159160dd4fc460",
            },
            ["0.23.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.23.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.23.1/openkal-macos-0.23.1.tar.gz",
                },
                sha256 = "94b2fba4b50048dfc0bdc9cfabbbc7544c7d4bc445da3894ecf4e7bf9e608e7b",
            },
            ["0.23.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.23.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.23.0/openkal-macos-0.23.0.tar.gz",
                },
                sha256 = "b1a061939bd99b8a888182223f1e68c9a2e036266af34569d5c4307abc2d151c",
            },
            ["0.22.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.22.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.22.1/openkal-macos-0.22.1.tar.gz",
                },
                sha256 = "a6c86da8ed2c205dba9251579c2d52c235d45768f87203dc206d3f9bea4004d9",
            },
            ["0.22.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.22.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.22.0/openkal-macos-0.22.0.tar.gz",
                },
                sha256 = "341b1fe6f886ad8289da08835799382af79daf919b035c06b8c884d8a66e8415",
            },
            ["0.21.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.21.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.21.3/openkal-macos-0.21.3.tar.gz",
                },
                sha256 = "e4c3024f94941269c6482682206329591b12e394b7a705710051a3a579616e8e",
            },
            ["0.21.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.21.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.21.2/openkal-macos-0.21.2.tar.gz",
                },
                sha256 = "393ec7e317e6260ed81aa2f5e14514538297a0a5787377ab0f4eb6c1d6ce7020",
            },
            ["0.21.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.21.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.21.1/openkal-macos-0.21.1.tar.gz",
                },
                sha256 = "044e1550dcda8eebb23bac4d2f4bacb1a030eb9a7ffa28613dd4677e6f0c1043",
            },
            ["0.21.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.21.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.21.0/openkal-macos-0.21.0.tar.gz",
                },
                sha256 = "f0b372d98852ce287d97c6fd380cfa543c01682897193f1b7dbb2b4effc26491",
            },
            ["0.20.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.20.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.20.0/openkal-macos-0.20.0.tar.gz",
                },
                sha256 = "109eb37bca90a121315dab5c697ceafa8be4ee91958894691b82b57a45a827c4",
            },
            ["0.19.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.19.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.19.0/openkal-macos-0.19.0.tar.gz",
                },
                sha256 = "1cec7ae1ea5a8181c1b5fe9ed400a79fe096d503caff11290cb21b1673a5fe2a",
            },
            ["0.18.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.18.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.18.0/openkal-macos-0.18.0.tar.gz",
                },
                sha256 = "d14ec6808e6f5e580a09d57c20175aa28e4ee207ef2dcf686b1e88842ddd37ec",
            },
            ["0.17.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.17.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.17.1/openkal-macos-0.17.1.tar.gz",
                },
                sha256 = "6aea1c3aa2874ea2c56a79a778de8f29d0690302166dc526cc061192604ea5bb",
            },
            ["0.17.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.17.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.17.0/openkal-macos-0.17.0.tar.gz",
                },
                sha256 = "93f006f74536f55d2a46b130013b65f34c7f3b4dffdc32cf2942d3fd8504eb29",
            },
            ["0.16.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.16.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.16.0/openkal-macos-0.16.0.tar.gz",
                },
                sha256 = "9597ad34c49f49da7b62ef81c94bd1ce20dc7c056d897f7f5ffc94e389831c08",
            },
            ["0.15.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.15.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.15.1/openkal-macos-0.15.1.tar.gz",
                },
                sha256 = "c82067b51ebee18d1c75720054726cae2114b39349f5874467471ae78ed083b7",
            },
            ["0.15.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.15.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.15.0/openkal-macos-0.15.0.tar.gz",
                },
                sha256 = "03aabc35c948b836f79ff2a65cc4df074a8de615c5f2017728b7ad2c51495dc4",
            },
            ["0.14.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.14.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.14.1/openkal-macos-0.14.1.tar.gz",
                },
                sha256 = "3a7adcca7e0b0643f0bee488e111713f9904c0ac6b7fdb8eb414381198f2e1f0",
            },
            ["0.14.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.14.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.14.0/openkal-macos-0.14.0.tar.gz",
                },
                sha256 = "823fa17180c161831dbf4e68bb128738b955d6d4228b22c3bd75e0b826a31a9f",
            },
            ["0.13.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.13.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.13.0/openkal-macos-0.13.0.tar.gz",
                },
                sha256 = "f8a4c6fae445f9c30f41dc5ab7b6bc2b99ce5349bda6829acdb201116d409576",
            },
            ["0.12.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.12.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.12.1/openkal-macos-0.12.1.tar.gz",
                },
                sha256 = "49f43552dbdcc45a33fe7b0c93a4651e9ea29f28f1194963e3c6932a115409a5",
            },
            ["0.12.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.12.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.12.0/openkal-macos-0.12.0.tar.gz",
                },
                sha256 = "cb7e31ae3f5c5d8346df161b149b2bfdec286382cd020351a68839957a0f0b0e",
            },
            ["0.11.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.11.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.11.0/openkal-macos-0.11.0.tar.gz",
                },
                sha256 = "576356ead9a99bb299d9d8ac6e7d266064112cff1775252935922e67e6a45809",
            },
            ["0.10.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.10.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.10.0/openkal-macos-0.10.0.tar.gz",
                },
                sha256 = "282d0aff75e803bfacc39af3f777933c557197f0238c9b7d2d0ea7b22c9bf439",
            },
            ["0.9.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.9.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.9.1/openkal-macos-0.9.1.tar.gz",
                },
                sha256 = "e65c58bcc226d3c3d33299e008e36a2a94f06e39317b9766a92de9680bea8adb",
            },
            ["0.9.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.9.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.9.0/openkal-macos-0.9.0.tar.gz",
                },
                sha256 = "f1fc45acb73fa18c0d6a1c9eedf7ae7d15af0d88bae1559f98fd60ad6df7ca37",
            },
            ["0.8.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.8.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.8.0/openkal-macos-0.8.0.tar.gz",
                },
                sha256 = "84d3ddf2baabbfc5368e64b075373b8a4088214a74426f52b8bb630a69cf805a",
            },
            ["0.7.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.7.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.7.0/openkal-macos-0.7.0.tar.gz",
                },
                sha256 = "c724ffe3c8b672c8cb255d0826de693bc8fa22597cd8d3993bb3e657f2ce0055",
            },
            ["0.6.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.6.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.6.1/openkal-macos-0.6.1.tar.gz",
                },
                sha256 = "1511706352b5deeaddf6cb5753ae506ab55b725dce7148a1a71e1a3b889033e2",
            },
            ["0.6.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.6.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.6.0/openkal-macos-0.6.0.tar.gz",
                },
                sha256 = "e62c1317a0474830156b1cc92a992aa3ad58cba907fd66b95769b3aef03c5e25",
            },
            ["0.5.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.5.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.5.0/openkal-macos-0.5.0.tar.gz",
                },
                sha256 = "3816e752cbb7d6a5f1dc93663154fa978eacdff31dbe4224dc4b8ee045dc7c56",
            },
            ["0.4.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.4.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.4.0/openkal-macos-0.4.0.tar.gz",
                },
                sha256 = "0596e8dbbb7060f19954902c6bbff7ddd4d3f5eeb84399edc9e8b7e3964290a4",
            },
            ["0.3.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.3.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.3.4/openkal-macos-0.3.4.tar.gz",
                },
                sha256 = "cb914fafa7e8776ea9442ad04f1aeb231331daa052d9d09d6f802ae4641477ae",
            },
            ["0.3.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.3.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.3.3/openkal-macos-0.3.3.tar.gz",
                },
                sha256 = "5bd55b348e56329922fbbf49f77d097a1e7f0b4585b90d4428f3e419d13e9ff7",
            },
            ["0.3.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.3.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.3.2/openkal-macos-0.3.2.tar.gz",
                },
                sha256 = "b4e9de5e28ca44e827306ec31fb1580f1b9bc2d6af71d6dc8fafa10db1cfb2eb",
            },
            ["0.3.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.3.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.3.1/openkal-macos-0.3.1.tar.gz",
                },
                sha256 = "c9347af16af21969938cffd112abd9a2f930eab28500d15ab8cc17b236f4b766",
            },
            ["0.2.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/openkal-macos/archive/refs/tags/0.2.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openkal-macos/releases/download/0.2.0/openkal-macos-0.2.0.tar.gz",
                },
                sha256 = "459f9b11b4af0e06f8d49848389263ef6bfc542cc97491e130d3e13c53e99ab6",
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    -- The package's own manifest, inside the tarball's wrap directory.
    mcpp = "*/mcpp.toml",
}
