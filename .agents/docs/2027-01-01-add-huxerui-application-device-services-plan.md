# Add twelve HuxerUI application, device and map libraries

## Distribution

Each project provides a native mcpp manifest, build program and C++23 module.
Use Form A with version 0.1.0 and HuxerUI 0.9.7. Each descriptor uses a single
GitHub source archive across Linux, macOS and Windows. Track numeric tags
prefixed with `v`. No CN mirror is available. The manifests select platform
dependencies and declare no optional mcpp features.

RichEditor uses Markdown 0.3.2 and SweetLine 2.0.1. Register AgentKit alongside
RichEditor so its consumer resolves the published package name without a
path override. DesktopUpdater and PluginKit reuse Archive 0.1.2. PluginKit
uses OpenSSL on Linux. Its CMake packaging tools under `prebuilt/hpk` are
unused by the mcpp build. DeviceIO compiles the bundled libusb sources
under LGPL-2.1-or-later alongside the MIT library.

## Desktop consumers

| Package | Check |
| --- | --- |
| AgentKit | Check continuation permissions and distinct command identifiers |
| RichEditor | Import a Markdown heading and a link |
| DesktopUpdater | Compare prereleases and reject a malformed semantic version |
| PluginKit | Check error names and exceptions |
| Bluetooth | Check scan and GATT defaults without starting a scan |
| DeviceIO | Check serial settings and the empty USB device identifier |
| Haptics | Reject invalid feedback and skip playback without an active window |
| NFC | Round-trip a text record and reject malformed UTF-8 |
| LiveActivities | Check optional progress fields and an unavailable submission |
| AMap | Accept the upper zoom limit and reject a larger zoom |
| BaiduMap | Validate a boundary coordinate and reject an invalid latitude |
| GoogleMap | Decode coordinates and check desktop availability |

## Verification

Compare two downloads of each tag by SHA-256 and compare their contents
with the release commit. Run the twelve consumers with the mcpp version
pinned by CI and the GLOBAL mirror. Check all three desktop platforms
on the fork. The map views require Android or iOS. These headless tests
exercise the desktop APIs without credentials, hardware or live services.
