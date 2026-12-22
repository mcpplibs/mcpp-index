#!/usr/bin/env python3
"""The members of the workspace: one directory each, one name each.

The CI scripts name a member by its directory's last component, and tell which
member a changed file belongs to by its path (tools/ci/select.sh). A member inside
another member, or two members of one name, would be selected under a name that is
not theirs, or not at all."""
from pathlib import Path
import tomllib
import unittest

ROOT = Path(__file__).resolve().parents[3]
MEMBERS = tomllib.loads((ROOT / "mcpp.toml").read_text(encoding="utf-8"))["workspace"]["members"]


class MemberTests(unittest.TestCase):
    def test_every_member_has_a_manifest(self):
        self.assertTrue(MEMBERS)
        self.assertEqual([m for m in MEMBERS if not (ROOT / m / "mcpp.toml").is_file()], [])

    def test_names_are_unique(self):
        names = [Path(m).name for m in MEMBERS]
        self.assertEqual(sorted({n for n in names if names.count(n) > 1}), [])

    def test_no_member_contains_another(self):
        nested = [(outer, inner) for outer in MEMBERS for inner in MEMBERS
                  if inner.startswith(outer + "/")]
        self.assertEqual(nested[:3], [])


if __name__ == "__main__":
    unittest.main()
