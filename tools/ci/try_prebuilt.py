#!/usr/bin/env python3
"""The steps of .github/workflows/prebuilt.yml that are not an mcpp command (docs/prebuilt.md).

  try_prebuilt.py plan --package <namespace.name@version> [--as <xim name>] --xim <xim-pkgindex> --out <dir>
          [--features <list>] [--systems <list>] [--no-native] [--no-images] [--member <name>] [--revision <n>]
      What the run makes: the package's name in the xim index, the legs of each system, the test member that
      uses it, and the descriptor with the `mcpp_prebuilt` line (written to <dir>, with the change as a patch).
      Prints the plan as `key=value` lines for a workflow. Needs lua.

  try_prebuilt.py make --package ... --system <system> --triple <leg> --archive <file> --xim <xim-pkgindex>
          [--features <list>] [--with <archive>] [--mcpp <mcpp>] [--toolchains <list>] [--home <dir>]
      The archive of one system: its library, made with the lowest toolchain of each C++ library, and, with
      `--with`, the legs of an archive made before (the images, whose leg is `<arch>-openkal`). The package is
      made as this checkout describes it.

  try_prebuilt.py use --package ... --as ... --member ... --descriptor <patched> --archive <file>
          --xim <xim-pkgindex> --triple <leg> [--mcpp <mcpp>] [--toolchains <list>] [--target <triple>]
          [--home <dir>]
      The index's own test member of the package, asked `try-prebuilt` of this version, built and run against
      the archive: with the oldest and the newest toolchain of each C++ library that a leg allows. mcpp
      fetches it as it will the published one, by the entry `mcpp emit xpkg` writes, which is added to the
      checkout of the xim index; the archive comes from a server of this program. Fails unless each build
      takes the package.

`make` and `use` run mcpp in a home of their own, whose indices are the two checkouts.
"""
import argparse
import contextlib
import difflib
import functools
import http.server
import json
import os
import re
import shutil
import subprocess
import sys
import tarfile
import tempfile
import threading
import tomllib
import zipfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import check_prebuilt  # noqa: E402

ROOT = check_prebuilt.ROOT

# system -> (the runner, the triple of its library, the systems' word in an asset's name, the architecture)
SYSTEMS = {
    "linux-x86_64": ("ubuntu-latest", "x86_64-linux-gnu", "linux", "x86_64"),
    "linux-aarch64": ("ubuntu-24.04-arm", "aarch64-linux-gnu", "linux", "aarch64"),
    "macos-aarch64": ("macos-15", "aarch64-macos", "macos", "aarch64"),
    # The oldest image of the runners: a leg serves the toolset it was made with and the later ones.
    "windows-x86_64": ("windows-2022", "x86_64-windows-msvc", "windows", "x86_64"),
    "windows-aarch64": ("windows-11-arm", "aarch64-windows-msvc", "windows", "aarch64"),
}

# The toolchains a library is made with on each system, the lowest of each C++ library: a leg serves the version it
# was made with and the later ones (mcpp SPEC-014 §4.9). A library of C is made with the first alone. `default` is
# mcpp's own choice on that machine. On Linux on aarch64 a GCC is mcpp's musl toolchain, whose programs take no
# library of the GNU system's, and 23.1.3 is the first LLVM of the xim index.
MADE_WITH = {
    "linux-x86_64": ("gcc@15.1.0", "llvm@20.1.7"),
    "linux-aarch64": ("llvm@23.1.3",),
    "macos-aarch64": ("llvm@20.1.7",),
    "windows-x86_64": ("default",),
    # Visual Studio's own compiler: clang 23.1.3 does not precompile the std module of its library for ARM64.
    "windows-aarch64": ("default",),
}

# The toolchains a consumer is tried with on each system, by C++ library and oldest first: of each library the
# oldest and the newest that a leg allows.
CONSUMERS = {
    "linux-x86_64": (("gcc@15.1.0", "gcc@16.1.0"), ("llvm@20.1.7", "llvm@22.1.8", "llvm@23.1.3")),
    "linux-aarch64": (("llvm@23.1.3",),),
    "macos-aarch64": (("llvm@20.1.7", "llvm@22.1.8", "llvm@23.1.3"),),
    "windows-x86_64": (("default",),),
    "windows-aarch64": (("default",),),
}


