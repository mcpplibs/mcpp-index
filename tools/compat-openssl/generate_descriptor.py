#!/usr/bin/env python3
"""Generate the OpenSSL source descriptor from verified release tarballs.

Run on a Unix maintenance host with Perl and GNU Make. No native library is
compiled. Configure determines the source closure and make only generates files.
Usage: python3 tools/compat-openssl/generate_descriptor.py /path/to/tarballs
"""

import argparse
from collections import defaultdict
import hashlib
import json
from pathlib import Path
import subprocess
import tarfile
import tempfile


VERSIONS = {
    "3.5.9": "603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a",
    "3.5.1": "529043b15cffa5f36077a4d0af83f3de399807181d607441d734196d889b641f",
}
PROFILES = {
    "posix": "linux-generic64",
    "darwin": "darwin64-arm64-cc",
    "windows": "VC-WIN64A-mcpp",
}
# Use the upstream VC-WIN64A target's C configuration while emitting a Unix
# Makefile for maintenance-time generation. These substitutions affect only
# the build tools; no object is compiled on the maintenance host.
VC_CONFIG = r'''my %targets = (
    "VC-WIN64A-mcpp" => {
        inherit_from => [ "VC-WIN64A" ],
        perl_platform => "Unix",
        build_scheme => [ "unified", "unix" ],
        build_file => "Makefile",
        CC => "cc", CXX => "c++", AR => "ar", ARFLAGS => "qc", RANLIB => "ranlib",
    },
);
'''
OPTIONS = ("no-shared", "no-dso", "no-tests", "no-apps", "no-engine", "no-asm")
OUTPUT = Path(__file__).resolve().parents[2] / "pkgs/compat/openssl.lua"


def run(args, cwd):
    result = subprocess.run(args, cwd=cwd, text=True, stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT)
    if result.returncode:
        raise RuntimeError(f"{args} failed in {cwd}:\n{result.stdout}")
    return result.stdout


def source_closure(info):
    sources, generated, visited = set(), set(), set()

    def visit(name):
        if name in visited:
            return
        visited.add(name)
        if name not in info["sources"]:
            if not name.endswith(".c"):
                raise ValueError(f"Unexpected source in portable profile: {name}")
            sources.add(name)
            return
        for dep in info["depends"].get(name, []):
            if dep in info["sources"]:
                # Configure records provider support archives as dependencies,
                # rather than in the parent library's direct source list.
                visit(dep)
            elif dep in info["generate"] and dep.endswith((".h", ".c")):
                generated.add(dep)
        for source in info["sources"][name]:
            visit(source)

    visit("libcrypto")
    visit("libssl")
    generated.update(source for source in sources if source in info["generate"])
    return sources, generated


def snapshot(src, build, target, make):
    build.mkdir()
    command = ["perl", str(src / "Configure")]
    if target == PROFILES["windows"]:
        config = build / "mcpp-vc.conf"
        config.write_text(VC_CONFIG)
        command.append(f"--config={config.name}")
    run([*command, target, *OPTIONS], build)
    info = json.loads(run(["perl", "-I.", "-Mconfigdata", "-MJSON::PP", "-e",
                           r"print encode_json(\%unified_info)"], build))
    sources, generated = source_closure(info)
    # build_generated makes the public headers; add generated source and private
    # header prerequisites from the libssl/libcrypto object closure.
    run([make, "-j4", "build_generated", *sorted(generated)], build)
    prefix = f"../{src.name}/"
    originals = {name.removeprefix(prefix) for name in sources if name.startswith(prefix)}
    files = {}
    for path in sorted(build.rglob("*")):
        if path.is_file() and path.suffix in (".h", ".c"):
            name = path.relative_to(build).as_posix()
            content = path.read_text().replace(prefix, "")
            content = "\n".join(line.rstrip() for line in content.splitlines()) + "\n"
            files[name] = content
    # The maintenance compiler and timestamp are not the consumer's build info.
    files["crypto/buildinf.h"] = ('#define PLATFORM "platform: mcpp"\n'
                                   '#define DATE "built on: reproducible source build"\n'
                                   'static const char compiler_flags[] = "compiler: mcpp target toolchain";\n')
    return originals, {name for name in sources if name not in generated and not name.startswith(prefix)}, files


