#!/usr/bin/env python3
"""tests/data/installed-templates.tsv: every row names a member of the workspace and
a script that exists, and a row runs exactly when its member is selected."""
import importlib.util
from pathlib import Path
import unittest
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[3]
spec = importlib.util.spec_from_file_location("check_installed_templates", ROOT / "tools/ci/check_installed_templates.py")
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)

TABLE = list(module.rows(module.TABLE.read_text(encoding="utf-8")))


class TableTests(unittest.TestCase):
    def test_every_member_and_script_exists(self):
        self.assertTrue(TABLE)
        for member, script, *_ in TABLE:
            with self.subTest(member=member):
                self.assertTrue((ROOT / "tests/members/mwrap" / member / "mcpp.toml").is_file())
                self.assertTrue((ROOT / "tools/ci" / script).is_file())

    def test_every_script_declares_the_options_its_row_passes(self):
        for member, script, arguments, *_ in TABLE:
            source = (ROOT / "tools/ci" / script).read_text(encoding="utf-8")
            for option in (a.split("=", 1)[0] for a in arguments if a.startswith("--")):
                with self.subTest(member=member, script=script, option=option):
                    self.assertIn(f'"{option}"', source)

    def test_only_selected_members_run_and_a_failure_does_not_hide_the_next(self):
        first = TABLE[0][0]
        repeated = [row for row in TABLE if row[0] == first]
        other = next(row[0] for row in TABLE if row[0] != first)
        seen = []

        def run(cmd, **kwargs):
            seen.append(cmd)
            return type("Done", (), {"returncode": 1})()

        with patch.object(module.subprocess, "run", run), \
             patch("sys.argv", ["x", "--mcpp", "mcpp", "--members", f"{first} {other}"]):
            self.assertEqual(module.main(), 1)
        self.assertEqual(len(seen), len(repeated) + len([r for r in TABLE if r[0] == other]))

    def test_nothing_selected_runs_nothing(self):
        with patch.object(module.subprocess, "run", side_effect=AssertionError("must not run")), \
             patch("sys.argv", ["x", "--mcpp", "mcpp", "--members", "not-a-member"]):
            self.assertEqual(module.main(), 0)


if __name__ == "__main__":
    unittest.main()
