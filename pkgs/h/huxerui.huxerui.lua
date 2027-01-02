-- huxerui.huxerui — the HuxerUI SDK as a native mcpp module package.
--
-- Form A: upstream carries its own `mcpp.toml`, so this descriptor declares
-- metadata and a download address and nothing else about the build. mcpp's
-- default lookup finds `<verdir>/*/mcpp.toml` inside the GitHub tag archive's
-- `HuxerUI-<version>/` wrap. `import huxerui;` is upstream's own module
-- interface (`modules/huxerui.cppm`), not one authored here.
--
-- ── 0.4.0 ─────────────────────────────────────────────────────────────────
--
-- The upstream manifest gains `!src/runtime/profiling.cpp` in `sources` and
-- drops `defines = ["HUXERUI_ENABLE_PROFILING=1"]`; its macOS `[runtime]`
-- framework list grows Contacts/CoreBluetooth/CoreLocation/EventKit/Photos.
-- None of that reaches this descriptor: Form A downloads the tag archive and
-- mcpp reads upstream's own manifest, so no build information is restated
-- here. The four direct Linux dependencies and the 36-entry GTK closure in
-- `xpm.linux.deps` are unchanged -- the v0.4.0 target table was diffed against
-- v0.3.0's and is identical down to every pin. `FlatLightThemeSpec` /
-- `FlatDarkThemeSpec` and `Color`/`Rect` used by the consumer test still
-- exist, so the member only moves its pin.
--
-- 0.4.0 has no CN mirror yet. Per SOP a new version may name the GitHub
-- release directly when the mcpp-res upload is not available; the mirror can
-- be filled in later without touching the version block.
--
-- ── 0.5.5 ─────────────────────────────────────────────────────────────────
--
-- Upstream moves `standard` to `c++23` (matching `mcpp:plugins` C++23 modules
-- and Clang's `import std;` requirement on Windows), relocates its rule
-- package to `buildtools/mcpp/huxerui-build-rules`, adds the opt-in
-- `profiling` feature (`HUXERUI_ENABLE_PROFILING=1` + `src/runtime/profiling.cpp`),
-- and adds `cpp_modules_gen` support for headers libraries. Form A requires no
-- build recipe changes here, and Linux `xpm.linux.deps` is unchanged from
-- v0.4.0 (the four direct GTK4/epoxy/glib/libsoup pins match v0.5.5's
-- `xlings.workspace`). Like 0.4.0, 0.5.5 uses the plain GitHub URL without a
-- CN mirror yet.
--
-- ── 0.7.0 / 0.7.1 / 0.8.0 / 0.9.0 / 0.9.5 / 0.9.6 / 0.9.7 / 0.10.0 ────────
--
-- This descriptor skips 0.6.0/0.6.1 (which lacked `mcpp::runtime_search_dir()`
-- after moving the 36 Linux `xlings.workspace` entries to `provision =
-- "on-request"`). Upstream fixes that in `build.mcpp` for 0.7.0 by emitting
-- `mcpp::runtime_search_dir()` for resolved xlings payload directories in
-- non-host-sysroot mode. `standard = "c++23"`, the `modules/huxerui.cppm` Form A
-- layout, and the four direct Linux GTK/epoxy/glib/libsoup pkg-config pins
-- remain unchanged from 0.5.5, so Linux `xpm.linux.deps` is unchanged. 0.9.0
-- makes Huxer Design (`HuxerLightThemeSpec` / `HuxerDarkThemeSpec`) the default
-- theme, adds optional `testing` and `windows-installer` modules, and requests
-- `xim:graphics` on demand via `mcpp::xpkg_request()` in `build.mcpp`. 0.9.5
-- adds text line height, span capsules, text geometry, and borders, and fixes
-- library `resource_namespace` propagation in `huxerui.rules`. 0.9.6 refactors
-- `huxerui.rules` while keeping dependency watches local and module interfaces
-- read-only, shortens Windows CMake library build paths, and batches Web Canvas
-- paint commands. 0.9.7 fixes Menu item alignment, Windows frame-wakeup recovery
-- and running-app installer checks, and Android keyboard viewport resize and R8
-- JNI preservation. 0.10.0 adds styled button variants, compact control density,
-- plain text fields, layout sizing refinements, and Linux GTK frame-clock
-- scheduling with GSK subtree caching. Like earlier new tags, 0.9.0+ use the
-- plain GitHub URL until a CN mirror is uploaded.
--
-- ── Two fields deliberately DISAGREE with `mcpp emit xpkg` ────────────────
--
-- Running `mcpp emit xpkg` against the v0.4.0 tag still emits `Apache-2.0`
-- and `github.com/Sunrisepeak/HuxerUI`. Both are wrong at the source and are
-- corrected here rather than copied:
--
--   * LICENSE in the v0.4.0 tree is the MIT License, verbatim, and the
--     xim-pkgindex entry for the same SDK has always said MIT. The
--     `license = "Apache-2.0"` line in upstream's mcpp.toml is a typo that
--     seven manifests in that repo share; it is being fixed upstream
--     separately. An index must not restate a licence its own artifact
--     contradicts, so this says MIT.
--   * `Sunrisepeak/HuxerUI` is the author's personal remote. The canonical
--     repository -- the one that publishes the releases this descriptor
--     downloads, and the one the README's installer URLs point at -- is
--     `HuxerUI/HuxerUI`.
--
-- Re-emitting over this file would reintroduce both, which is why the
-- "AUTO-GENERATED / do not edit by hand" banner is NOT carried here: this
-- descriptor is hand-maintained on purpose.
--
-- ── Why `xpm.linux.deps` is written out by hand ───────────────────────────
--
-- Upstream declares the GTK4 stack on the TARGET axis
-- (`[target.'cfg(linux)'.xlings.workspace]`), which is the form mcpp
-- recommends for anything the produced code is compiled or linked against --
-- and `mcpp emit xpkg` says, correctly, that it can carry no edge for it:
--
--     [target.'cfg(linux)'] declares tools (xim:cairo@1.18.4, …) and the
--     descriptor carries no edge for them: its blocks are per platform, and
--     a selector is not a platform.
--
-- A descriptor has three platform blocks; a target selector is a cfg
-- expression and does not fit in one. Consumer dependencies therefore come
-- from this file, and if they were simply omitted a consumer would resolve
-- huxerui, build it, and die at link with the GTK sonames missing.
--
-- So the closure is transcribed here, at PLATFORM level (a per-version
-- `deps` does not take effect -- the same finding compat.eui-neo and
-- compat.glx-runtime record). The 36 entries and their pins are copied
-- verbatim from the v0.4.0 tag's own mcpp.toml, which documents them as the
-- transitive .pc closure of gtk4 + epoxy + libsoup. It diffs against v0.3.0
-- only in the prose line above the table; every pin is identical. They are
-- what the package's build compiles against AND what its consumer must have,
-- so no `runtime = { … }` split applies.
--
-- Keeping this list in step with upstream's is manual until mcpp can derive
-- consumer dependencies from the target axis. A missing entry surfaces as
-- `Package <x> was not found in the pkg-config search path`, which names it.
--
-- macOS needs no payloads: upstream's platform layer binds AppKit/Metal and
-- friends through `[runtime] frameworks`, which the system SDK provides.
-- windows carries `xim:wix` because upstream declares it on the HOST axis
-- (top-level `[xlings.workspace]`) -- wix.exe runs on the build machine --
-- and that IS emitted, so it is kept as emitted.
package = {
    spec        = "1",
    namespace   = "huxerui",
    -- Atomic, per mcpp SPEC-001 §3.2: hierarchy belongs in `namespace`.
    -- mcpp reconstructs the wire key `huxerui.huxerui` from the consumer's
    -- `[dependencies.huxerui] huxerui = "..."`.
    name        = "huxerui",
    description = "HuxerUI — declarative cross-platform UI framework in C++20 (GTK4 on Linux, Win32/Direct2D, AppKit/Metal)",
    licenses    = {"MIT"},
    repo        = "https://github.com/HuxerUI/HuxerUI",
    type        = "package",

    extensions = {
        -- Form A carries no build recipe, so a new tag needs nothing but a
        -- version block: the daily updater can append it from this template.
        -- GitHub only -- the mcpp-res mirror is manual and not declared here,
        -- which is allowed for a new version.
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/HuxerUI/HuxerUI/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            -- DIRECT dependencies only -- the four modules upstream's cmake
            -- and build.mcpp actually ask pkg-config for. The rest of the GTK
            -- stack arrives through them: each xim package declares its own
            -- deps, and xlings resolves them transitively (`xlings remove
            -- pango` is REFUSED, naming `xim:gtk4` as the holder, so the
            -- reverse edges are live).
            --
            -- What this list is FOR is installation, not discovery. Discovery
            -- goes through `mcpp::xpkg_dir`, which answers from the BUILDING
            -- package's own manifest -- and upstream's mcpp.toml already
            -- declares the full closure on its target axis. So the descriptor
            -- only has to guarantee the payloads are present; naming the other
            -- 32 here would restate pins this index does not own.
            deps = {
                "xim:gtk4@4.16.13",
                "xim:libepoxy@1.5.10",
                "xim:glib@2.88.3",
                "xim:libsoup@3.6.6",
            },
            ["0.3.0"] = {
                url    = {
                    GLOBAL = "https://github.com/HuxerUI/HuxerUI/archive/refs/tags/v0.3.0.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/huxerui/releases/download/0.3.0/huxerui-0.3.0.tar.gz",
                },
                sha256 = "8b326d95015e92925229fdc1ababe4fdf32515e75764472591645622c1cfbb08",
            },
            ["0.4.0"] = {
                url = {
                    GLOBAL = "https://github.com/HuxerUI/HuxerUI/archive/refs/tags/v0.4.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/huxerui/releases/download/0.4.0/huxerui-0.4.0.tar.gz",
                },
                sha256 = "46631651105b4da2fa6651c842ce4d276334b3e06b27f93bb9c26167ec16fc38",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.5.5"] = {
                url = {
                    GLOBAL = "https://github.com/HuxerUI/HuxerUI/archive/refs/tags/v0.5.5.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/huxerui/releases/download/0.5.5/huxerui-0.5.5.tar.gz",
                },
                sha256 = "a968ab1756dc4dda56cd39495706b2e60eca333104d05b7a8e133b45285a768e",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.7.0"] = {
                url = {
                    GLOBAL = "https://github.com/HuxerUI/HuxerUI/archive/refs/tags/v0.7.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/huxerui/releases/download/0.7.0/huxerui-0.7.0.tar.gz",
                },
                sha256 = "0497e60aff5f6f2f323732c76da7d58f1d6a322b5f436e7bb2c4ecfd9323b309",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.7.1"] = {
                url = {
                    GLOBAL = "https://github.com/HuxerUI/HuxerUI/archive/refs/tags/v0.7.1.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/huxerui/releases/download/0.7.1/huxerui-0.7.1.tar.gz",
                },
                sha256 = "675cdc082f8944a0b87e1414593df0cf0120a3c77fdc267267df514fe3020699",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.8.0"] = {
                url = {
                    GLOBAL = "https://github.com/HuxerUI/HuxerUI/archive/refs/tags/v0.8.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/huxerui/releases/download/0.8.0/huxerui-0.8.0.tar.gz",
                },
                sha256 = "050f367fa52955b1143b61318893fbe7869a381cb169b6fdf733e292161089b5",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
            ["0.9.0"] = {
                url = "https://github.com/HuxerUI/HuxerUI/archive/refs/tags/v0.9.0.tar.gz",
                sha256 = "3bff520a91fc26f1d63f9e3ce000e12088bce34bc6a3809f2c9723c65d4bfc2e",
            },
            ["0.9.5"] = {
                url = "https://github.com/HuxerUI/HuxerUI/archive/refs/tags/v0.9.5.tar.gz",
                sha256 = "86c2ce2a5d8622fb6bcb4f50da0ce00508554b07ae6b0df8da709f369a843f88",
            },
            ["0.9.6"] = {
                url = "https://github.com/HuxerUI/HuxerUI/archive/refs/tags/v0.9.6.tar.gz",
                sha256 = "ef7342876f61683bd6002fdad1eed6447ead05489311888f5b2b37ef7da978de",
            },
            ["0.9.7"] = {
                url = "https://github.com/HuxerUI/HuxerUI/archive/refs/tags/v0.9.7.tar.gz",
                sha256 = "aa5eeb879c157029d02b60b6abbd678952cbfdd3e5642597daf0f6598d4ea3e3",
            },
            ["0.10.0"] = {
                url = "https://github.com/HuxerUI/HuxerUI/archive/refs/tags/v0.10.0.tar.gz",
                sha256 = "b1313abf595f33aff14c63d984b4e7782bba61733b5fcd343e54f24271045f94",
            },
        },
        macosx = { ref = "linux", deps = {} },
        -- NO `xim:wix`, and that is not an oversight.
        --
        -- `mcpp emit xpkg` emits `deps = { "xim:wix@5.0.2" }` here because
        -- upstream declares wix on the HOST axis (top-level
        -- `[xlings.workspace]`), and the host axis is the one a descriptor
        -- CAN carry. Emitted is not the same as "every consumer needs it".
        --
        -- wix.exe builds an MSI. Nothing else in the SDK touches it, the
        -- rule tolerates its absence by design --
        --
        --     inline ... wix() {
        --         const std::string root = mcpp::xpkg_dir("xim", "wix");
        --         if (root.empty()) return {};
        --
        -- and upstream's own manifest says an application that asks
        -- huxerui.rules for an installer "declares this line too". So the
        -- dependency belongs to that application, not to everyone who
        -- imports huxerui on Windows.
        --
        -- Declaring it here was also actively breaking: `xim:wix`'s
        -- install hook fails on a clean Windows runner --
        --
        --     E_INTERNAL: [wix] failed: install hook failed:
        --     tar -xf "...\xim-x-wix\5.0.2\.nupkg\wix.nupkg" -C "...\tool"
        --     ; wix installed but registered none of its declared programs
        --
        -- which took every Windows consumer of this package down with it,
        -- for a tool almost none of them would ever run. Reported against
        -- xim-pkgindex separately; this descriptor should not have been
        -- asking for it either way.
        windows = { ref = "linux", deps = {} },
    },

    -- NO `mcpp` SEGMENT, deliberately. This is shape D (external Form-A module
    -- repo): the tag archive carries `HuxerUI-<version>/mcpp.toml`, and mcpp's
    -- default lookup finds `<verdir>/*/mcpp.toml` there. `mcpp emit xpkg`
    -- prints a table-form segment aimed at the publish flow; pasting it here
    -- makes the parser read this as an INLINE (Form B) descriptor and refuse
    -- it -- `synthesised manifest missing sources (mcpp segment must declare
    -- \`sources = { ... }\`)`. imgui.lua carries the same note.
}