def platform_header(file, profiles):
    posix, darwin, windows = (profiles[name][file] for name in PROFILES)
    if posix == darwin == windows:
        return posix
    if file == "include/openssl/configuration.h":
        # Default install paths used by the source build, independent of the
        # maintenance host's package cache. Environment overrides work normally.
        paths = '''\n#if defined(OPENSSL_BUILDING_OPENSSL)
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
'''
    else:
        paths = ""
    # The same source tree serves each consumer's C environment. Win64 is LLP64,
    # whereas Linux and Darwin x86_64/aarch64 are LP64.
    return ("#if defined(_WIN32)\n" + windows + "#elif defined(__APPLE__)\n" + darwin
            + "#else\n" + posix + "#endif\n" + paths)


def version_file(name, contents):
    if len(set(contents.values())) == 1:
        return next(iter(contents.values()))
    # Resolve the release marker beside this package's generated files. A
    # different OpenSSL tree on a consumer's include path cannot select it.
    prefix = "../" * len(Path(name).parent.parts)
    parts = []
    for index, (version, content) in enumerate(contents.items()):
        condition = "if" if index == 0 else "elif"
        parts.append(f'#{condition} __has_include("{prefix}openssl-{version}/VERSION.dat")\n')
        parts.append(content)
    parts.append('#else\n#error Unsupported OpenSSL source version\n#endif\n')
    return "".join(parts)


def patterns(sources):
    """Use directory-grouped explicit source globs, never broad crypto/*.c."""
    common = set.intersection(*sources.values())
    groups = [("openssl-3.5.*", common)] + [
        (f"openssl-{version}*", paths - common) for version, paths in sources.items()
    ]
    result = []
    for prefix, paths in groups:
        directories = defaultdict(list)
        for name in sorted(paths):
            path = Path(name)
            directories[path.parent.as_posix()].append(path.stem)
        for directory, names in sorted(directories.items()):
            # Keep each line readable even in the larger crypto directories.
            for offset in range(0, len(names), 16):
                batch = names[offset:offset + 16]
                stem = batch[0] if len(batch) == 1 else "{" + ",".join(batch) + "}"
                result.append(f"{prefix}/{directory}/{stem}.c")
    return result


def lua_string(value):
    level = "=="
    while f"]{level}]" in value:
        level += "="
    return f"[{level}[\n{value}]{level}]"


