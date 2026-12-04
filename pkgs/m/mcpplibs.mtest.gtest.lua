-- mcpplibs.mtest.gtest --- GoogleTest speaking the mtest test protocol.
--
-- A package of mcpp-community/mtest (one tag, one archive): a test main that
-- lists, selects and reports GoogleTest's cases by the protocol, level 1.
package = {
    spec        = "1",
    namespace   = "mcpplibs.mtest",
    name        = "gtest",
    description = "GoogleTest speaking the mtest test protocol: a test main that lists, selects and reports GoogleTest's cases",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/mcpp-community/mtest",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/mcpp-community/mtest/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.11.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.11.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.11.3/mtest-v0.11.3.tar.gz",
                },
                sha256 = "da46a7361a5c7dbdcad3aab3d7e2de324bd5b8248967dd787eedf1ae6b5f529f",
            },
            ["0.11.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.11.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.11.2/mtest-v0.11.2.tar.gz",
                },
                sha256 = "1236da4c4529faaf1c4524611e653f89c7fa43868d279357ade85cf7e3fcbc4c",
            },
            ["0.11.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.11.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.11.1/mtest-v0.11.1.tar.gz",
                },
                sha256 = "69c45ff361a99fc578de9450628d86cb64996dfd9c01ff4e9fd71710ec1b3509",
            },
            ["0.11.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.11.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.11.0/mtest-v0.11.0.tar.gz",
                },
                sha256 = "457635770e34e1915b0ed87032c12f435f45a1477caaa60a4ffe9da56da7d398",
            },
            ["0.10.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.10.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.10.0/mtest-v0.10.0.tar.gz",
                },
                sha256 = "70c81ff6c6ef6a4b29918e0fa8105e87a5f5b373db584d37cb217772a733f818",
            },
            ["0.9.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.9.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.9.0/mtest-v0.9.0.tar.gz",
                },
                sha256 = "686046fff9a8b6b3f163cc6c6964605e1d195506c35277844e36852bbd42c373",
            },
            ["0.8.5"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.8.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.8.5/mtest-v0.8.5.tar.gz",
                },
                sha256 = "03629c481d282f310c8cc81e4c38fcb95de742fb13bf29ac0541d6da66e121b2",
            },
            ["0.8.4"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.8.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.8.4/mtest-v0.8.4.tar.gz",
                },
                sha256 = "842bc6e896e3fea583d643e07d90852d9031321100b593a9a794d82f7ebaf041",
            },
            ["0.8.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.8.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.8.3/mtest-v0.8.3.tar.gz",
                },
                sha256 = "f61fb09b2ddab8db8c8cd4fcfb1125306d00d6719769ca78379e4ba727a59a8c",
            },
            ["0.8.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.8.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.8.0/mtest-v0.8.0.tar.gz",
                },
                sha256 = "6ea516f470ae0aeea49039c071dda97b1403d71577539530d95fa0b959d12f26",
            },
            ["0.7.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.7.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.7.2/mtest-v0.7.2.tar.gz",
                },
                sha256 = "c4e6e3d526da16f4f0ce983e4ccf5a3470ce2e603dd49cfb779ade58dd9e705a",
            },
            ["0.7.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.7.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.7.1/mtest-v0.7.1.tar.gz",
                },
                sha256 = "4cf903fc883162c0e498946d2bcdd650ad82aa3e3c4b88f88d07a8543230fe09",
            },
            ["0.7.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.7.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.7.0/mtest-v0.7.0.tar.gz",
                },
                sha256 = "ab312f844066e6070c929be3eabee9091a903b550b8220c8c59d098e17b42bd6",
            },
            ["0.6.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.6.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.6.3/mtest-v0.6.3.tar.gz",
                },
                sha256 = "a41e5001e40098beacb92d62f92b4f09d0e5dd2113fb98eda5e949af277cbaa2",
            },
            ["0.6.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.6.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.6.0/mtest-v0.6.0.tar.gz",
                },
                sha256 = "eb90f823b4b2c6e4407110cd7c4bac290b683fdf3c1b6b471a58e9e7016b5472",
            },
            ["0.5.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.5.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.5.2/mtest-v0.5.2.tar.gz",
                },
                sha256 = "e61819239dca14d3c987f554b8c09e5bc248fdb8bba2650adb53e775db2ccf93",
            },
            ["0.5.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.5.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.5.1/mtest-v0.5.1.tar.gz",
                },
                sha256 = "48625c19d548aa4e90bf658f895fe99c10bf9316efaa3354d4cb65df9ccd7324",
            },
            ["0.5.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.5.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.5.0/mtest-v0.5.0.tar.gz",
                },
                sha256 = "586d8a2f4fb5d335583642ccc0ccfc20a0600e8886eebf07707e959bbd3e9b47",
            },
            ["0.4.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.4.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.4.1/mtest-v0.4.1.tar.gz",
                },
                sha256 = "c0a769eba5d36d5c70186fe6cb8092b2f2237b5526a694d4f14581fe81eb8c86",
            },
            ["0.4.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.4.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.4.0/mtest-v0.4.0.tar.gz",
                },
                sha256 = "9c90fc7b225a5d0dc562070cf3c2d1336a391c77b56755d62854bc38d2c88040",
            },
            ["0.3.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.3.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.3.0/mtest-v0.3.0.tar.gz",
                },
                sha256 = "b695022706d5fac107918c1d9461b953a8f462c63b78acacf52ea427e7009187",
            },
            ["0.2.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.2.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.2.0/mtest-v0.2.0.tar.gz",
                },
                sha256 = "600f52ff1b55489b012c16174fcded3dc9b9aea112377c783a2c9425072e03d2",
            },
            ["0.1.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.1.0/mtest-v0.1.0.tar.gz",
                },
                sha256 = "2e09528d97173371e0238c720cb8ac80602241f4e05d55d3acb12f21b5c95c75",
            },
            ["0.6.1"] = {
                url = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.6.1.tar.gz",
                sha256 = "6ff334cc0b0eda000391a83a765454c5a828bd21416f1d9bb38709f939c72cab",
            },
        },
        macosx = {
            ["0.11.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.11.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.11.3/mtest-v0.11.3.tar.gz",
                },
                sha256 = "da46a7361a5c7dbdcad3aab3d7e2de324bd5b8248967dd787eedf1ae6b5f529f",
            },
            ["0.11.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.11.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.11.2/mtest-v0.11.2.tar.gz",
                },
                sha256 = "1236da4c4529faaf1c4524611e653f89c7fa43868d279357ade85cf7e3fcbc4c",
            },
            ["0.11.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.11.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.11.1/mtest-v0.11.1.tar.gz",
                },
                sha256 = "69c45ff361a99fc578de9450628d86cb64996dfd9c01ff4e9fd71710ec1b3509",
            },
            ["0.11.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.11.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.11.0/mtest-v0.11.0.tar.gz",
                },
                sha256 = "457635770e34e1915b0ed87032c12f435f45a1477caaa60a4ffe9da56da7d398",
            },
            ["0.10.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.10.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.10.0/mtest-v0.10.0.tar.gz",
                },
                sha256 = "70c81ff6c6ef6a4b29918e0fa8105e87a5f5b373db584d37cb217772a733f818",
            },
            ["0.9.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.9.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.9.0/mtest-v0.9.0.tar.gz",
                },
                sha256 = "686046fff9a8b6b3f163cc6c6964605e1d195506c35277844e36852bbd42c373",
            },
            ["0.8.5"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.8.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.8.5/mtest-v0.8.5.tar.gz",
                },
                sha256 = "03629c481d282f310c8cc81e4c38fcb95de742fb13bf29ac0541d6da66e121b2",
            },
            ["0.8.4"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.8.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.8.4/mtest-v0.8.4.tar.gz",
                },
                sha256 = "842bc6e896e3fea583d643e07d90852d9031321100b593a9a794d82f7ebaf041",
            },
            ["0.8.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.8.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.8.3/mtest-v0.8.3.tar.gz",
                },
                sha256 = "f61fb09b2ddab8db8c8cd4fcfb1125306d00d6719769ca78379e4ba727a59a8c",
            },
            ["0.8.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.8.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.8.0/mtest-v0.8.0.tar.gz",
                },
                sha256 = "6ea516f470ae0aeea49039c071dda97b1403d71577539530d95fa0b959d12f26",
            },
            ["0.7.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.7.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.7.2/mtest-v0.7.2.tar.gz",
                },
                sha256 = "c4e6e3d526da16f4f0ce983e4ccf5a3470ce2e603dd49cfb779ade58dd9e705a",
            },
            ["0.7.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.7.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.7.1/mtest-v0.7.1.tar.gz",
                },
                sha256 = "4cf903fc883162c0e498946d2bcdd650ad82aa3e3c4b88f88d07a8543230fe09",
            },
            ["0.7.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.7.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.7.0/mtest-v0.7.0.tar.gz",
                },
                sha256 = "ab312f844066e6070c929be3eabee9091a903b550b8220c8c59d098e17b42bd6",
            },
            ["0.6.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.6.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.6.3/mtest-v0.6.3.tar.gz",
                },
                sha256 = "a41e5001e40098beacb92d62f92b4f09d0e5dd2113fb98eda5e949af277cbaa2",
            },
            ["0.6.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.6.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.6.0/mtest-v0.6.0.tar.gz",
                },
                sha256 = "eb90f823b4b2c6e4407110cd7c4bac290b683fdf3c1b6b471a58e9e7016b5472",
            },
            ["0.5.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.5.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.5.2/mtest-v0.5.2.tar.gz",
                },
                sha256 = "e61819239dca14d3c987f554b8c09e5bc248fdb8bba2650adb53e775db2ccf93",
            },
            ["0.5.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.5.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.5.1/mtest-v0.5.1.tar.gz",
                },
                sha256 = "48625c19d548aa4e90bf658f895fe99c10bf9316efaa3354d4cb65df9ccd7324",
            },
            ["0.5.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.5.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.5.0/mtest-v0.5.0.tar.gz",
                },
                sha256 = "586d8a2f4fb5d335583642ccc0ccfc20a0600e8886eebf07707e959bbd3e9b47",
            },
            ["0.4.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.4.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.4.1/mtest-v0.4.1.tar.gz",
                },
                sha256 = "c0a769eba5d36d5c70186fe6cb8092b2f2237b5526a694d4f14581fe81eb8c86",
            },
            ["0.4.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.4.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.4.0/mtest-v0.4.0.tar.gz",
                },
                sha256 = "9c90fc7b225a5d0dc562070cf3c2d1336a391c77b56755d62854bc38d2c88040",
            },
            ["0.3.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.3.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.3.0/mtest-v0.3.0.tar.gz",
                },
                sha256 = "b695022706d5fac107918c1d9461b953a8f462c63b78acacf52ea427e7009187",
            },
            ["0.2.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.2.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.2.0/mtest-v0.2.0.tar.gz",
                },
                sha256 = "600f52ff1b55489b012c16174fcded3dc9b9aea112377c783a2c9425072e03d2",
            },
            ["0.1.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.1.0/mtest-v0.1.0.tar.gz",
                },
                sha256 = "2e09528d97173371e0238c720cb8ac80602241f4e05d55d3acb12f21b5c95c75",
            },
            ["0.6.1"] = {
                url = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.6.1.tar.gz",
                sha256 = "6ff334cc0b0eda000391a83a765454c5a828bd21416f1d9bb38709f939c72cab",
            },
        },
        windows = {
            ["0.11.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.11.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.11.3/mtest-v0.11.3.tar.gz",
                },
                sha256 = "da46a7361a5c7dbdcad3aab3d7e2de324bd5b8248967dd787eedf1ae6b5f529f",
            },
            ["0.11.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.11.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.11.2/mtest-v0.11.2.tar.gz",
                },
                sha256 = "1236da4c4529faaf1c4524611e653f89c7fa43868d279357ade85cf7e3fcbc4c",
            },
            ["0.11.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.11.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.11.1/mtest-v0.11.1.tar.gz",
                },
                sha256 = "69c45ff361a99fc578de9450628d86cb64996dfd9c01ff4e9fd71710ec1b3509",
            },
            ["0.11.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.11.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.11.0/mtest-v0.11.0.tar.gz",
                },
                sha256 = "457635770e34e1915b0ed87032c12f435f45a1477caaa60a4ffe9da56da7d398",
            },
            ["0.10.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.10.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.10.0/mtest-v0.10.0.tar.gz",
                },
                sha256 = "70c81ff6c6ef6a4b29918e0fa8105e87a5f5b373db584d37cb217772a733f818",
            },
            ["0.9.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.9.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.9.0/mtest-v0.9.0.tar.gz",
                },
                sha256 = "686046fff9a8b6b3f163cc6c6964605e1d195506c35277844e36852bbd42c373",
            },
            ["0.8.5"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.8.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.8.5/mtest-v0.8.5.tar.gz",
                },
                sha256 = "03629c481d282f310c8cc81e4c38fcb95de742fb13bf29ac0541d6da66e121b2",
            },
            ["0.8.4"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.8.4.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.8.4/mtest-v0.8.4.tar.gz",
                },
                sha256 = "842bc6e896e3fea583d643e07d90852d9031321100b593a9a794d82f7ebaf041",
            },
            ["0.8.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.8.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.8.3/mtest-v0.8.3.tar.gz",
                },
                sha256 = "f61fb09b2ddab8db8c8cd4fcfb1125306d00d6719769ca78379e4ba727a59a8c",
            },
            ["0.8.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.8.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.8.0/mtest-v0.8.0.tar.gz",
                },
                sha256 = "6ea516f470ae0aeea49039c071dda97b1403d71577539530d95fa0b959d12f26",
            },
            ["0.7.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.7.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.7.2/mtest-v0.7.2.tar.gz",
                },
                sha256 = "c4e6e3d526da16f4f0ce983e4ccf5a3470ce2e603dd49cfb779ade58dd9e705a",
            },
            ["0.7.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.7.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.7.1/mtest-v0.7.1.tar.gz",
                },
                sha256 = "4cf903fc883162c0e498946d2bcdd650ad82aa3e3c4b88f88d07a8543230fe09",
            },
            ["0.7.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.7.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.7.0/mtest-v0.7.0.tar.gz",
                },
                sha256 = "ab312f844066e6070c929be3eabee9091a903b550b8220c8c59d098e17b42bd6",
            },
            ["0.6.3"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.6.3.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.6.3/mtest-v0.6.3.tar.gz",
                },
                sha256 = "a41e5001e40098beacb92d62f92b4f09d0e5dd2113fb98eda5e949af277cbaa2",
            },
            ["0.6.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.6.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.6.0/mtest-v0.6.0.tar.gz",
                },
                sha256 = "eb90f823b4b2c6e4407110cd7c4bac290b683fdf3c1b6b471a58e9e7016b5472",
            },
            ["0.5.2"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.5.2.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.5.2/mtest-v0.5.2.tar.gz",
                },
                sha256 = "e61819239dca14d3c987f554b8c09e5bc248fdb8bba2650adb53e775db2ccf93",
            },
            ["0.5.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.5.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.5.1/mtest-v0.5.1.tar.gz",
                },
                sha256 = "48625c19d548aa4e90bf658f895fe99c10bf9316efaa3354d4cb65df9ccd7324",
            },
            ["0.5.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.5.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.5.0/mtest-v0.5.0.tar.gz",
                },
                sha256 = "586d8a2f4fb5d335583642ccc0ccfc20a0600e8886eebf07707e959bbd3e9b47",
            },
            ["0.4.1"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.4.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.4.1/mtest-v0.4.1.tar.gz",
                },
                sha256 = "c0a769eba5d36d5c70186fe6cb8092b2f2237b5526a694d4f14581fe81eb8c86",
            },
            ["0.4.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.4.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.4.0/mtest-v0.4.0.tar.gz",
                },
                sha256 = "9c90fc7b225a5d0dc562070cf3c2d1336a391c77b56755d62854bc38d2c88040",
            },
            ["0.3.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.3.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.3.0/mtest-v0.3.0.tar.gz",
                },
                sha256 = "b695022706d5fac107918c1d9461b953a8f462c63b78acacf52ea427e7009187",
            },
            ["0.2.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.2.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.2.0/mtest-v0.2.0.tar.gz",
                },
                sha256 = "600f52ff1b55489b012c16174fcded3dc9b9aea112377c783a2c9425072e03d2",
            },
            ["0.1.0"] = {
                url = {
                    GLOBAL = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.1.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/mtest/releases/download/v0.1.0/mtest-v0.1.0.tar.gz",
                },
                sha256 = "2e09528d97173371e0238c720cb8ac80602241f4e05d55d3acb12f21b5c95c75",
            },
            ["0.6.1"] = {
                url = "https://github.com/mcpp-community/mtest/archive/refs/tags/v0.6.1.tar.gz",
                sha256 = "6ff334cc0b0eda000391a83a765454c5a828bd21416f1d9bb38709f939c72cab",
            },
        },
    },

    mcpp = "*/adapters/gtest/mcpp.toml",
}
