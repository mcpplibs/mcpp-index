#!/usr/bin/env python3
"""What the `mcpp_prebuilt` lines of this index state, held to them (mcpp SPEC-014 §4.11).

A version of pkgs/** may name the library package a consumer that asks `try-prebuilt` takes instead of compiling the
package: `mcpp_prebuilt = "xim:<package>@<version>"`. The line is a statement about an archive another index names, so
it is checked against that index and by mcpp itself; the rule that decides whether a package serves a build is the
engine's and is not written here.

  check_prebuilt.py list  [--pkgs <names>]                   the lines of the changed descriptors, as JSON
  check_prebuilt.py xim   --xim <xim-pkgindex> [--pkgs ...]  the xim index has the referenced version, for each
                                                             system whose entry states the line
  check_prebuilt.py serve --mcpp <mcpp> [--pkgs ...]         on this machine, a project that asks `try-prebuilt` is
          [--toolchain <spec>] [--target <triple>]           given the package: mcpp fetches the archive (once, by its
          [--lines <json>]                                   digest), checks the package's record and picks the leg,
                                                             and `mcpp why features` says what it did. Nothing is
                                                             compiled. `--lines` takes what `list` printed, for a
                                                             runner that has no lua.

`--pkgs` is what the `select` job states: descriptor paths separated by spaces, `__ALL__` for every descriptor, or
nothing.
"""
import argparse
import json
import os
import platform
import re
import subprocess
import sys
import tempfile
import tomllib
from collections import namedtuple
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
XPM = ROOT / "tools" / "ci" / "xpm.lua"
# A package of the xim index in full: `xim:<name>@<version>` for an official one, `<namespace>:<name>@<version>`
# for one that has a namespace of its own (docs/specs/distribution-policy.md, G4).
REFERENCE = re.compile(r"^([A-Za-z0-9][A-Za-z0-9._-]*):([A-Za-z0-9][A-Za-z0-9._+-]*)@([^@\s:]+)$")
SYSTEM = {"Linux": "linux", "Darwin": "macosx", "Windows": "windows"}

Line = namedtuple("Line", "path namespace name system version reference sha256")


def lua(mode, path):
    out = subprocess.run([os.environ.get("LUA", "lua5.4"), str(XPM), mode, str(path)], check=True,
                         capture_output=True, text=True).stdout
    return [line.split("\t") for line in out.splitlines() if line]


def descriptors(pkgs, root=ROOT):
    """The descriptors `--pkgs` names."""
    if pkgs is None or pkgs.strip() == "__ALL__":
        return sorted(root.glob("pkgs/*/*.lua"))
    return [root / p for p in pkgs.split() if (root / p).is_file()]


def stated(paths):
    """Every `mcpp_prebuilt` line of `paths`, one for each system whose entry states it."""
    found = []
    for path in paths:
        if "mcpp_prebuilt" not in path.read_text(encoding="utf-8"):
            continue
        for namespace, name, system, version, reference, sha256 in lua("prebuilts", path):
            if namespace and name.startswith(namespace + "."):
                name = name[len(namespace) + 1:]
            found.append(Line(path, namespace, name, system, version, reference, sha256))
    return found


def as_json(lines, root=ROOT):
    return json.dumps([{**line._asdict(), "path": line.path.relative_to(root).as_posix()} for line in lines],
                      separators=(",", ":"))


def from_json(text, root=ROOT):
    return [Line(**{**line, "path": root / line["path"]}) for line in json.loads(text)]


def identity(line):
    return f"{line.namespace}.{line.name}" if line.namespace else line.name


def submit_command(line):
    return (f"gh workflow run prebuilt.yml -R mcpplibs/mcpp-index -f package={identity(line)}@{line.version} "
            "-f publish=true")


# ---------------------------------------------------------------------------- the xim index

def xim_recipe(xim, namespace, name):
    """The recipe of `<namespace>:<name>` in the xim index, or None. A recipe that states no namespace is `xim`'s."""
    first = xim / "pkgs" / name[0] / f"{name}.lua"
    for path in [first, *sorted(set(xim.glob(f"pkgs/*/{name}.lua")) - {first})]:
        if path.is_file() and (lua("references", path)[0][1] or "xim") == namespace:
            return path
    return None