def emit(snapshots):
    sources = {v: snapshots[v]["posix"][0] for v in VERSIONS}
    files = {}
    for version, profiles in snapshots.items():
        posix, darwin, windows = (profiles[name] for name in PROFILES)
        assert posix[0] == darwin[0]
        assert windows[0] - posix[0] == {"providers/implementations/storemgmt/winstore_store.c"}
        assert not posix[0] - windows[0]
        assert not posix[1] and not darwin[1] and not windows[1]
        assert posix[2].keys() == darwin[2].keys() == windows[2].keys()
        files[version] = {name: platform_header(name, {p: profiles[p][2] for p in PROFILES})
                          for name in posix[2]}
    assert all(files[v].keys() == files[next(iter(VERSIONS))].keys() for v in VERSIONS)
    generated = {
        f"mcpp_generated/{name}": version_file(f"mcpp_generated/{name}",
                                               {v: files[v][name] for v in VERSIONS})
        for name in files[next(iter(VERSIONS))]
    }
    generated["mcpp_generated/winstore.c"] = "#if defined(_WIN32)\n" + version_file("mcpp_generated/winstore.c", {
        v: f'#include "../openssl-{v}/providers/implementations/storemgmt/winstore_store.c"\n'
        for v in VERSIONS}) + "#endif\n"
    generated_sources = sorted(name for name in generated if name.endswith(".c"))
    source_entries = "\n".join(f'            "{name}",' for name in patterns(sources) + generated_sources)
    releases = "\n".join(f'''            ["{v}"] = {{
                url = {{
                    GLOBAL = "https://github.com/openssl/openssl/releases/download/openssl-{v}/openssl-{v}.tar.gz",
                    CN = "https://gitcode.com/mcpp-res/openssl/releases/download/{v}/openssl-{v}.tar.gz",
                }},
                sha256 = "{sha}",
                revision = 1,
            }},''' for v, sha in VERSIONS.items())
    entries = "\n".join(f'            ["{name}"] = {lua_string(content)},'
                        for name, content in sorted(generated.items()))
    return f'''-- compat.openssl — OpenSSL 3.5 LTS, static C library built in the consumer graph.
-- Generated by tools/compat-openssl/generate_descriptor.py from the pinned
-- release tarballs. Configure's portable no-asm static profile supplies the
-- precise libcrypto/libssl source closure and generated headers. Both published
-- versions select their own snapshots using the extracted release directory.
-- Upstream async_posix.h checks libc support and falls back to async_null on
-- musl. The compilation itself uses the consumer's C ABI and sysroot.
-- External build hooks that need ready-to-link archives use compat.openssl-host.
package = {{
    spec = "1", namespace = "compat", name = "openssl",
    description = "OpenSSL — TLS/crypto library (static source build)",
    licenses = {{ "Apache-2.0" }}, repo = "https://github.com/openssl/openssl", type = "package",
    xpm = {{
        linux = {{
{releases}
        }},
        macosx = {{ ref = "linux" }},
        windows = {{ ref = "linux" }},
    }},
    mcpp = {{
        language = "c++23", import_std = false, c_standard = "c11",
        targets = {{ openssl = {{ kind = "lib" }} }},
        include_dirs = {{
            "mcpp_generated/include", "mcpp_generated/crypto",
            "mcpp_generated/providers/common/include", "mcpp_generated/providers/common/include/prov",
            "openssl-3.5.*", "openssl-3.5.*/include", "openssl-3.5.*/crypto",
            "openssl-3.5.*/crypto/modes", "openssl-3.5.*/providers/common/include",
            "openssl-3.5.*/providers/fips/include", "openssl-3.5.*/providers/implementations/include",
        }},
        cflags = {{ "-DOPENSSL_BUILDING_OPENSSL", "-DSTATIC_LEGACY", "-DNDEBUG" }},
        linux = {{
            cflags = {{ "-D_GNU_SOURCE", "-DOPENSSL_PIC", "-DOPENSSL_USE_NODELETE", "-pthread" }},
            runtime = {{ libraries = {{ "dl", "pthread" }} }},
        }},
        macosx = {{
            cflags = {{ "-D_DARWIN_C_SOURCE", "-D_REENTRANT", "-DOPENSSL_PIC", "-DL_ENDIAN" }},
        }},
        windows = {{
            cflags = {{ "-DUNICODE", "-D_UNICODE", "-DWIN32_LEAN_AND_MEAN", "-DL_ENDIAN",
                        "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_DEPRECATE",
                        "-D_WINSOCK_DEPRECATED_NO_WARNINGS" }},
            runtime = {{ libraries = {{ "ws2_32", "crypt32", "advapi32", "user32", "gdi32", "bcrypt" }} }},
        }},
        sources = {{
{source_entries}
        }},
        generated_files = {{
{entries}
        }},
    }},
}}
'''


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("tarball_dir", type=Path)
    parser.add_argument("--make", default="make")
    parser.add_argument("--output", type=Path, default=OUTPUT)
    args = parser.parse_args()
    snapshots = {}
    with tempfile.TemporaryDirectory(prefix="openssl-mcpp-") as directory:
        root = Path(directory)
        for version, sha in VERSIONS.items():
            archive = args.tarball_dir / f"openssl-{version}.tar.gz"
            if hashlib.sha256(archive.read_bytes()).hexdigest() != sha:
                raise ValueError(f"SHA-256 mismatch: {archive}")
            with tarfile.open(archive) as tar:
                tar.extractall(root, filter="data")
            src = root / f"openssl-{version}"
            snapshots[version] = {name: snapshot(src, root / f"{version}-{name}", target, args.make)
                                  for name, target in PROFILES.items()}
    args.output.write_text(emit(snapshots))


if __name__ == "__main__":
    main()
