-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.portaudio -- PortAudio 19.7.0, cross-platform audio input and output (MIT). The sources and host APIs that
-- CMakeLists.txt builds with its defaults:
--   * Linux: ALSA, over compat.alsa-lib (the program loads the system's ALSA plugins, PulseAudio's and PipeWire's
--     among them). JACK is not built (no compat.jack), nor OSS.
--   * macOS: Core Audio.
--   * Windows: WMME, DirectSound, WASAPI and WDM-KS. ASIO needs Steinberg's SDK and is not built.
--     src/os/win/pa_x86_plain_converters.c is left out: inline assembly for 32-bit x86, called by nothing here.
-- What autoconf answers for the unix files is given as flags (HAVE_NANOSLEEP and the monotonic clock of each system).
-- The public headers are include/: <portaudio.h> and each host API's <pa_*.h>.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "portaudio",
    description = "PortAudio: cross-platform audio input and output streams over ALSA, Core Audio and the Windows APIs",
    licenses    = { "MIT" },
    repo        = "https://github.com/PortAudio/portaudio",
    type        = "package",

    xpm = {
        linux = {
            ["19.7.0"] = {
                url    = {
                    GLOBAL = "https://github.com/PortAudio/portaudio/archive/refs/tags/v19.7.0.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/portaudio/releases/download/19.7.0/portaudio-19.7.0.tar.gz",
                },
                sha256 = "5af29ba58bbdbb7bbcefaaecc77ec8fc413f0db6f4c4e286c40c3e1b83174fa0",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/LICENSE.txt" },
        include_dirs         = { "*/include", "*/src/common", "*/src/os/unix", "*/src/os/win" },
        private_include_dirs = { "*/src/common", "*/src/os/unix", "*/src/os/win" },
        sources = {
            "*/src/common/pa_allocation.c",
            "*/src/common/pa_converters.c",
            "*/src/common/pa_cpuload.c",
            "*/src/common/pa_debugprint.c",
            "*/src/common/pa_dither.c",
            "*/src/common/pa_front.c",
            "*/src/common/pa_process.c",
            "*/src/common/pa_ringbuffer.c",
            "*/src/common/pa_stream.c",
            "*/src/common/pa_trace.c",
            "*/src/hostapi/skeleton/pa_hostapi_skeleton.c",
        },
        targets = { portaudio = { kind = "lib" } },
        deps    = {},
        linux = {
            sources = {
                "*/src/os/unix/pa_unix_hostapis.c",
                "*/src/os/unix/pa_unix_util.c",
                "*/src/hostapi/alsa/pa_linux_alsa.c",
            },
            cflags  = { "-DPA_USE_ALSA=1", "-DHAVE_CLOCK_GETTIME", "-DHAVE_NANOSLEEP" },
            ldflags = { "-lm", "-lpthread" },
            deps    = {
                ["compat.alsa-lib"] = "^1.2.16.1",
            },
        },
        macosx = {
            sources = {
                "*/src/os/unix/pa_unix_hostapis.c",
                "*/src/os/unix/pa_unix_util.c",
                "*/src/hostapi/coreaudio/pa_mac_core.c",
                "*/src/hostapi/coreaudio/pa_mac_core_blocking.c",
                "*/src/hostapi/coreaudio/pa_mac_core_utilities.c",
            },
            cflags  = { "-DPA_USE_COREAUDIO=1", "-DHAVE_MACH_ABSOLUTE_TIME", "-DHAVE_NANOSLEEP" },
            ldflags = {
                "-framework", "CoreAudio", "-framework", "AudioToolbox", "-framework", "AudioUnit",
                "-framework", "CoreFoundation", "-framework", "CoreServices",
            },
        },
        windows = {
            sources = {
                "*/src/os/win/pa_win_hostapis.c",
                "*/src/os/win/pa_win_util.c",
                "*/src/os/win/pa_win_waveformat.c",
                "*/src/os/win/pa_win_wdmks_utils.c",
                "*/src/os/win/pa_win_coinitialize.c",
                "*/src/hostapi/wmme/pa_win_wmme.c",
                "*/src/hostapi/dsound/pa_win_ds.c",
                "*/src/hostapi/dsound/pa_win_ds_dynlink.c",
                "*/src/hostapi/wasapi/pa_win_wasapi.c",
                "*/src/hostapi/wdmks/pa_win_wdmks.c",
            },
            cflags  = {
                "-DPA_USE_WMME=1", "-DPA_USE_DS=1", "-DPA_USE_WASAPI=1", "-DPA_USE_WDMKS=1",
                "-DPAWIN_USE_WDMKS_DEVICE_INFO", "-DUNICODE", "-D_UNICODE", "-D_CRT_SECURE_NO_WARNINGS",
            },
            -- Not `ldflags = -l...`: cl.exe's link.exe ignores those.
            runtime = { libraries = { "winmm", "dsound", "ole32", "uuid", "setupapi", "user32", "advapi32" } },
        },
    },
}