def xim_versions(xim, namespace, name):
    """{system: {version, ...}} of the xim entry, or None when the index has no such package."""
    path = xim_recipe(xim, namespace, name)
    if path is None:
        return None
    out = {}
    for system, version, _arch, _sha256 in lua("archives", path):
        out.setdefault(system, set()).add(version)
    return out


def check_xim(lines, xim):
    problems = []
    for line in lines:
        where = f"{line.path.name}: {identity(line)} {line.version} ({line.system})"
        match = REFERENCE.match(line.reference)
        if not match:
            problems.append(f"{where}: `{line.reference}` is not `<namespace>:<package>@<version>` "
                            "(`xim:` for an official package)")
            continue
        namespace, name, version = match.groups()
        listed = xim_versions(xim, namespace, name)
        if listed and version in listed.get(line.system, ()):
            continue
        if listed is None:
            what = f"the xim index has no package `{namespace}:{name}`"
        else:
            have = ", ".join(sorted(listed.get(line.system, ()))) or "none"
            what = f"the xim index lists no {version} of `{name}` for {line.system} (it lists {have})"
        problems.append(f"{where}: {what}.\n"
                        f"    Make the package and submit it: {submit_command(line)}\n"
                        "    then open the pull request to openxlings/xim-pkgindex with the entry the run writes; "
                        "this line waits until it is merged.")
    return problems


# ---------------------------------------------------------------------------- mcpp is asked

def member_features(root=ROOT):
    """{identity: [features, ...]}: each set of features that a test member of the index asks of each package."""
    asked = {}

    def ask(name, features):
        sets = asked.setdefault(name, [])
        if features not in sets:
            sets.append(features)

    def walk(table, prefix):
        for key, value in table.items():
            name = f"{prefix}{key}"
            if isinstance(value, dict) and not ({"version", "path", "git", "features"} & value.keys()):
                walk(value, name + ".")
            else:
                ask(name, set(value.get("features", [])) if isinstance(value, dict) else set())

    for manifest in sorted(root.glob("tests/members/**/mcpp.toml")):
        data = tomllib.loads(manifest.read_text(encoding="utf-8"))
        for table in [data] + list(data.get("target", {}).values()):
            for key in ("dependencies", "dev-dependencies"):
                walk(table.get(key, {}), "")
    return asked


def toml_string(text):
    return json.dumps(text)


def make_home(home, index, xim=None):
    """An mcpp home whose index is the checkout `index` (of this repository), and whose xim index is the checkout `xim`
    where one is given; only a registry of mcpp's own takes another xim index (docs/25 of mcpp)."""
    home.mkdir(parents=True, exist_ok=True)
    repos = {"mcpplibs": index, **({"xim": xim} if xim else {})}
    (home / "config.toml").write_text('[xlings]\nprovider = "builtin"\n' + "".join(
        f"\n[index.repos.{name}]\nurl = {json.dumps(path.as_posix(), ensure_ascii=False)}\n" for name, path in repos.items()),
        encoding="utf-8")


def consumer(directory, line, features, prebuilt=True):
    """A project whose one dependency is the package, asked prebuilt or from source."""
    table = f"dependencies.{line.namespace}" if line.namespace else "dependencies"
    spec = f"version = {toml_string(line.version)}" + (", try-prebuilt = true" if prebuilt else "")
    if features:
        spec += f", features = [{', '.join(toml_string(f) for f in sorted(features))}]"
    (directory / "src").mkdir(parents=True, exist_ok=True)
    (directory / "mcpp.toml").write_text(
        f'[package]\nname = "prebuilt-check"\nversion = "0.1.0"\n\n'
        f'[{table}]\n{line.name} = {{ {spec} }}\n', encoding="utf-8")
    (directory / "src" / "main.cpp").write_text("int main() {}\n", encoding="utf-8")


REFUSED = "mcpp refused the project: "


