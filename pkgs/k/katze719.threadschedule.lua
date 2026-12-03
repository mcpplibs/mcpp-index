-- Form A: the release archive contains the native ThreadSchedule manifest.
package = {
    spec = "1",
    namespace = "katze719",
    name = "threadschedule",
    description = "Thread management and scheduling for C++",
    licenses = {"MIT"},
    repo = "https://github.com/Katze719/ThreadSchedule",
    type = "package",

    extensions = {
        autoupdate = {
            tag = "v${version}",
            url = "https://github.com/Katze719/ThreadSchedule/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux   = {
        ['4.1.0'] = { url = "https://github.com/Katze719/ThreadSchedule/releases/download/v4.1.0/threadschedule-4.1.0.tar.gz", sha256 = "f35790f50ea1543a61ffdf96821f6814e31955902114b99bcc145c014422654b" },
        },
        macosx  = {
        ['4.1.0'] = { url = "https://github.com/Katze719/ThreadSchedule/releases/download/v4.1.0/threadschedule-4.1.0.tar.gz", sha256 = "f35790f50ea1543a61ffdf96821f6814e31955902114b99bcc145c014422654b" },
        },
        windows = {
        ['4.1.0'] = { url = "https://github.com/Katze719/ThreadSchedule/releases/download/v4.1.0/threadschedule-4.1.0.tar.gz", sha256 = "f35790f50ea1543a61ffdf96821f6814e31955902114b99bcc145c014422654b" },
        },
    },

    mcpp = "*/mcpp.toml",
}
