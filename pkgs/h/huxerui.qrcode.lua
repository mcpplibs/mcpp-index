-- huxerui.qrcode — HuxerUI QR code and barcode package as a native mcpp module package.
--
-- Form A: upstream carries its own `mcpp.toml` (`Lib-QRCode-0.1.1/mcpp.toml`)
-- and `build.mcpp` (vendored ZXing 3.1.1 sources + Version.h generation) and
-- exports `import huxerui.qrcode;` (`modules/qrcode.cppm`), depending on
-- `huxerui.huxerui = "0.5.5"` for transitive SDK and platform dependencies.
--
-- 0.1.1 includes `#include <cstdlib>` in `third_party/zxing/core/src/librscpp/poly.h`
-- for libc++ 23 (`std::abs`) compatibility. Plain upstream GitHub URLs are used
-- across all platforms (no CN mcpp-res mirror yet).
-- 0.1.2 uses HuxerUI 0.9.7. Earlier releases retain their original dependencies.
package = {
    spec        = "1",
    namespace   = "huxerui",
    name        = "qrcode",
    description = "QR code and barcode generation, declarative HuxerUI views, and multi-format image decoding",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/Lib-QRCode",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/Lib-QRCode/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["0.1.2"] = {
                url    = "https://github.com/HuxerUI/Lib-QRCode/archive/refs/tags/v0.1.2.tar.gz",
                sha256 = "56ad37e8a492f6a26d3262a48e3f445d68f00d75a5a51e673498648c000312ea",
            },
            ["0.1.1"] = {
                url = {
                    GLOBAL = "https://github.com/HuxerUI/Lib-QRCode/archive/refs/tags/v0.1.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/huxerui-qrcode/releases/download/0.1.1/huxerui-qrcode-0.1.1.tar.gz",
                },
                sha256 = "14fb81089e30cdd7e782cf7e971c52ace42c2da201632665010989fe6d057692",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },
}
