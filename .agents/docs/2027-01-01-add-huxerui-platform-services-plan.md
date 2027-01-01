# Add six HuxerUI platform services

## Scope

These libraries were left out of #1209. Each enters the index for the first
time at 0.1.0 and depends on HuxerUI 0.9.7. The upstream projects replaced
their unindexed tags after fixing the Linux and Apple builds. Use the
checksums from the corrected archives. No published index version changes.

| Package | Upstream correction | Consumer check |
| --- | --- | --- |
| huxerui.location | Import the standard library in the build program and handle the macOS authorization alias once | Reject an empty callback and a negative watch interval |
| huxerui.sensors | Import the standard library in the build program | Reject an invalid sampling rate and a missing heading callback |
| huxerui.systemcalendar | Use the EventKit error for an event longer than its recurrence interval | Export a leap day with an exclusive end date |
| huxerui.systemcontacts | Accept worker stop tokens, allow the enumeration block to append contacts and avoid shadowing Objective-C types | Check default and opt-in contact fields |
| huxerui.systemshare | Construct the macOS completion handle in the delegate initializer | Preserve the name and MIME type of a byte attachment |
| huxerui.systemstatus | Resolve GIO headers from the SDK's GLib package on Linux | Distinguish local connectivity from internet access |

## Distribution

All six are native mcpp packages (Form A). The upstream manifest, build
program and C++23 module are in the tag archive. Platform dependencies
are selected upstream and no optional feature is needed. Each descriptor
tracks `v${version}` tags and uses one GitHub archive for all three desktop
platforms. No GitCode mirror is available for these versions.

## Verification

Compare two downloads by SHA-256 and verify the extracted files against the
tagged commit. Run the six workspace members using the GLOBAL mirror and the
mcpp version pinned by validate.yml. The consumers use public APIs without
requesting access to personal data. The fork's native runners cover the
platform builds. Interactive permission prompts and physical devices are
outside these tests.