def split_package(text):
    """(namespace, name, version) of `namespace.name@version`; `compat` where no namespace is written."""
    match = re.fullmatch(r"([a-z0-9][a-z0-9_-]*(?:\.[a-z0-9][a-z0-9_-]*)*)@([0-9A-Za-z][0-9A-Za-z._+-]*)", text)
    if not match:
        raise SystemExit(f"--package: `{text}` is not `<namespace>.<name>@<version>`")
    qualified, version = match.groups()
    namespace, _, name = qualified.rpartition(".")
    return namespace or "compat", name, version


def descriptor_of(namespace, name, root=ROOT):
    """The descriptor of the package in this checkout."""
    qualified = f"{namespace}.{name}"
    for path in sorted(root.glob("pkgs/*/*.lua")):
        text = path.read_text(encoding="utf-8")
        stated = re.search(r'^\s*name\s*=\s*"([^"]+)"', text, re.M)
        space = re.search(r'^\s*namespace\s*=\s*"([^"]+)"', text, re.M)
        if not stated:
            continue
        found = stated.group(1)
        if found == qualified or (found == name and space and space.group(1) == namespace):
            return path
    raise SystemExit(f"no descriptor of {qualified} under pkgs/")


def xim_name(name, xim):
    """The library's name in the xim index, `-dev` where another package holds it."""
    taken = xim / "pkgs" / name[0] / f"{name}.lua"
    if taken.is_file() and "xim.pkgindex.library" not in taken.read_text(encoding="utf-8"):
        return f"{name}-dev"
    return name


def dependency_tables(data):
    """Every table of dependencies of a manifest, those of its conditions included."""
    for table in [data, *data.get("target", {}).values()]:
        yield from (table.get(key, {}) for key in ("dependencies", "dev-dependencies"))


def features_asked(manifest, identity):
    """The features `manifest` asks of `identity`; None where it does not depend on it."""
    namespace, _, name = identity.rpartition(".")
    asked = None
    for entries in dependency_tables(tomllib.loads(manifest.read_text(encoding="utf-8"))):
        # `compat.zlib = "1"` written flat is `entries["compat"]["zlib"]`, and `zlib` alone is compat's.
        forms = [entries.get(identity), entries.get(namespace, {}).get(name),
                 entries.get(name) if namespace == "compat" else None]
        for value in (form for form in forms if isinstance(form, (str, dict))):
            asked = (asked or set()) | set(value.get("features", []) if isinstance(value, dict) else [])
    return asked


def listed(text):
    """The words of a list written with commas or spaces."""
    return [word for word in re.split(r"[,\s]+", text) if word]


def member_of(namespace, name, wanted=None, root=ROOT, features=()):
    """The test member that uses the package made with `features`: the one named after it, else the first."""
    identity = f"{namespace}.{name}"
    members = sorted(p.parent for p in root.glob("tests/members/*/mcpp.toml"))
    users = {m.name: asked for m in members if (asked := features_asked(m / "mcpp.toml", identity)) is not None}
    if not users:
        raise SystemExit(f"no test member depends on {identity}: add one before the package is made")
    if wanted:
        if wanted not in users:
            raise SystemExit(f"tests/members/{wanted} does not depend on {identity}")
        return wanted
    served = [member for member, asked in users.items() if asked <= set(features)]
    if not served:
        raise SystemExit(f"each member that uses {identity} asks for more than the package holds: " + ", ".join(
            f"{member} ({', '.join(sorted(asked))})" for member, asked in users.items())
            + "; state the features with --features, or the member with --member where they are the package's defaults")
    return name if name in served else served[0]


def with_line(text, version, reference):
    """The descriptor with `mcpp_prebuilt = "<reference>"` in every entry of `version` that is written out."""
    opening = re.compile(r'^(?P<indent>[ \t]*)\["%s"\][ \t]*=[ \t]*\{(?P<rest>.*)$' % re.escape(version), re.M)

    def add(match):
        indent, rest = match.group("indent"), match.group("rest")
        head = f'{indent}["{version}"] = {{'
        if rest.strip().startswith("ref"):
            return match.group(0)
        if rest.strip():
            return f'{head} mcpp_prebuilt = "{reference}",{rest}'
        return f'{head}\n{indent}    mcpp_prebuilt = "{reference}",'

    out, count = opening.subn(add, text)
    if not count or out == text:
        raise SystemExit(f"the descriptor has no entry written out for {version}")
    return out


