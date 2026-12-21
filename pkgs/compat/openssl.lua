-- Configure the upstream release at install time; compile its selected C
-- sources in mcpp's consumer graph. The no-asm configuration is shared by
-- native 64-bit builds of each OS, including glibc and musl on Linux.
-- External installers requiring physical archives use compat.openssl-host.
package = {
    spec = "1", namespace = "compat", name = "openssl",
    description = "OpenSSL — TLS/crypto library (static source build)",
    licenses = { "Apache-2.0" }, repo = "https://github.com/openssl/openssl", type = "package",
    xpm = {
        linux = {
            deps = { "xim:perl@latest", "xim:make@latest" },
            ["3.5.9"] = {
                url = {
                    GLOBAL = "https://github.com/openssl/openssl/releases/download/openssl-3.5.9/openssl-3.5.9.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openssl/releases/download/3.5.9/openssl-3.5.9.tar.gz",
                },
                sha256 = "603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a",
                revision = 1,
            },
            ["3.5.1"] = {
                url = {
                    GLOBAL = "https://github.com/openssl/openssl/releases/download/openssl-3.5.1/openssl-3.5.1.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/openssl/releases/download/3.5.1/openssl-3.5.1.tar.gz",
                },
                sha256 = "529043b15cffa5f36077a4d0af83f3de399807181d607441d734196d889b641f",
                revision = 1,
            },
        },
        macosx = { ref = "linux", deps = { "xim:perl@latest" } },
        windows = { ref = "linux", deps = {} },
    },
    mcpp = {
        language = "c++23", import_std = false, c_standard = "c11",
        targets = { openssl = { kind = "lib" } },
        -- The literal anchor forces installation before the source glob expands.
        sources = { "mcpp_openssl_anchor.c", "openssl/mcpp_sources/*.c" },
        include_dirs = {
            "openssl/include", "openssl", "openssl/crypto", "openssl/crypto/modes",
            "openssl/providers/common/include", "openssl/providers/common/include/prov",
            "openssl/providers/fips/include", "openssl/providers/implementations/include",
        },
        cflags = { "-DOPENSSL_BUILDING_OPENSSL", "-DSTATIC_LEGACY", "-DNDEBUG" },
        linux = {
            cflags = { "-D_GNU_SOURCE", "-DOPENSSL_PIC", "-DOPENSSL_USE_NODELETE", "-pthread" },
            runtime = { libraries = { "dl", "pthread" } },
        },
        macosx = {
            cflags = { "-D_DARWIN_C_SOURCE", "-D_REENTRANT", "-DOPENSSL_PIC", "-DL_ENDIAN" },
        },
        windows = {
            cflags = { "-DUNICODE", "-D_UNICODE", "-DWIN32_LEAN_AND_MEAN", "-DL_ENDIAN",
                        "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_DEPRECATE",
                        "-D_WINSOCK_DEPRECATED_NO_WARNINGS" },
            runtime = { libraries = { "ws2_32", "crypt32", "advapi32", "user32", "gdi32", "bcrypt" } },
        },
    },
}

import("xim.libxpkg.pkginfo")
import("xim.libxpkg.log")

local function sh_quote(value)
    return "'" .. tostring(value):gsub("'", "'\\''") .. "'"
end

local function resolve_make()
    local mk = pkginfo.build_dep("xim:make") or pkginfo.build_dep("make")
    if mk and mk.bin then
        local cand = path.join(mk.bin, "make")
        if os.isfile(cand) then return cand end
    end
    -- No build dep (macOS): prefer a Homebrew `gmake` when present. macOS's
    -- own /usr/bin/make is GNU Make 3.81, frozen in 2006.
    if os.host() == "macosx" and os.isfile("/opt/homebrew/bin/gmake") then
        return "/opt/homebrew/bin/gmake"
    end
    return "make"
end

