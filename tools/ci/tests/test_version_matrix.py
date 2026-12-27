#!/usr/bin/env python3
"""tools/ci/version_matrix.py: every version of a project's package, when the
package or the project changed."""
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import version_matrix as module  # noqa: E402

DESCRIPTOR = "pkgs/mwrap-compat/openssl.lua"


class MatrixTests(unittest.TestCase):
    def test_a_changed_descriptor_selects_every_listed_version(self):
        rows = module.matrix([DESCRIPTOR], [])
        listed = {(p, v) for p, v in module.versions(DESCRIPTOR)}
        self.assertEqual(len(rows), len(listed))
        self.assertEqual({r["package"] for r in rows}, {"compat.openssl"})
        self.assertEqual({r["platform"] for r in rows}, {"linux", "macos", "windows"})

    def test_a_changed_project_and_a_full_run_select_it(self):
        self.assertTrue(module.matrix([], ["compat.openssl"]))
        self.assertTrue(module.matrix(["__ALL__"], []))

    def test_an_unrelated_change_selects_nothing(self):
        self.assertEqual(module.matrix(["pkgs/compat/zlib.lua"], []), [])
        self.assertEqual(module.matrix([], []), [])


if __name__ == "__main__":
    unittest.main()