def with_try_prebuilt(text, identity, version):
    """The member's manifest with its dependency on `identity` at `version`, with `try-prebuilt = true`."""
    namespace, _, name = identity.rpartition(".")
    keys = [re.escape(identity), re.escape(name)]
    entry = re.compile(r'^(?P<head>[ \t]*(?:%s)[ \t]*=[ \t]*)(?P<value>"[^"]*"|\{.*\})(?P<tail>[ \t]*(?:#.*)?)$'
                       % "|".join(keys))
    section, out, count = "", [], 0
    for line in text.splitlines():
        header = re.match(r"^\s*\[+(.*?)\]+\s*(?:#.*)?$", line)
        if header:
            section = header.group(1)
        match = entry.match(line)
        dependencies = re.search(r"(?:^|\.)(?:dev-)?dependencies(?:\.(?P<namespace>.+))?$", section)
        if match and dependencies:
            written = match.group("head").split("=")[0].strip()
            under = dependencies.group("namespace")
            qualified = f"{under}.{written}" if under else written if "." in written else f"compat.{written}"
            if qualified == identity:
                value = match.group("value")
                value = (f'{{ version = "{version}", try-prebuilt = true }}' if value.startswith('"')
                         else "{ try-prebuilt = true, "
                              + re.sub(r'\bversion(\s*)=(\s*)"[^"]*"', rf'version\1=\2"{version}"', value[1:].lstrip()))
                line = match.group("head") + value + match.group("tail")
                count += 1
        out.append(line)
    result = "\n".join(out) + "\n"
    if not count:
        raise SystemExit(f"the member writes its dependency on {identity} in a form this script does not rewrite")
    tomllib.loads(result)
    return result


def with_index(text, namespace):
    """The member's manifest reading the packages of `namespace` from the checkout it stands in."""
    if namespace in tomllib.loads(text).get("indices", {}):
        return text
    line = f'{namespace if re.fullmatch(r"[A-Za-z0-9_-]+", namespace) else json.dumps(namespace)} = {{ path = "../../.." }}\n'
    header = re.search(r"^[ \t]*\[indices\][^\n]*\n", text, re.M)
    result = text[:header.end()] + line + text[header.end():] if header else f"{text.rstrip()}\n\n[indices]\n{line}"
    tomllib.loads(result)
    return result


def stated_for(system, text):
    """The toolchains `text` states for `system`: words `<system>=<toolchain>[,<toolchain>]`, as an input of the
    workflow states them for the systems it means; none where it does not name this one."""
    stated = {}
    for word in text.split():
        name, _, toolchains = word.partition("=")
        if name not in SYSTEMS or not toolchains:
            raise SystemExit(f"`{word}` is not `<system>=<toolchain>[,<toolchain>]`, with a system of: {' '.join(SYSTEMS)}")
        stated[name] = toolchains.split(",")
    return stated.get(system, [])


def allows(toolchain, requires):
    """Whether a consumer with `toolchain` has the C++ standard library that `requires` states."""
    family, _, version = toolchain.partition("@")
    library = {"gcc": "libstdc++", "llvm": "libc++"}.get(family)
    stated = [match.groups() for text in requires if (match := re.match(r"(libstdc\+\+|libc\+\+) >=(\d+)", text))]
    return all(name == library and int(version.split(".")[0]) >= int(least) for name, least in stated)


def toolchains_for(system, legs):
    """The toolchains the consumers on `system` are built with, for `legs`, the requirements of each leg."""
    out = []
    for library in CONSUMERS[system]:
        allowed = [t for t in library if any(allows(t, requires) for requires in legs)]
        out += allowed[:1] + allowed[-1:]
    return list(dict.fromkeys(out))


def requirements(directory, triple):
    """`requires` of each leg of `triple` in the package unpacked at `directory`."""
    manifest = tomllib.loads((directory / "mcpp.toml").read_text(encoding="utf-8"))
    return [stated.get("requires", []) for leg, stated in manifest.get("distribution", {}).get("legs", {}).items()
            if leg == triple or leg.startswith(triple + "/")]


