-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- reproc, the C library that starts and talks to child processes, built as reproc/CMakeLists.txt builds it (the
-- static library with REPROC_MULTITHREADED): one set of sources for POSIX and one for Windows. The C++ wrapper
-- reproc++ is not built. reproc's internal functions have generic names (init, now, pipe_read, process_start);
-- the -D list below renames them to reproc__* so that they cannot collide with a program's or another library's.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "reproc",
    description = "reproc 14.2.8, child processes from C (static)",
    licenses    = { "MIT" },
    repo        = "https://github.com/DaanDeMeyer/reproc",
    type        = "package",

    xpm = {
        linux = {
            ["14.2.8"] = {
                url = {
                    GLOBAL = "https://github.com/DaanDeMeyer/reproc/archive/refs/tags/14.2.8.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/reproc/releases/download/14.2.8/reproc-14.2.8.tar.gz",
                },
                sha256 = "27c3b452bfc419a2deda23969aa10c77909c4ff9e71c549eb65d09ae6aa7aa32",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "c99",
        license_files = { "*/LICENSE" },
        include_dirs  = { "*/reproc/include" },
        sources       = {
            "*/reproc/src/drain.c",
            "*/reproc/src/options.c",
            "*/reproc/src/redirect.c",
            "*/reproc/src/reproc.c",
            "*/reproc/src/run.c",
            "*/reproc/src/strv.c",
        },
        cflags        = {
            "-DREPROC_MULTITHREADED",
            "-Dnow=reproc__now", "-Derror_string=reproc__error_string", "-DHANDLE_INVALID=reproc__HANDLE_INVALID",
            "-Dhandle_cloexec=reproc__handle_cloexec", "-Dhandle_destroy=reproc__handle_destroy",
            "-Ddeinit=reproc__deinit", "-Dinit=reproc__init", "-Dparse_options=reproc__parse_options",
            "-Dparse_stop_actions=reproc__parse_stop_actions", "-DPIPE_EVENT_IN=reproc__PIPE_EVENT_IN",
            "-DPIPE_EVENT_OUT=reproc__PIPE_EVENT_OUT", "-DPIPE_INVALID=reproc__PIPE_INVALID",
            "-Dpipe_destroy=reproc__pipe_destroy", "-Dpipe_init=reproc__pipe_init",
            "-Dpipe_nonblocking=reproc__pipe_nonblocking", "-Dpipe_poll=reproc__pipe_poll",
            "-Dpipe_read=reproc__pipe_read", "-Dpipe_shutdown=reproc__pipe_shutdown",
            "-Dpipe_write=reproc__pipe_write", "-DPROCESS_INVALID=reproc__PROCESS_INVALID",
            "-Dprocess_destroy=reproc__process_destroy", "-Dprocess_kill=reproc__process_kill",
            "-Dprocess_pid=reproc__process_pid", "-Dprocess_start=reproc__process_start",
            "-Dprocess_terminate=reproc__process_terminate", "-Dprocess_wait=reproc__process_wait",
            "-Dredirect_destroy=reproc__redirect_destroy", "-Dredirect_init=reproc__redirect_init",
            "-Dredirect_discard=reproc__redirect_discard", "-Dredirect_file=reproc__redirect_file",
            "-Dredirect_parent=reproc__redirect_parent", "-Dredirect_path=reproc__redirect_path",
            "-Dstrv_concat=reproc__strv_concat", "-Dstrv_free=reproc__strv_free",
            "-Dutf16_from_utf8=reproc__utf16_from_utf8",
        },
        linux         = {
            sources = {
                "*/reproc/src/clock.posix.c",
                "*/reproc/src/error.posix.c",
                "*/reproc/src/handle.posix.c",
                "*/reproc/src/init.posix.c",
                "*/reproc/src/pipe.posix.c",
                "*/reproc/src/process.posix.c",
                "*/reproc/src/redirect.posix.c",
                "*/reproc/src/utf.posix.c",
            },
            ldflags = { "-pthread", "-lrt" },
        },
        macosx        = {
            sources = {
                "*/reproc/src/clock.posix.c",
                "*/reproc/src/error.posix.c",
                "*/reproc/src/handle.posix.c",
                "*/reproc/src/init.posix.c",
                "*/reproc/src/pipe.posix.c",
                "*/reproc/src/process.posix.c",
                "*/reproc/src/redirect.posix.c",
                "*/reproc/src/utf.posix.c",
            },
        },
        windows       = {
            sources = {
                "*/reproc/src/clock.windows.c",
                "*/reproc/src/error.windows.c",
                "*/reproc/src/handle.windows.c",
                "*/reproc/src/init.windows.c",
                "*/reproc/src/pipe.windows.c",
                "*/reproc/src/process.windows.c",
                "*/reproc/src/redirect.windows.c",
                "*/reproc/src/utf.windows.c",
            },
            cflags  = { "-DWIN32_LEAN_AND_MEAN", "-D_CRT_SECURE_NO_WARNINGS" },
            runtime = { libraries = { "ws2_32" } },
        },
        target_cfg    = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
        targets       = { reproc = { kind = "lib" } },
        deps          = {},
    },
}
