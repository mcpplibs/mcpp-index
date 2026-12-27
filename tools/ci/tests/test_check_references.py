#!/usr/bin/env python3
"""tests/lint/check_references.py: namespaces and references (rules M1, G3, G4)."""
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "tests" / "lint"))
import check_references as c  # noqa: E402


def descriptor(namespace="compat", name="thing", deps=""):
    head = f'namespace = "{namespace}", ' if namespace else ""
    return (f'package = {{ spec = "1", {head}name = "{name}", xpm = {{ linux = {{ {deps}'
            f'["1.0"] = {{ url = "https://example.invalid/a.tar.gz", sha256 = "aa" }} }} }} }}\n')


class References(unittest.TestCase):
    def setUp(self):
        self._tmp = tempfile.TemporaryDirectory()
        self.root = Path(self._tmp.name)
        (self.root / "pkgs/c").mkdir(parents=True)

    def tearDown(self):
        self._tmp.cleanup()

    def write(self, relative, text):
        (self.root / relative).parent.mkdir(parents=True, exist_ok=True)
        (self.root / relative).write_text(text)

    def commit(self):
        for args in (["add", "-A"], ["-c", "user.name=t", "-c", "user.email=t@t", "commit", "-qm", "c"]):
            subprocess.run(["git", "-C", str(self.root), *args], check=True)
        return subprocess.run(["git", "-C", str(self.root), "rev-parse", "HEAD"], check=True, capture_output=True,
                              text=True).stdout.strip()

    def test_a_package_has_a_namespace(self):
        self.write("pkgs/c/thing.lua", descriptor(namespace=None))
        self.assertIn("M1", c.check(self.root)[0])

    def test_a_reference_states_its_namespace(self):
        self.write("pkgs/c/thing.lua", descriptor(deps='deps = { "glibc@2.44" }, '))
        self.assertIn("G4", c.check(self.root)[0])

    def test_a_version_entrys_own_deps_are_read(self):
        def entry(deps):
            return ('package = { spec = "1", namespace = "xim", name = "thing", xpm = { linux = { ["1.0"] = { '
                    f'url = "https://example.invalid/a.tar.gz", sha256 = "aa", deps = {deps} }} }} }} }}\n')
        self.write("pkgs/c/thing.lua", entry('{ "glibc@2.44" }'))
        self.assertIn("G4: deps (linux 1.0)", c.check(self.root)[0])
        self.write("pkgs/c/thing.lua", entry('{ runtime = { "xim:thing@1.0" } }'))
        self.assertIn("G3", c.check(self.root)[0])

    def test_a_binding_is_not_named_as_what_it_binds(self):
        self.write("pkgs/c/thing.lua", descriptor(namespace="xim", deps='deps = { "xim:thing@1.0" }, '))
        self.assertIn("G3", c.check(self.root)[0])
        self.write("pkgs/c/thing.lua", descriptor(deps='deps = { "xim:thing@1.0" }, '))
        self.assertEqual(c.check(self.root), [])

    def test_only_a_new_reference_needs_a_version(self):
        subprocess.run(["git", "init", "-q", str(self.root)], check=True)
        self.write("pkgs/c/thing.lua", descriptor(deps='deps = { "xim:libffi" }, '))
        base = self.commit()
        self.write("pkgs/c/thing.lua", descriptor(deps='deps = { "xim:libffi", "xim:zlib@1.3" }, '))
        self.commit()
        self.assertEqual(c.check(self.root, base), [])
        self.write("pkgs/c/thing.lua", descriptor(deps='deps = { "xim:libffi", "xim:zlib" }, '))
        self.commit()
        self.assertIn("states no version", c.check(self.root, base)[0])

    def test_a_descriptor_that_moved_keeps_its_references(self):
        subprocess.run(["git", "init", "-q", str(self.root)], check=True)
        self.write("pkgs/c/thing.lua", descriptor(deps='deps = { "xim:libffi" }, '))
        base = self.commit()
        self.write("pkgs/mwrap-compat/thing.lua", (self.root / "pkgs/c/thing.lua").read_text())
        (self.root / "pkgs/c/thing.lua").unlink()
        self.commit()
        self.assertEqual(c.check(self.root, base), [])


if __name__ == "__main__":
    unittest.main()