def asks_for_a_cxx_library(archive, triple):
    """Whether the legs of `triple` in `archive` ask for a C++ standard library: each such library needs a leg."""
    with tempfile.TemporaryDirectory(prefix="try-prebuilt-") as scratch:
        unpack(archive, Path(scratch) / "package")
        legs = requirements(Path(scratch) / "package", triple)
    return any(re.match(r"(libstdc\+\+|libc\+\+) ", text) for requires in legs for text in requires)


def make(args):
    """The archive of one system: its library and, where asked, the legs of an archive made before."""
    # Images are made by the toolchain of their platform.
    chosen = stated_for(args.system, args.toolchains) or (
        ["default"] if args.triple.endswith("-openkal") else list(MADE_WITH[args.system]))
    features = ["--features", ",".join(listed(args.features))] if listed(args.features) else []
    args.archive.parent.mkdir(parents=True, exist_ok=True)

    # A file a process of the build still holds does not decide the package (Windows).
    scratch_directory = tempfile.TemporaryDirectory(prefix="try-prebuilt-", ignore_cleanup_errors=True)
    with scratch_directory as scratch:
        library = Path(scratch) / args.archive.name if args.beside else args.archive
        env = home_of(args, scratch)

        def mcpp(*words):
            print("$ " + " ".join(str(word) for word in (args.mcpp, *words)), flush=True)
            if subprocess.run([args.mcpp, *(str(word) for word in words)], env=env).returncode:
                raise SystemExit(f"{args.package}: the package was not made")

        def pack(toolchains):
            stated = [word for t in toolchains if t != "default" for word in ("--toolchain", t)]
            mcpp("pack", "--from", args.package, *features, "--target", args.triple, *stated,
                 "--pkg-format", "tar", "-o", library)

        pack(chosen[:1])
        if len(chosen) > 1 and asks_for_a_cxx_library(library, args.triple):
            pack(chosen)
        if args.beside:
            mcpp("pack", "--merge", library, "--merge", args.beside, "--pkg-format", "tar", "-o", args.archive)


def make_plan(args, root=ROOT):
    namespace, name, version = split_package(args.package)
    descriptor = descriptor_of(namespace, name, root)
    published = args.as_name or xim_name(name, args.xim)
    member = member_of(namespace, name, args.member, root, listed(args.features))
    reference = f"xim:{published}@{version}"

    relative = descriptor.relative_to(root).as_posix()
    before = descriptor.read_text(encoding="utf-8")
    after = with_line(before, version, reference)
    args.out.mkdir(parents=True, exist_ok=True)
    patched = args.out / descriptor.name
    patched.write_text(after, encoding="utf-8")
    said = [line for line in check_prebuilt.lua("prebuilts", patched) if line[3] == version and line[4] == reference]
    if not said:
        raise SystemExit(f"{relative}: the line was written where the index does not read it")
    patch = "".join(difflib.unified_diff(before.splitlines(True), after.splitlines(True),
                                         f"a/{relative}", f"b/{relative}"))
    (args.out / "line.patch").write_text(patch, encoding="utf-8")

    systems = args.systems.split()
    unknown = [s for s in systems if s not in SYSTEMS]
    if unknown or not systems:
        raise SystemExit(f"--systems takes words of: {' '.join(SYSTEMS)}")
    if not (args.native or args.images):
        raise SystemExit("neither a library of a system nor images: there is nothing to pack")
    if args.revision and not re.fullmatch(r"[1-9][0-9]*", args.revision):
        raise SystemExit("--revision is a number from 1")
    # A release of xlings-res is never replaced: a package made again for a version already published
    # goes under `<version>-r<N>` (xim-pkgindex docs/11-official-resources.md).
    release = f"{version}-r{args.revision}" if args.revision else version
    rows = []
    for system in systems:
        runner, triple, word, arch = SYSTEMS[system]
        asset = f"{published}-{release}-{word}-{arch}" if args.native else f"{published}-{release}-openkal-{arch}"
        rows.append({"system": system, "runner": runner, "triple": triple if args.native else "",
                     "arch": arch, "asset": asset})
    return {
        "name": published,
        "version": version,
        "release": release,
        "member": member,
        "descriptor": relative,
        "matrix": json.dumps({"include": rows}, separators=(",", ":")),
        "archs": " ".join(sorted({row["arch"] for row in rows})),
    }


