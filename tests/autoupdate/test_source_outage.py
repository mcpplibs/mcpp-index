"""The scan gate: a dead source is reported, never fatal to the other packages."""
import json
import os
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

import source_outage

DEAD = {"id": "compat:gone", "path": "pkgs/c/compat.gone.lua", "status": "error",
        "repo": "acme/gone", "reason": "HTTP Error 404: Not Found"}
FINE = {"id": "compat:fine", "status": "current"}


class GateTests(unittest.TestCase):
    def test_no_source_error_is_nothing_to_report(self):
        self.assertEqual(source_outage.gate({"packages": [FINE]}, "success"), [])

    def test_a_dead_source_is_returned_whatever_the_scan_outcome(self):
        for outcome in ("success", "failure"):
            with self.subTest(outcome=outcome):
                self.assertEqual(source_outage.gate({"packages": [FINE, DEAD]}, outcome), [DEAD])

    def test_no_dead_source_is_exempt(self):
        # There is no allowlist: libmysqlclient, once exempt, is reported like any other.
        mysql = {**DEAD, "id": "compat:libmysqlclient", "repo": "wellwei/libmysqlclient"}
        self.assertEqual(source_outage.gate({"packages": [mysql]}, "success"), [mysql])

    def test_a_failed_scan_that_names_no_source_is_not_trusted(self):
        with self.assertRaisesRegex(RuntimeError, "without a record that names a source"):
            source_outage.gate({"packages": [FINE]}, "failure")

    def test_a_scan_that_did_not_run_is_not_trusted(self):
        for outcome in ("skipped", "cancelled", None):
            with self.subTest(outcome=outcome), self.assertRaisesRegex(RuntimeError, "no result to read"):
                source_outage.gate({"packages": [FINE]}, outcome)


class CommandTests(unittest.TestCase):
    def run_gate(self, packages, outcome):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            plan = root / "plan.json"
            plan.write_text(json.dumps({"packages": packages}))
            output = root / "output"
            summary = root / "summary"
            argv = ["source_outage.py", "scan-gate", "--plan", str(plan), "--outcome", outcome]
            with patch("sys.argv", argv), patch.dict(os.environ, {
                    "GITHUB_OUTPUT": str(output), "GITHUB_STEP_SUMMARY": str(summary)}):
                source_outage.main()
            return (output.read_text() if output.exists() else "",
                    summary.read_text() if summary.exists() else "")

    def test_a_dead_source_sets_the_output_and_exits_normally(self):
        output, summary = self.run_gate([FINE, DEAD], "failure")
        self.assertEqual(output, "source_errors=true\n")
        self.assertIn("compat:gone", summary)

    def test_a_clean_scan_sets_nothing(self):
        self.assertEqual(self.run_gate([FINE], "success"), ("", ""))

    def test_an_unreadable_plan_is_fatal(self):
        with patch("sys.argv", ["source_outage.py", "scan-gate", "--outcome", "success"]), \
             self.assertRaisesRegex(RuntimeError, "no plan"):
            source_outage.main()

    def test_members_of_a_deprecated_source_are_dropped_and_reported(self):
        with tempfile.TemporaryDirectory() as directory:
            env_file = Path(directory) / "env"
            with patch("sys.argv", ["source_outage.py", "members"]), patch.dict(os.environ, {
                    "MEMBERS": "zlib libmysqlclient re2 mysql-connector-cpp",
                    "GITHUB_ENV": str(env_file)}):
                source_outage.main()
            self.assertEqual(env_file.read_text(), "MEMBERS=zlib re2\n")


if __name__ == "__main__":
    unittest.main()
