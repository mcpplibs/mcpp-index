# HuxerUI libraries for SDK 0.9.7

## Scope

Each package in the table belongs to the `huxerui` namespace. The version
is the library release. All 24 releases depend on `huxerui.huxerui` 0.9.7.

| Change | Version | Packages |
| --- | --- | --- |
| Add | 0.1.0 | a2ui, codeeditor, colorpicker, css, diagram, formula, icons, liquidglass, mvc, nodeeditor, skeleton, tour |
| Update | 0.1.1 | datatable, lottie, terminal |
| Update | 0.1.2 | archive, charts, git, jsruntime, localnetwork, qrcode, sqlite |
| Update | 0.2.2 | pdf |
| Update | 0.3.2 | markdown |

## Source and features

These are native mcpp libraries (Form A). Each upstream archive ships its
own `mcpp.toml`, `build.mcpp` and C++ module interface. The descriptors use
`*/mcpp.toml` so upstream controls the build and the SDK dependency.
The twelve new libraries each expose a single default library without
optional features. Archive keeps its upstream defaults for ZIP, TAR,
gzip and Zstandard. The index adds no feature overrides.

On Windows, Lottie 0.1.1 uses the software rasterizer
provided by `compat.thorvg` and publishes frames through `windows::PixelTexture`.

## Distribution and updates

All three desktop platforms share a single GitHub tag archive per version.
The new entries use plain upstream URLs because no GitCode mirror is
available for these releases. Existing URLs, checksums and revisions stay
intact. Automatic updates track `v${version}` tags and use the same
archive URL pattern. Do not retarget a published tag. A later mirror
must serve the same bytes as the original archive.

## Verification

Each archive was downloaded twice with matching SHA-256 values. The manifest,
build program and primary module were checked against the tagged commit.
The descriptors passed mcpp parsing, index lint and automatic update inspection.

Use mcpp 2026.12.24.1 and the GLOBAL mirror to run the 24 workspace members
named `huxerui-<package>`. They resolve the released archives through the local
index. The twelve new members exercise public APIs without opening windows,
including document parsing, geometry, event lifetimes and style defaults.
The PDF member checks version 0.2.2 and renders a page. The Lottie member
reports playback errors and checks completion, texture updates and seeking.
Local testing uses Windows x64 with Clang 22.1.1. CI covers the other desktop
platforms.