def unpack(archive, directory):
    """The one directory an archive of `mcpp pack` holds, at `directory`."""
    with tempfile.TemporaryDirectory(dir=directory.parent) as scratch:
        if archive.suffix == ".zip":
            with zipfile.ZipFile(archive) as z:
                z.extractall(scratch)
        else:
            with tarfile.open(archive) as t:
                t.extractall(scratch, filter="data")
        entries = list(Path(scratch).iterdir())
        if len(entries) != 1 or not entries[0].is_dir():
            raise SystemExit(f"{archive.name} does not hold one directory")
        shutil.rmtree(directory, ignore_errors=True)
        entries[0].rename(directory)


class Files(http.server.SimpleHTTPRequestHandler):
    def log_message(self, *_):
        pass


@contextlib.contextmanager
def served(directory):
    """The files of `directory` at the address given, for as long as the block runs."""
    server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), functools.partial(Files, directory=str(directory)))
    threading.Thread(target=server.serve_forever, daemon=True).start()
    try:
        yield f"http://127.0.0.1:{server.server_address[1]}"
    finally:
        server.shutdown()
        server.server_close()


def run(command, **more):
    """What a command says that has to succeed."""
    ran = subprocess.run([str(word) for word in command], capture_output=True, text=True, encoding="utf-8",
                         errors="replace", **more)
    said = ran.stdout + ran.stderr
    if ran.returncode:
        raise SystemExit(f"$ {' '.join(str(word) for word in command)}\n{said}\nstatus {ran.returncode}")
    return said


def make_home(home, xim, index):
    """An mcpp home whose indices are the checkouts `xim` (of xim-pkgindex) and `index` (of this repository); only a
    registry of mcpp's own takes another xim index (docs/25 of mcpp)."""
    home.mkdir(parents=True, exist_ok=True)
    (home / "config.toml").write_text(f"""\
[xlings]
provider = "builtin"

[index.repos.xim]
url = {json.dumps(xim.as_posix(), ensure_ascii=False)}

[index.repos.mcpplibs]
url = {json.dumps(index.as_posix(), ensure_ascii=False)}
""", encoding="utf-8")


def home_of(args, scratch, root=ROOT):
    """The environment of an mcpp in the home of this run: `--home`, else one under `scratch`. A home that was there
    holds the data of the indices it read before."""
    home = (args.home or Path(scratch) / "home").resolve()
    make_home(home, args.xim.resolve(), root)
    env = {**os.environ, "MCPP_HOME": str(home)}
    run([args.mcpp, "index", "update"], env=env)
    return env


def list_locally(args, address, env):
    """The entry of the archive in the checkout of the xim index, read by the home of `env`."""
    xim = args.xim.resolve()
    entry = xim / "pkgs" / args.as_name[0] / f"{args.as_name}.lua"
    entry.parent.mkdir(parents=True, exist_ok=True)
    print(run([args.mcpp, "emit", "xpkg", "--package", args.archive.resolve(), "--name", args.as_name, "--url", address,
               "-o", entry], env=env), flush=True)
    author = ["-c", "user.name=try-prebuilt", "-c", "user.email=try-prebuilt@localhost"]
    run(["git", "-C", xim, "add", "-A", "pkgs"])
    run(["git", "-C", xim, *author, "commit", "-q", "--allow-empty", "-m", f"{args.as_name}: a package on trial"])
    run([args.mcpp, "index", "update"], env=env)


def use(args, root=ROOT):
    namespace, name, version = split_package(args.package)
    identity = f"{namespace}.{name}"
    # A file a process of the build still holds does not decide the trial (Windows).
    scratch_directory = tempfile.TemporaryDirectory(prefix="try-prebuilt-", ignore_cleanup_errors=True)
    with scratch_directory as scratch, served(args.archive.resolve().parent) as address:
        env = home_of(args, scratch, root)
        list_locally(args, address, env)
        unpack(args.archive.resolve(), Path(scratch) / "package")
        # A package of images alone is used by its interface, which any of the toolchains compiles.
        legs = requirements(Path(scratch) / "package", args.triple) or [[]]

        index = Path(scratch) / "index"
        shutil.copytree(root, index, ignore=shutil.ignore_patterns(".git", "target", ".mcpp", "__pycache__", args.xim.name))
        relative = descriptor_of(namespace, name, index).relative_to(index)
        shutil.copyfile(args.descriptor, index / relative)
        manifest = index / "tests" / "members" / args.member / "mcpp.toml"
        asking = with_try_prebuilt(manifest.read_text(encoding="utf-8"), identity, version)
        manifest.write_text(with_index(asking, namespace), encoding="utf-8")

        # Images are used by the toolchain of their platform.
        chosen = stated_for(args.system, args.toolchains) or (
            ["default"] if args.target else toolchains_for(args.system, legs))
        if not chosen:
            raise SystemExit(f"{identity} {version}: no listed toolchain meets {legs}; name one with --toolchains")
        for toolchain in chosen:
            build(args, index, identity, toolchain, env)