local function perl_usable(perl)
    local ok, success = pcall(function()
        return os.exec(string.format("bash -c %s",
                sh_quote(sh_quote(perl)
                         .. " -MConfig -MFindBin -MFile::Path -MFile::Spec"
                         .. " -MFile::Basename -MPOSIX -e exit"
                         .. " >/dev/null 2>&1")))
    end)
    return ok and success == true
end

-- Returns the perl to build with and the bindir to put in front of PATH, or
-- nil. The bindir matters as much as the binary: `./config` is a shell script
-- that execs `Configure`, whose shebang is `#!/usr/bin/env perl` — so it takes
-- whatever PATH resolves, not whatever we invoke. Handing it the right PATH is
-- the only way to steer it, and Configure then records that same interpreter
-- as `$config{PERL}` (from `$^X`) for the rest of the build.
local function resolve_perl()
    local p = pkginfo.build_dep("xim:perl") or pkginfo.build_dep("perl")
    if p and p.bin then
        local cand = path.join(p.bin, "perl")
        if os.isfile(cand) and perl_usable(cand) then
            return cand, p.bin
        end
    end
    -- Fallback: whatever PATH already has, but only if it passes the same
    -- check. An engine that cannot resolve the build dep should still build on
    -- a host whose own perl is complete.
    if perl_usable("perl") then return "perl", nil end
    return nil, nil
end

