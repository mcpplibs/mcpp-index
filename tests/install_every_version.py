#!/usr/bin/env python3
"""Install every version a changed descriptor lists, once each.

WHY THIS EXISTS

A workspace member depends on one version of a package, usually the newest, so
the members test only that version. A descriptor whose install() branches on
the version runs its other branches nowhere in this index's CI. On 2026-12-03
the cmdline entry gained such a branch for 0.0.1; it looked for the unpacked
tree in install_dir before the tree was placed there, every install of 0.0.1
failed, and the members (which use 0.1.0) passed. mcpp's own CI depends on
0.0.1 and failed on every pull request from then on.

THE RULE

  Every version a changed descriptor lists for this platform installs: the
  archive is fetched, install() runs, and mcpp reads the package's manifest.

Each version is fetched by `mcpp fetch` in a project of its own that depends on
exactly that version, against a home whose built-in index is this checkout
(tests/prepare_builtin_index.py). The project is the one member of a workspace
whose root carries this index's `[workspace.dependencies]`, the choices for the
whole graph the members are built with (a package whose own manifest pins a
version another of its dependencies does not take is resolved by them as it is
for a member). An alias (`latest = { ref = ... }`) names a version already
listed and is not fetched twice.

Usage: tests/install_every_version.py --mcpp <mcpp> <descriptor.lua> [...]
"""
import argparse
import json
import os
from pathlib import Path
import platform
import subprocess
import sys
import tempfile
import tomllib

AXIS = {"Linux": "linux", "Darwin": "macosx", "Windows": "windows"}[platform.system()]


def listed(mcpp, descriptor):
    out = subprocess.run([mcpp, "xpkg", "parse", "--format", "json", str(descriptor)],
                         check=True, capture_output=True, text=True).stdout
    data = json.loads(out)["data"]
    versions = [v for v in data.get("versions", {}).get(AXIS, []) if v[:1].isdigit()]
    return data.get("namespace", ""), data["name"], versions


def dependency_key(namespace, name):
    if namespace in ("", "mcpplibs.default"):
        return name
    return f"{namespace}.{name}"


def toml_value(value):
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, str):
        return '"' + value.replace("\\", "\\\\").replace('"', '\\"') + '"'
    if isinstance(value, dict):
        return "{ " + ", ".join(f"{k} = {toml_value(v)}" for k, v in value.items()) + " }"
    return str(value)


def graph_choices():
    """This index's `[workspace.dependencies]`, written as the same table."""
    root = Path(__file__).resolve().parents[1] / "mcpp.toml"
    choices = tomllib.loads(root.read_text(encoding="utf-8")).get("workspace", {}).get("dependencies", {})
    lines = []
    for namespace, entries in choices.items():
        if isinstance(entries, dict) and not ({"version", "path", "git"} & entries.keys()):
            lines.append(f"[workspace.dependencies.{namespace}]")
            lines += [f"{name} = {toml_value(value)}" for name, value in entries.items()]
        else:
            lines.append(f"[workspace.dependencies]\n{namespace} = {toml_value(entries)}")
    return "\n".join(lines) + "\n"


def fetch(mcpp, namespace, name, version, workdir, choices):
    root = workdir / f"{namespace or 'default'}.{name}-{version}"
    project = root / "probe"
    (project / "src").mkdir(parents=True)
    (project / "src" / "main.cpp").write_text("int main() { return 0; }\n")
    (root / "mcpp.toml").write_text('[workspace]\nmembers = ["probe"]\n\n' + choices)
    (project / "mcpp.toml").write_text(
        "[package]\n"
        'name = "every-version"\n'
        'version = "0.1.0"\n\n'
        "[dependencies]\n"
        f'{dependency_key(namespace, name)} = {{ version = "{version}" }}\n')
    run = subprocess.run([mcpp, "fetch"], cwd=project, capture_output=True, text=True)
    return run.returncode, run.stdout + run.stderr


def main():
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--mcpp", required=True)
    parser.add_argument("descriptors", nargs="+", type=Path)
    args = parser.parse_args()
    failed = []
    choices = graph_choices()
    with tempfile.TemporaryDirectory(prefix="every-version-") as directory:
        workdir = Path(directory)
        for descriptor in args.descriptors:
            if not descriptor.is_file():
                continue  # removed by the change
            namespace, name, versions = listed(args.mcpp, descriptor)
            if not versions:
                print(f"{descriptor}: lists no version for {AXIS}")
                continue
            for version in versions:
                code, log = fetch(args.mcpp, namespace, name, version, workdir, choices)
                status = "ok" if code == 0 else f"FAILED ({code})"
                print(f"{dependency_key(namespace, name)}@{version}: {status}", flush=True)
                if code != 0:
                    failed.append((descriptor, version))
                    print(log, file=sys.stderr)
                    print(f"::error file={descriptor}::version {version} does not install on {AXIS}",
                          file=sys.stderr)
    if failed:
        print(f"{len(failed)} listed version(s) do not install", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