def build(args, index, identity, toolchain, env):
    namespace, name, version = split_package(args.package)
    command = [args.mcpp, "test", "-p", args.member]
    if toolchain != "default":
        command += ["--toolchain", toolchain]
    if args.target:
        command += ["--target", args.target]
    print("$ " + " ".join(command), flush=True)
    run = subprocess.run(command, cwd=index, env=env, capture_output=True, text=True, encoding="utf-8", errors="replace")
    said = run.stdout + run.stderr
    print(said, flush=True)
    if run.returncode:
        raise SystemExit(f"{identity} {version}: the member failed with the package (status {run.returncode})")
    plain = re.sub(r"\x1b\[[0-9;]*m", "", said)
    taken = re.search(r"^\s*Prebuilt\s+%s\s+%s\b.*$" % (re.escape(name), re.escape(version)), plain, re.M)
    if not taken:
        reason = re.search(r"^\s*Source\s+%s\s+%s\b.*$" % (re.escape(name), re.escape(version)), plain, re.M)
        raise SystemExit(f"{identity} {version}: the build did not take the package: "
                         f"{reason.group(0).strip() if reason else 'the build output names no form for it'}")
    print(f"{toolchain}: {taken.group(0).strip()}", flush=True)
    # The next build plans from nothing: what a build directory decided is not asked again.
    shutil.rmtree(index / "target", ignore_errors=True)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("command", choices=("plan", "make", "use"))
    parser.add_argument("--package", required=True)
    parser.add_argument("--as", dest="as_name", default="", help="the package's name in the xim index")
    parser.add_argument("--member", default="")
    parser.add_argument("--features", default="", help="the features the package is made with, beside its defaults")
    parser.add_argument("--revision", default="")
    parser.add_argument("--xim", type=Path)
    parser.add_argument("--out", type=Path)
    parser.add_argument("--systems", default=" ".join(SYSTEMS))
    parser.add_argument("--no-native", dest="native", action="store_false")
    parser.add_argument("--no-images", dest="images", action="store_false")
    parser.add_argument("--descriptor", type=Path)
    parser.add_argument("--archive", type=Path)
    parser.add_argument("--mcpp", default=os.environ.get("MCPP", "mcpp"))
    parser.add_argument("--with", dest="beside", type=Path, help="an archive whose legs the one made holds as well")
    parser.add_argument("--toolchains", default="", help="<system>=<toolchain>[,<toolchain>] ..., instead of the listed ones")
    parser.add_argument("--system", default="linux-x86_64", choices=tuple(SYSTEMS))
    parser.add_argument("--triple", default="", help="the leg of the system")
    parser.add_argument("--target", default="")
    parser.add_argument("--home", type=Path, help="the mcpp home of the run, kept for the next one; without it, a new one")
    args = parser.parse_args(argv)
    # What mcpp says is UTF-8, which the console of a Windows runner is not.
    sys.stdout.reconfigure(encoding="utf-8", errors="replace")

    if args.command == "plan":
        if not args.xim or not (args.xim / "pkgs").is_dir() or not args.out:
            parser.error("plan needs --xim (a checkout of openxlings/xim-pkgindex) and --out")
        for key, value in make_plan(args).items():
            print(f"{key}={value}")
    elif args.command == "make":
        if not (args.triple and args.archive and args.xim):
            parser.error("make needs --triple, --archive and --xim")
        make(args)
    else:
        if not (args.as_name and args.member and args.descriptor and args.archive and args.xim):
            parser.error("use needs --as, --member, --descriptor, --archive and --xim")
        use(args)
    return 0


if __name__ == "__main__":
    sys.exit(main())