-- Last `n` lines of the build log, or nil if it cannot be read.
local function tail_lines(file, n)
    local ok, content = pcall(io.readfile, file)
    if not ok or not content then return nil end
    local lines = {}
    for line in (tostring(content) .. "\n"):gmatch("(.-)\n") do
        lines[#lines + 1] = line
    end
    if #lines == 0 then return nil end
    return table.concat(lines, "\n", math.max(1, #lines - n + 1), #lines)
end

-- Run one build step, and on failure print the tail of the log with it.
--
-- Everything the build says goes to an on-disk log (xim's interface mode
-- swallows subprocess stdout), and xlings surfaces a failed install() as a
-- bare `E_INTERNAL: [openssl] failed:` — so without this the only signal a CI
-- run gives is that something, somewhere, went wrong. The message is passed as
-- a single pre-formatted argument: log output contains `%` often enough that
-- handing it to a format string is its own failure mode.
local function run(step, logf, cmd)
    local ok, result, status, code = pcall(os.exec, string.format("bash -c %s", sh_quote(cmd)))
    if ok and result == true then return true end
    local err = ok and (tostring(status) .. " " .. tostring(code)) or result
    local tail = tail_lines(logf, 40) or "<log unreadable at " .. tostring(logf) .. ">"
    log.error("%s", "compat.openssl: " .. step .. " failed (" .. tostring(err)
                 .. ")\n--- last 40 lines of " .. tostring(logf) .. " ---\n" .. tail)
    return false
end

local function find_vcvars()
    local vswhere = "C:\\Program Files (x86)\\Microsoft Visual Studio\\Installer\\vswhere.exe"
    if os.isfile(vswhere) then
        -- vswhere is the canonical, edition-agnostic way to find the toolset.
        -- It has to be driven through cmd /c: this hook's environment silently
        -- swallows `os.exec("bash -c ...")` (returns true without running), so
        -- a `bash -c "vswhere ... > out"` probe never writes its output file
        -- and the search falls through to the hardcoded paths below — which is
        -- exactly what breaks on CI runners (VS Enterprise, not Community).
        local tmp  = os.getenv("TEMP") or "."
        local bat  = path.join(tmp, "mcpp_vswhere.bat")
        local outf = path.join(tmp, "mcpp_vswhere.txt")
        pcall(os.rm, bat)
        pcall(os.rm, outf)
        io.writefile(bat, string.format([[
@echo off
"%s" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath > "%s"
]], vswhere, outf))
        local ok = pcall(os.exec, string.format("cmd /c %s", bat))
        if ok and os.isfile(outf) then
            local line = (io.readfile(outf) or ""):gsub("%s+$", "")
            if line ~= "" then
                local cand = path.join(line, "VC", "Auxiliary", "Build", "vcvars64.bat")
                if os.isfile(cand) then return cand end
            end
        end
    end
    -- Fallback: well-known vcvars64.bat locations across the Enterprise /
    -- Community / BuildTools editions and the 2022 (17) / 18 (2026) product
    -- lines. vswhere above is canonical; this is the safety net for installs
    -- where it is absent or the layout is unusual.
    for _, base in ipairs({
        "C:\\Program Files\\Microsoft Visual Studio\\18",
        "C:\\Program Files\\Microsoft Visual Studio\\2022",
        "C:\\Program Files (x86)\\Microsoft Visual Studio\\2022",
    }) do
        for _, ed in ipairs({ "Enterprise", "Community", "BuildTools" }) do
            local cand = path.join(base, ed, "VC", "Auxiliary", "Build", "vcvars64.bat")
            if os.isfile(cand) then return cand end
        end
    end
    return nil
end

-- Windows-style dirname: strip the last path segment (works for both
-- backslash and forward-slash paths). xpkg's Lua has path.join but no
-- path.dirname, so derive it manually.
local function win_dirname(p)
    local s = tostring(p):gsub("[/\\]+$", "")
    local head = s:match("^(.*)[/\\][^/\\]+$")
    return head or s
end

-- Strawberry-perl check: unlike the unix build, Configure ALSO needs
-- Locale::Maketext::Simple here (MSYS perl lacks it and would die deep inside
-- Configure). Probe that module explicitly. The probe is a REAL one: this
-- hook's environment silently swallows `os.exec("bash -c ...")`, so the old
-- probe accepted ANY perl — including the MSYS perl that would fail inside
-- Configure. Drive perl through a generated .bat under `cmd /c` (the same
-- pattern find_vcvars and _install_windows use) and have it print a marker
-- only when every required module loads. The perl paths passed here are
-- space-free (well-known install dirs or bare `perl` from PATH); only the
-- marker path is quoted.
local function perl_usable_windows(perl)
    local tmp    = os.getenv("TEMP") or "."
    local probe  = path.join(tmp, "mcpp_perl_probe.bat")
    local marker = path.join(tmp, "mcpp_perl_probe.txt")
    pcall(os.rm, probe)
    pcall(os.rm, marker)
    io.writefile(probe, string.format([[
@echo off
%s -MLocale::Maketext::Simple -MConfig -MFindBin -e "print qq(ok)" > "%s" 2>&1
]], perl, marker))
    local ok = pcall(os.exec, string.format("cmd /c %s", probe))
    if not ok then return false end
    local content = os.isfile(marker) and (io.readfile(marker) or "") or ""
    return content:find("ok", 1, true) ~= nil
end

-- Resolve a perl that can actually drive Configure on Windows. Prefer a
-- native Windows perl (Strawberry) at well-known locations over whatever PATH
-- resolves, which on a Git-for-Windows host is the MSYS perl that fails the
-- Locale::Maketext check above.
local function resolve_perl_windows()
    local scoop = os.getenv("USERPROFILE")
        and path.join(os.getenv("USERPROFILE"), "scoop", "apps", "perl",
                      "current", "perl", "bin", "perl.exe")
    local known = {
        "C:\\Strawberry\\perl\\bin\\perl.exe",
        scoop,
    }
    for _, c in ipairs(known) do
        if c and os.isfile(c) and perl_usable_windows(c) then
            return c, win_dirname(c)
        end
    end
    if perl_usable_windows("perl") then
        return "perl", nil
    end
    return nil, nil
end

-- Configure describes each archive as a graph of sources and support
-- libraries. Walk that graph and ask upstream's makefile to generate only
-- the required headers and C files. Each wrapper is a separate translation
-- unit and preserves the original source file's quoted include lookup.
local prepare_sources = [=[
use strict;
use warnings;
use lib '.';
use configdata;
use File::Path qw(make_path);

my ($make) = @ARGV;
my (%visited, %sources, %generated);
sub visit {
    my ($name) = @_;
    return if $visited{$name}++;
    if (!exists $unified_info{sources}{$name}) {
        die "Unexpected library source: $name\n" unless $name =~ /\.c$/;
        $sources{$name} = 1;
        $generated{$name} = 1 if exists $unified_info{generate}{$name};
        return;
    }
    for my $dep (@{$unified_info{depends}{$name} // []}) {
        if (exists $unified_info{sources}{$dep}) {
            visit($dep);
        } elsif (exists $unified_info{generate}{$dep} && $dep =~ /\.(c|h)$/) {
            $generated{$dep} = 1;
        }
    }
    visit($_) for @{$unified_info{sources}{$name}};
}

visit('libcrypto');
visit('libssl');
system($make, 'build_generated', sort keys %generated) == 0
    or die "OpenSSL source generation failed: $?\n";

make_path('mcpp_sources');
my %wrappers;
for my $source (sort keys %sources) {
    die "Missing OpenSSL source: $source\n" unless -f $source;
    my $file = $source;
    $file =~ s{\\}{/}g;
    $file =~ s{^\./}{};
    my $wrapper = $file;
    $wrapper =~ s{/}{_}g;
    die "Duplicate wrapper: $wrapper\n" if $wrappers{$wrapper}++;
    open my $out, '>', "mcpp_sources/$wrapper" or die $!;
    print {$out} qq(#include "../$file"\n);
    close $out or die $!;
}

# The default install paths belong to the target, not the generation host.
# OpenSSL's build normally passes these three macros through the Makefile.
open my $config, '>>', 'include/openssl/configuration.h' or die $!;
print {$config} <<'HEADER';
#if defined(OPENSSL_BUILDING_OPENSSL)
# if defined(_WIN32)
#  define OPENSSLDIR "C:/Program Files/Common Files/SSL"
#  define ENGINESDIR "C:/Program Files/OpenSSL/lib/engines-3"
#  define MODULESDIR "C:/Program Files/OpenSSL/lib/ossl-modules"
# else
#  define OPENSSLDIR "/usr/local/ssl"
#  define ENGINESDIR "/usr/local/lib/engines-3"
#  define MODULESDIR "/usr/local/lib/ossl-modules"
# endif
#endif
HEADER
close $config or die $!;

# Record the portable source configuration using upstream's generator.
open my $buildinf, '>', 'crypto/buildinf.h' or die $!;
open my $info, '-|', $^X, 'util/mkbuildinf.pl',
    'mcpp target toolchain', 'mcpp' or die $!;
print {$buildinf} $_ while <$info>;
close $info or die "mkbuildinf failed: $?";
close $buildinf or die $!;
]=]

local flags = "no-shared no-dso no-tests no-apps no-engine no-asm"

local function prepare_unix(srcroot, logf)
    local perl, perlbin = resolve_perl()
    if not perl then
        log.error("compat.openssl: no usable Perl with its core modules")
        return false
    end
    local env = perlbin and ("export PATH=" .. sh_quote(perlbin) .. ':"$PATH"; ') or ""
    -- Neither configuration compiles a native object. A generic 64-bit
    -- profile avoids making the source package specific to x86_64 or ARM64.
    local target = os.host() == "macosx" and "darwin64-arm64-cc" or "linux-generic64"
    local cc = os.isfile("/usr/bin/cc") and "CC=/usr/bin/cc " or ""
    local base = env .. "cd " .. sh_quote(srcroot) .. " && "
    local redirect = " >> " .. sh_quote(logf) .. " 2>&1"
    if not run("Configure", logf, base .. cc .. sh_quote(perl) .. " Configure "
            .. target .. " " .. flags .. " --libdir=lib" .. redirect) then
        return false
    end
    return run("generate sources", logf, base .. sh_quote(perl)
        .. " mcpp_prepare.pl " .. sh_quote(resolve_make()) .. redirect)
end

local function prepare_windows(srcroot, prefix, logf)
    local vcvars = find_vcvars()
    local perl, perlbin = resolve_perl_windows()
    if not vcvars or not perl then
        log.error("compat.openssl: Visual Studio C++ tools and Strawberry Perl are required")
        return false
    end
    local bat = path.join(prefix, "mcpp_prepare.bat")
    io.writefile(bat, string.format([[
@echo off
call "%s" > "%s" 2>&1
if errorlevel 1 exit /b 1
set "PATH=%s;%%PATH%%"
cd /d "%s"
if errorlevel 1 exit /b 1
"%s" Configure VC-WIN64A %s --libdir=lib >> "%s" 2>&1
if errorlevel 1 exit /b 1
"%s" mcpp_prepare.pl nmake >> "%s" 2>&1
if errorlevel 1 exit /b 1
]], vcvars, logf, perlbin or win_dirname(perl), srcroot, perl, flags, logf, perl, logf))
    local ok, result = pcall(os.exec, string.format('cmd /c "%s"', bat))
    if not ok or result ~= true then
        log.error("%s", "compat.openssl: Windows source generation failed\n"
            .. (tail_lines(logf, 40) or tostring(result)))
        return false
    end
    return true
end

-- OpenSSL 3.5.x tests _GNU_SOURCE to distinguish the two strerror_r
-- signatures, but musl exposes the POSIX signature even with that macro.
-- Keep GNU extensions enabled for the other Linux sources and select the
-- implementation according to the libc headers of the consuming compiler.
local function patch_strerror(srcroot)
    local file = path.join(srcroot, "crypto/o_str.c")
    local content = io.readfile(file)
    local patched, gnu = content:gsub("#elif defined%(_GNU_SOURCE%)",
        "#elif defined(_GNU_SOURCE) && defined(__GLIBC__)")
    local posix
    patched, posix = patched:gsub("#elif %(defined%(_POSIX_C_SOURCE%)",
        "#elif defined(_GNU_SOURCE) || (defined(_POSIX_C_SOURCE)")
    if gnu ~= 1 or posix ~= 1 then
        log.error("compat.openssl: unexpected strerror_r implementation in %s", file)
        return false
    end
    io.writefile(file, patched)
    return true
end

function install()
    local archive = pkginfo.install_file()
    local extracted = archive and tostring(archive):replace(".tar.gz", "")
        or ("openssl-" .. pkginfo.version())
    if not os.isdir(extracted) then
        extracted = "openssl-" .. pkginfo.version()
    end
    if not os.isfile(path.join(extracted, "Configure")) then
        log.error("compat.openssl: extracted OpenSSL source tree not found")
        return false
    end
    local prefix = pkginfo.install_dir()
    os.tryrm(prefix)
    os.mkdir(prefix)
    local srcroot = path.join(prefix, "openssl")
    os.mv(extracted, srcroot)
    if not patch_strerror(srcroot) then return false end
    io.writefile(path.join(srcroot, "mcpp_prepare.pl"), prepare_sources)
    local logf = path.join(prefix, "mcpp_openssl_build.log")
    local ok
    if os.host() == "windows" then
        ok = prepare_windows(srcroot, prefix, logf)
    else
        ok = prepare_unix(srcroot, logf)
    end
    if not ok or not os.isfile(path.join(srcroot, "include/openssl/configuration.h"))
            or not os.isfile(path.join(srcroot, "mcpp_sources/ssl_ssl_lib.c")) then
        log.error("compat.openssl: source preparation failed (see %s)", logf)
        return false
    end
    io.writefile(path.join(prefix, "mcpp_openssl_anchor.c"),
        "int mcpp_compat_openssl_anchor(void) { return 0; }\n")
    return true
end
