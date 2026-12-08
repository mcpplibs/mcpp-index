#!/usr/bin/env python3
"""The scan's source-outage gate, and the consumers a deprecated source leaves untested.

`scan-gate` reads the updater's plan. A package whose upstream cannot be read
(a deleted repository, HTTP 404) has a record with `status == "error"`. Such a
record does not stop the packages that are fine: the gate writes
`source_errors=true` to $GITHUB_OUTPUT and exits 0, so the `scan` job stays green
and `propose` still opens the update PRs of every healthy package; the job
`source-gate` of .github/workflows/xpkgindex-update.yml then turns the run red.
The alarm is not an exemption list. A source known to be gone is deprecated
(`status = "deprecated"`, no `extensions.autoupdate`; docs/automatic-updates.md),
which takes it out of the scan.

What still stops the run in `scan` itself is a scan that produced no usable
result: no plan, or a failure with no record that names a source.

`members` lists the consumers of deprecated sources that validate.yml cannot
build, so a run says they were not tested.
"""
import argparse
import json
import os
from pathlib import Path

REASON = "Deprecated package: its upstream source is gone (HTTP 404), so its consumers cannot be built."
MEMBERS = {"libmysqlclient", "mysql-connector-cpp"}


def gate(plan, outcome):
    """Return the scan's source errors; raise when the scan itself cannot be trusted."""
    errors = [record for record in plan["packages"] if record["status"] == "error"]
    if outcome not in {"success", "failure"}:
        raise RuntimeError(f"the scan step ended {outcome!r}: no result to read")
    if outcome == "failure" and not errors:
        raise RuntimeError("the scan step failed without a record that names a source")
    return errors


def report(message):
    print("::warning::" + message)
    if os.environ.get("GITHUB_STEP_SUMMARY"):
        with open(os.environ["GITHUB_STEP_SUMMARY"], "a", encoding="utf-8") as stream:
            stream.write("\n- **NOT TESTED — source outage:** " + message + "\n")


def announce(errors):
    for record in errors:
        print(f"::error::{record.get('id')} ({record.get('repo')}): {record.get('reason')}. "
              "If the source is gone for good, deprecate the package: docs/automatic-updates.md.")
    if os.environ.get("GITHUB_STEP_SUMMARY"):
        with open(os.environ["GITHUB_STEP_SUMMARY"], "a", encoding="utf-8") as stream:
            stream.write("\n### Unreadable upstream sources\n\n" + "".join(
                f"- `{r.get('id')}` ({r.get('repo')}): {r.get('reason')}\n" for r in errors))
    if os.environ.get("GITHUB_OUTPUT"):
        with open(os.environ["GITHUB_OUTPUT"], "a", encoding="utf-8") as stream:
            stream.write("source_errors=true\n")


def read_plan(path: Path | None) -> dict:
    if path is None:
        raise RuntimeError("scan produced no plan; the scan step did not run or failed before writing one")
    if not path.is_file():
        raise RuntimeError(f"scan plan is not a file: {path}")
    try:
        return json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        raise RuntimeError(f"cannot read scan plan {path}: {exc}") from exc


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("command", choices=("scan-gate", "members"))
    parser.add_argument("--plan", type=Path)
    parser.add_argument("--outcome")
    args = parser.parse_args()
    if args.command == "scan-gate":
        errors = gate(read_plan(args.plan), args.outcome)
        if errors:
            announce(errors)
    else:
        selected = os.environ["MEMBERS"].split()
        skipped = [member for member in selected if member in MEMBERS]
        if skipped:
            report(REASON + " Untested consumers: " + ", ".join(skipped))
        with open(os.environ["GITHUB_ENV"], "a", encoding="utf-8") as stream:
            stream.write("MEMBERS=" + " ".join(member for member in selected if member not in MEMBERS) + "\n")


if __name__ == "__main__":
    main()