def answer(envelope, line):
    """None when the build takes the package; else why it does not."""
    data = envelope.get("data", {})
    if data.get("status") != "ok":
        messages = [d.get("message", "") for d in envelope.get("diagnostics", [])]
        return REFUSED + "; ".join(messages)
    for package in data.get("packages", []):
        described = package.get("package", {})
        if package.get("root") or described.get("name") not in (line.name, identity(line)):
            continue
        choice = package.get("prebuilt")
        if choice is None:
            return "mcpp did not try it: the engine does not read `mcpp_prebuilt` (mcpp 2026.12.26.1 or later)"
        if choice.get("form") != "source":
            return None
        return choice.get("reason", "built from source")
    return "the package is not in the graph of this system"


def ask(line, mcpp, arguments, features, env, prebuilt=True):
    """Why mcpp does not give a project the package; None where it does."""
    with tempfile.TemporaryDirectory(prefix="prebuilt-", ignore_cleanup_errors=True) as directory:
        project = Path(directory)
        consumer(project, line, features, prebuilt)
        run = subprocess.run([str(mcpp), "why", "features", "--format", "json", *arguments], cwd=project, env=env,
                             capture_output=True, text=True)
    try:
        return answer(json.loads(run.stdout), line)
    except json.JSONDecodeError:
        return f"mcpp answered no JSON (status {run.returncode}): {run.stderr.strip()[-2000:]}"


def serve(lines, mcpp, toolchain=None, target=None, system=None, root=ROOT):
    system = system or SYSTEM[platform.system()]
    lines = [line for line in lines if line.system == system]
    asked = member_features(root)
    arguments = [*(["--toolchain", toolchain] if toolchain else []), *(["--target", target] if target else [])]
    problems = []
    # A package is taken with those it needs, whose lines are in this index as well: the home's index is this checkout,
    # as every home's is once the change is merged.
    with tempfile.TemporaryDirectory(prefix="prebuilt-home-", ignore_cleanup_errors=True) as directory:
        make_home(Path(directory), root)
        env = {**os.environ, "MCPP_HOME": directory}
        if lines:
            subprocess.run([str(mcpp), "index", "update"], cwd=directory, env=env, stdout=subprocess.DEVNULL, check=True)
        for line in lines:
            where = f"{identity(line)} {line.version} <- {line.reference}" + (f" for {target}" if target else "")
            # A feature the package was not made with, or one it was made with that changes how it is built, has the
            # project build from source. One of the sets of features the members ask is served; the others are told.
            reasons = []
            for features in sorted(asked.get(identity(line)) or [set()], key=len):
                said = f" with {', '.join(sorted(features))}" if features else ""
                why = ask(line, mcpp, arguments, features, env)
                # Refused without the line as well: the version is not for this machine, by its own sources, and the
                # line has no build to serve.
                if (why or "").startswith(REFUSED) and \
                        (ask(line, mcpp, arguments, features, env, prebuilt=False) or "").startswith(REFUSED):
                    print(f"not for this machine: {where}{said}: {why}", flush=True)
                    continue
                print(f"built from source: {where}{said}: {why}" if why else f"served: {where}{said}", flush=True)
                reasons.append(why)
            if reasons and all(reasons):
                problems.append(f"{line.path.name}: {where}: {reasons[0]}")
    print(f"asked mcpp about {len(lines)} line(s) on {system}")
    return problems


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("command", choices=("list", "xim", "serve"))
    parser.add_argument("--pkgs", help="descriptor paths, or __ALL__ (the default)")
    parser.add_argument("--xim", type=Path, help="a checkout of openxlings/xim-pkgindex")
    parser.add_argument("--mcpp", default=os.environ.get("MCPP", "mcpp"))
    parser.add_argument("--toolchain")
    parser.add_argument("--target")
    parser.add_argument("--lines", help="what `list` printed")
    args = parser.parse_args(argv)

    lines = from_json(args.lines) if args.lines else stated(descriptors(args.pkgs))
    if args.command == "list":
        print(as_json(lines))
        return 0
    if args.command == "xim":
        if not args.xim or not (args.xim / "pkgs").is_dir():
            parser.error("--xim names a checkout of openxlings/xim-pkgindex")
        problems = check_xim(lines, args.xim)
    else:
        problems = serve(lines, args.mcpp, args.toolchain, args.target)
    for problem in problems:
        print(f"::error::{problem}" if os.environ.get("GITHUB_ACTIONS") else problem, file=sys.stderr)
    print(f"{len(lines)} line(s) checked, {len(problems)} problem(s)")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
