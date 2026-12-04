-- Form A descriptor: the upstream repo ships its own mcpp.toml from
-- v0.2.1 onwards, so we omit the `mcpp` field — mcpp default-look-up
-- finds <verdir>/<repo-tag>/mcpp.toml inside the GitHub tarball wrap.
package = {
    spec        = "1",
    namespace = "mcpplibs",
    name        = "tinyhttps",
    description = "Minimal C++23 HTTP/HTTPS client with SSE streaming support",
    licenses    = {"Apache-2.0"},
    repo        = "https://github.com/mcpplibs/tinyhttps",
    type        = "package",

    xpm = {
        linux = {
            ["0.2.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.1/tinyhttps-0.2.1.tar.gz",
                },
                sha256 = "88adc68b1c1ec635c409604547fdfe8486aa1b376bad28c74858ed1f3ce5391c",
            },
            ["0.2.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.2/tinyhttps-0.2.2.tar.gz",
                },
                sha256 = "bc4cb59475826a975dd0408b59a00cf41c4aa4078a0fc2e54929bde7fb696248",
            },
            ["0.2.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.3/tinyhttps-0.2.3.tar.gz",
                },
                sha256 = "67ff75050d31157d3c35562187c9fb622e66167c98bb950cebb51db9b07ebe97",
            },
            ["0.2.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.4/tinyhttps-0.2.4.tar.gz",
                },
                sha256 = "e9aa33ca770b5a8a651907fade26d6f4dc34aa8cb6605bae9eef096d30703992",
            },
            ["0.2.5"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.5/tinyhttps-0.2.5.tar.gz",
                },
                sha256 = "87084c23d151818e35ba68821b5e54502e1f454cfa2145f246fb55637edebf93",
            },
            ["0.2.6"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.6/tinyhttps-0.2.6.tar.gz",
                },
                sha256 = "5e0bbc4b7f2021c7b042f396908ad67f0f733dbbc2d5b85f98656e3d90ee6206",
            },
            ["0.2.7"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.7/tinyhttps-0.2.7.tar.gz",
                },
                sha256 = "c8444d0974e8b743c2c842da2b656c9d4378e1a1ebed152a7099d824d28b983b",
            },
            ["0.2.8"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.8.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.8/tinyhttps-0.2.8.tar.gz",
                },
                sha256 = "a3d72396b267820405b675dd89c0889ef72605e3eedb94e000c6f48479b38001",
            },
            ["0.2.9"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.9.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.9/tinyhttps-0.2.9.tar.gz",
                },
                sha256 = "b17e0b15d2c205a2918708bcd3ac992384f1a38d03232c28f17190a1db081e54",
            },
            ["0.2.10"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.10.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.10/tinyhttps-0.2.10.tar.gz",
                },
                sha256 = "7ab1555ff465ae179579cc2d9328db11c847770f9a22148d563cd041dd8e4481",
            },
            ["0.3.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.0/tinyhttps-0.3.0.tar.gz",
                },
                sha256 = "acb4d494bae2030632f4d91e4e8420cee9aed4560e4d0a6876e85232d2ba67f9",
            },
            ["0.3.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.1/tinyhttps-0.3.1.tar.gz",
                },
                sha256 = "ba998b6053d4d662b119da308b8274058f7d9f7075c02ae0e87373a350f49ea5",
            },
            ["0.3.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.2/tinyhttps-0.3.2.tar.gz",
                },
                sha256 = "6c9af965e7e991fc262506986223bd1230758e234cdf9baff1d1ad21d971fe5b",
            },
            ["0.3.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.3/tinyhttps-0.3.3.tar.gz",
                },
                sha256 = "18ea1c333d72e02a5fd5c1486612838cc8fa102db8b3893958c8ea7b249c8a18",
            },
            ["0.3.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.4/tinyhttps-0.3.4.tar.gz",
                },
                sha256 = "26e0e496e053324e76ab7fc13f6fc6613a7e4ba498f3365575a80daf540941e9",
            },
            ["0.3.5"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.5/tinyhttps-0.3.5.tar.gz",
                },
                sha256 = "6f75f9e6a630ee44df75b1c3e5af21791f449966999cabd778586834183558a3",
            },
            ["0.3.6"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.6/tinyhttps-0.3.6.tar.gz",
                },
                sha256 = "a9d72f53a8ad88daff573657fdf3d90e8f0f877866ebbe7878cfd124894950a5",
            },
            ["0.3.7"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.7/tinyhttps-0.3.7.tar.gz",
                },
                sha256 = "b8585bc7e94f85acff0f55e30b22680f152489f622b3db270aba71fd468c9f0f",
            },
        },
        macosx = {
            ["0.2.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.1/tinyhttps-0.2.1.tar.gz",
                },
                sha256 = "88adc68b1c1ec635c409604547fdfe8486aa1b376bad28c74858ed1f3ce5391c",
            },
            ["0.2.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.2/tinyhttps-0.2.2.tar.gz",
                },
                sha256 = "bc4cb59475826a975dd0408b59a00cf41c4aa4078a0fc2e54929bde7fb696248",
            },
            ["0.2.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.3/tinyhttps-0.2.3.tar.gz",
                },
                sha256 = "67ff75050d31157d3c35562187c9fb622e66167c98bb950cebb51db9b07ebe97",
            },
            ["0.2.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.4/tinyhttps-0.2.4.tar.gz",
                },
                sha256 = "e9aa33ca770b5a8a651907fade26d6f4dc34aa8cb6605bae9eef096d30703992",
            },
            ["0.2.5"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.5/tinyhttps-0.2.5.tar.gz",
                },
                sha256 = "87084c23d151818e35ba68821b5e54502e1f454cfa2145f246fb55637edebf93",
            },
            ["0.2.6"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.6/tinyhttps-0.2.6.tar.gz",
                },
                sha256 = "5e0bbc4b7f2021c7b042f396908ad67f0f733dbbc2d5b85f98656e3d90ee6206",
            },
            ["0.2.7"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.7/tinyhttps-0.2.7.tar.gz",
                },
                sha256 = "c8444d0974e8b743c2c842da2b656c9d4378e1a1ebed152a7099d824d28b983b",
            },
            ["0.2.8"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.8.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.8/tinyhttps-0.2.8.tar.gz",
                },
                sha256 = "a3d72396b267820405b675dd89c0889ef72605e3eedb94e000c6f48479b38001",
            },
            ["0.2.9"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.9.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.9/tinyhttps-0.2.9.tar.gz",
                },
                sha256 = "b17e0b15d2c205a2918708bcd3ac992384f1a38d03232c28f17190a1db081e54",
            },
            ["0.2.10"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.10.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.10/tinyhttps-0.2.10.tar.gz",
                },
                sha256 = "7ab1555ff465ae179579cc2d9328db11c847770f9a22148d563cd041dd8e4481",
            },
            ["0.3.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.0/tinyhttps-0.3.0.tar.gz",
                },
                sha256 = "acb4d494bae2030632f4d91e4e8420cee9aed4560e4d0a6876e85232d2ba67f9",
            },
            ["0.3.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.1/tinyhttps-0.3.1.tar.gz",
                },
                sha256 = "ba998b6053d4d662b119da308b8274058f7d9f7075c02ae0e87373a350f49ea5",
            },
            ["0.3.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.2/tinyhttps-0.3.2.tar.gz",
                },
                sha256 = "6c9af965e7e991fc262506986223bd1230758e234cdf9baff1d1ad21d971fe5b",
            },
            ["0.3.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.3/tinyhttps-0.3.3.tar.gz",
                },
                sha256 = "18ea1c333d72e02a5fd5c1486612838cc8fa102db8b3893958c8ea7b249c8a18",
            },
            ["0.3.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.4/tinyhttps-0.3.4.tar.gz",
                },
                sha256 = "26e0e496e053324e76ab7fc13f6fc6613a7e4ba498f3365575a80daf540941e9",
            },
            ["0.3.5"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.5/tinyhttps-0.3.5.tar.gz",
                },
                sha256 = "6f75f9e6a630ee44df75b1c3e5af21791f449966999cabd778586834183558a3",
            },
            ["0.3.6"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.6/tinyhttps-0.3.6.tar.gz",
                },
                sha256 = "a9d72f53a8ad88daff573657fdf3d90e8f0f877866ebbe7878cfd124894950a5",
            },
            ["0.3.7"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.7/tinyhttps-0.3.7.tar.gz",
                },
                sha256 = "b8585bc7e94f85acff0f55e30b22680f152489f622b3db270aba71fd468c9f0f",
            },
        },
        windows = {
            ["0.2.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.1/tinyhttps-0.2.1.tar.gz",
                },
                sha256 = "88adc68b1c1ec635c409604547fdfe8486aa1b376bad28c74858ed1f3ce5391c",
            },
            ["0.2.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.2/tinyhttps-0.2.2.tar.gz",
                },
                sha256 = "bc4cb59475826a975dd0408b59a00cf41c4aa4078a0fc2e54929bde7fb696248",
            },
            ["0.2.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.3/tinyhttps-0.2.3.tar.gz",
                },
                sha256 = "67ff75050d31157d3c35562187c9fb622e66167c98bb950cebb51db9b07ebe97",
            },
            ["0.2.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.4/tinyhttps-0.2.4.tar.gz",
                },
                sha256 = "e9aa33ca770b5a8a651907fade26d6f4dc34aa8cb6605bae9eef096d30703992",
            },
            ["0.2.5"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.5/tinyhttps-0.2.5.tar.gz",
                },
                sha256 = "87084c23d151818e35ba68821b5e54502e1f454cfa2145f246fb55637edebf93",
            },
            ["0.2.6"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.6/tinyhttps-0.2.6.tar.gz",
                },
                sha256 = "5e0bbc4b7f2021c7b042f396908ad67f0f733dbbc2d5b85f98656e3d90ee6206",
            },
            ["0.2.7"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.7/tinyhttps-0.2.7.tar.gz",
                },
                sha256 = "c8444d0974e8b743c2c842da2b656c9d4378e1a1ebed152a7099d824d28b983b",
            },
            ["0.2.8"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.8.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.8/tinyhttps-0.2.8.tar.gz",
                },
                sha256 = "a3d72396b267820405b675dd89c0889ef72605e3eedb94e000c6f48479b38001",
            },
            ["0.2.9"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.9.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.9/tinyhttps-0.2.9.tar.gz",
                },
                sha256 = "b17e0b15d2c205a2918708bcd3ac992384f1a38d03232c28f17190a1db081e54",
            },
            ["0.2.10"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.2.10.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.2.10/tinyhttps-0.2.10.tar.gz",
                },
                sha256 = "7ab1555ff465ae179579cc2d9328db11c847770f9a22148d563cd041dd8e4481",
            },
            ["0.3.0"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.0/tinyhttps-0.3.0.tar.gz",
                },
                sha256 = "acb4d494bae2030632f4d91e4e8420cee9aed4560e4d0a6876e85232d2ba67f9",
            },
            ["0.3.1"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.1/tinyhttps-0.3.1.tar.gz",
                },
                sha256 = "ba998b6053d4d662b119da308b8274058f7d9f7075c02ae0e87373a350f49ea5",
            },
            ["0.3.2"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.2.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.2/tinyhttps-0.3.2.tar.gz",
                },
                sha256 = "6c9af965e7e991fc262506986223bd1230758e234cdf9baff1d1ad21d971fe5b",
            },
            ["0.3.3"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.3.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.3/tinyhttps-0.3.3.tar.gz",
                },
                sha256 = "18ea1c333d72e02a5fd5c1486612838cc8fa102db8b3893958c8ea7b249c8a18",
            },
            ["0.3.4"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.4.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.4/tinyhttps-0.3.4.tar.gz",
                },
                sha256 = "26e0e496e053324e76ab7fc13f6fc6613a7e4ba498f3365575a80daf540941e9",
            },
            ["0.3.5"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.5.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.5/tinyhttps-0.3.5.tar.gz",
                },
                sha256 = "6f75f9e6a630ee44df75b1c3e5af21791f449966999cabd778586834183558a3",
            },
            ["0.3.6"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.6.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.6/tinyhttps-0.3.6.tar.gz",
                },
                sha256 = "a9d72f53a8ad88daff573657fdf3d90e8f0f877866ebbe7878cfd124894950a5",
            },
            ["0.3.7"] = {
                url    = {
                    GLOBAL = "https://github.com/mcpplibs/tinyhttps/archive/refs/tags/0.3.7.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/tinyhttps/releases/download/0.3.7/tinyhttps-0.3.7.tar.gz",
                },
                sha256 = "b8585bc7e94f85acff0f55e30b22680f152489f622b3db270aba71fd468c9f0f",
            },
        },
    },
}
