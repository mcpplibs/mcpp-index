package = {
    spec        = "1",
    namespace   = "compat",
    name        = "fcitx5",
    description = "Next generation of Fcitx input method framework (Fcitx5Utils and optional Fcitx5Config)",
    licenses    = { "LGPL-2.1-or-later" },
    repo        = "https://github.com/fcitx/fcitx5",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "${version}",
            url = "https://github.com/fcitx/fcitx5/archive/refs/tags/${tag}.tar.gz",
        },
    },

    xpm = {
        linux = {
            ["5.1.12"] = {
                url    = {
                    GLOBAL = "https://github.com/fcitx/fcitx5/archive/refs/tags/5.1.12.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/fcitx5/releases/download/5.1.12/fcitx5-5.1.12.tar.gz",
                },
                sha256 = "04fabc12cb8702f06aeb1399f30d41dd9c17a997ccac9a53352ba21a8aef16e7",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        include_dirs = {
            "src/lib",
            "mcpp_generated/include",
        },
        generated_files = {
            ["mcpp_generated/include/config.h"] = [==[
#ifndef _FCITX5_CONFIG_H_IN_
#define _FCITX5_CONFIG_H_IN_

#define FCITX_INSTALL_LIBDIR "/usr/lib"
#define FCITX_INSTALL_LIBDATADIR "/usr/lib"
#define FCITX_INSTALL_LIBEXECDIR "/usr/libexec"
#define FCITX_INSTALL_DATADIR "/usr/share"
#define FCITX_INSTALL_PKGDATADIR "/usr/share/fcitx5"
#define FCITX_INSTALL_BINDIR "/usr/bin"
#define FCITX_INSTALL_LOCALEDIR "/usr/share/locale"
#define FCITX_INSTALL_ADDONDIR "/usr/lib/fcitx5"
#define FCITX_LIBRARY_SUFFIX ".so"
#define FCITX_VERSION_STRING "5.1.12"

#define ISOCODES_ISO639_JSON "/usr/share/iso-codes/json/iso_639-3.json"
#define ISOCODES_ISO3166_JSON "/usr/share/iso-codes/json/iso_3166-1.json"
#define XKEYBOARDCONFIG_XKBBASE "/usr/share/X11/xkb"
#define DEFAULT_XKB_RULES "evdev"
#define NO_PREEDIT_APPS ""
#define XKEYBOARDCONFIG_DATADIR "/usr/share/X11/xkb"
#define DBUS_SYSTEM_BUS_DEFAULT_ADDRESS "unix:path=/run/dbus/system_bus_socket"

#define HAVE_PIPE2 1

#ifndef _GNU_SOURCE
#define _GNU_SOURCE
#endif

#endif // _FCITX5_CONFIG_H_IN_
]==],
            ["mcpp_generated/include/fcitx-utils/fcitxutils_export.h"] = [==[
#ifndef FCITXUTILS_EXPORT_H
#define FCITXUTILS_EXPORT_H

#ifdef FCITXUTILS_STATIC_DEFINE
#  define FCITXUTILS_EXPORT
#  define FCITXUTILS_NO_EXPORT
#else
#  ifndef FCITXUTILS_EXPORT
#    define FCITXUTILS_EXPORT __attribute__((visibility("default")))
#  endif
#  ifndef FCITXUTILS_NO_EXPORT
#    define FCITXUTILS_NO_EXPORT __attribute__((visibility("hidden")))
#  endif
#endif

#ifndef FCITXUTILS_DEPRECATED
#  define FCITXUTILS_DEPRECATED __attribute__((__deprecated__))
#endif

#ifndef FCITXUTILS_DEPRECATED_EXPORT
#  define FCITXUTILS_DEPRECATED_EXPORT FCITXUTILS_EXPORT FCITXUTILS_DEPRECATED
#endif

#ifndef FCITXUTILS_DEPRECATED_NO_EXPORT
#  define FCITXUTILS_DEPRECATED_NO_EXPORT FCITXUTILS_NO_EXPORT FCITXUTILS_DEPRECATED
#endif

#endif /* FCITXUTILS_EXPORT_H */
]==],
            ["mcpp_generated/include/fcitx-config/fcitxconfig_export.h"] = [==[
#ifndef FCITXCONFIG_EXPORT_H
#define FCITXCONFIG_EXPORT_H

#ifdef FCITXCONFIG_STATIC_DEFINE
#  define FCITXCONFIG_EXPORT
#  define FCITXCONFIG_NO_EXPORT
#else
#  ifndef FCITXCONFIG_EXPORT
#    define FCITXCONFIG_EXPORT __attribute__((visibility("default")))
#  endif
#  ifndef FCITXCONFIG_NO_EXPORT
#    define FCITXCONFIG_NO_EXPORT __attribute__((visibility("hidden")))
#  endif
#endif

#ifndef FCITXCONFIG_DEPRECATED
#  define FCITXCONFIG_DEPRECATED __attribute__((__deprecated__))
#endif

#ifndef FCITXCONFIG_DEPRECATED_EXPORT
#  define FCITXCONFIG_DEPRECATED_EXPORT FCITXCONFIG_EXPORT FCITXCONFIG_DEPRECATED
#endif

#ifndef FCITXCONFIG_DEPRECATED_NO_EXPORT
#  define FCITXCONFIG_DEPRECATED_NO_EXPORT FCITXCONFIG_NO_EXPORT FCITXCONFIG_DEPRECATED
#endif

#endif /* FCITXCONFIG_EXPORT_H */
]==],
        },
        sources = {
            "src/lib/fcitx-utils/event_none.cpp",
            "src/lib/fcitx-utils/stringutils.cpp",
            "src/lib/fcitx-utils/testing.cpp",
            "src/lib/fcitx-utils/key.cpp",
            "src/lib/fcitx-utils/cutf8.cpp",
            "src/lib/fcitx-utils/color.cpp",
            "src/lib/fcitx-utils/i18nstring.cpp",
            "src/lib/fcitx-utils/eventdispatcher.cpp",
            "src/lib/fcitx-utils/library.cpp",
            "src/lib/fcitx-utils/fs.cpp",
            "src/lib/fcitx-utils/standardpath.cpp",
            "src/lib/fcitx-utils/unixfd.cpp",
            "src/lib/fcitx-utils/utf8.cpp",
            "src/lib/fcitx-utils/connectableobject.cpp",
            "src/lib/fcitx-utils/element.cpp",
            "src/lib/fcitx-utils/i18n.cpp",
            "src/lib/fcitx-utils/inputbuffer.cpp",
            "src/lib/fcitx-utils/log.cpp",
            "src/lib/fcitx-utils/misc.cpp",
            "src/lib/fcitx-utils/semver.cpp",
            "src/lib/fcitx-utils/keydata.cpp",
            "src/lib/fcitx-utils/event.cpp",
            "src/lib/fcitx-utils/eventloopinterface.cpp",
        },
        linux = {
            cxxflags = { "-fPIC", "-D_GNU_SOURCE" },
            ldflags = { "-ldl", "-pthread" },
            targets = {
                ["Fcitx5Utils"] = { kind = "shared", soname = "libFcitx5Utils.so.2" },
            },
        },
        features = {
            ["config"] = {
                sources = {
                    "src/lib/fcitx-config/rawconfig.cpp",
                    "src/lib/fcitx-config/option.cpp",
                    "src/lib/fcitx-config/configuration.cpp",
                    "src/lib/fcitx-config/marshallfunction.cpp",
                    "src/lib/fcitx-config/iniparser.cpp",
                },
            },
        },
        deps = {
            ["compat.fmt"] = "12.2.1",
        },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

-- Fcitx5 5.1.12 calls fmt::localtime() in log.cpp, which fmt 12.0 removed.
-- Patch only that call site when building against FMT_VERSION >= 120000.
-- eventloopinterface.h names clockid_t without including <time.h>; libstdc++
-- leaks the typedef through other headers, libc++ does not.
function install()
    local srcroot = pkginfo.install_file():replace(".tar.gz", "")
    if not os.isdir(srcroot) then
        srcroot = "fcitx5-" .. pkginfo.version()
    end
    if not os.isdir(srcroot) then
        log.error("[fcitx5] extracted tree not found (looked for %s)", srcroot)
        return false
    end

    os.tryrm(pkginfo.install_dir())
    os.mv(srcroot, pkginfo.install_dir())

    local log_cpp = path.join(pkginfo.install_dir(), "src", "lib", "fcitx-utils", "log.cpp")
    local text = io.readfile(log_cpp)
    if not text then
        log.error("[fcitx5] missing %s", log_cpp)
        return false
    end
    local needle = "auto t = fmt::localtime(std::chrono::system_clock::to_time_t(now));"
    local repl = [[#if FMT_VERSION >= 120000
            std::tm t{};
            auto tt = std::chrono::system_clock::to_time_t(now);
            localtime_r(&tt, &t);
#else
            auto t = fmt::localtime(std::chrono::system_clock::to_time_t(now));
#endif]]
    local s, e = text:find(needle, 1, true)
    if not s then
        log.error("[fcitx5] fmt::localtime call site not found in %s", log_cpp)
        return false
    end
    text = "#include <ctime>\n" .. text:sub(1, s - 1) .. repl .. text:sub(e + 1)
    io.writefile(log_cpp, text)

    local event_h = path.join(pkginfo.install_dir(), "src", "lib", "fcitx-utils", "eventloopinterface.h")
    local header = io.readfile(event_h)
    if not header then
        log.error("[fcitx5] missing %s", event_h)
        return false
    end
    local include_needle = "#include <cstdint>"
    local include_repl = "#include <time.h>\n#include <cstdint>"
    local hs, he = header:find(include_needle, 1, true)
    if not hs then
        log.error("[fcitx5] include site not found in %s", event_h)
        return false
    end
    header = header:sub(1, hs - 1) .. include_repl .. header:sub(he + 1)
    io.writefile(event_h, header)
    return true
end
