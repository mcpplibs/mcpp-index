"""python3 tools/ci/tests/test_install_every_version.py

Which versions a change installs: a descriptor that only moved is read at the path
it had; comments change nothing; a new or edited version installs alone; a change
outside the xpm table or of the platform's deps installs every version."""
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import install_every_version as module  # noqa: E402


def git(directory, *arguments):
    return subprocess.run(["git", *arguments], cwd=directory, check=True, capture_output=True, text=True).stdout.strip()


class Moved(unittest.TestCase):
    def test_a_move_is_found_and_an_edit_is_not(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            git(root, "init", "-q")
            git(root, "config", "user.email", "t@example.org")
            git(root, "config", "user.name", "t")
            (root / "pkgs" / "c").mkdir(parents=True)
            body = "package = { name = 'compat.zlib', xpm = {} }\n" * 20
            (root / "pkgs/c/compat.zlib.lua").write_text(body)
            (root / "pkgs/c/compat.other.lua").write_text("package = { name = 'compat.other' }\n" * 20)
            git(root, "add", "-A")
            git(root, "commit", "-qm", "base")
            base = git(root, "rev-parse", "HEAD")
            (root / "pkgs/compat").mkdir()
            git(root, "mv", "pkgs/c/compat.zlib.lua", "pkgs/compat/zlib.lua")
            (root / "pkgs/c/compat.other.lua").write_text("package = { name = 'compat.other', version = 2 }\n" * 20)
            git(root, "add", "-A")
            git(root, "commit", "-qm", "move")
            old_root = module.ROOT
            module.ROOT = root
            try:
                moved = module.renamed_from(base)
            finally:
                module.ROOT = old_root
            self.assertEqual(moved, {"pkgs/compat/zlib.lua": "pkgs/c/compat.zlib.lua"})


class Changed(unittest.TestCase):
    HEAD = 'package = { namespace = "compat", name = "demo",\n'
    AXIS_TABLE = {"linux": "linux", "macosx": "macosx", "windows": "windows"}[module.AXIS]

    def changed(self, before, after):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            git(root, "init", "-q")
            git(root, "config", "user.email", "t@example.org")
            git(root, "config", "user.name", "t")
            path = root / "demo.lua"
            path.write_text(before)
            git(root, "add", "-A")
            git(root, "commit", "-qm", "base")
            base = git(root, "rev-parse", "HEAD")
            path.write_text(after)
            old_root = module.ROOT
            module.ROOT = root
            try:
                with tempfile.TemporaryDirectory() as work:
                    return module.changed_versions(path, base, Path(work))
            finally:
                module.ROOT = old_root

    def descriptor(self, versions, mcpp="a", comment="", deps=""):
        body = ", ".join(f'["{v}"] = {{ sha256 = "{s}" }}' for v, s in versions)
        return (f'{self.HEAD} mcpp = "{mcpp}",{comment}\n'
                f' xpm = {{ {self.AXIS_TABLE} = {{ {deps}{body} }} }} }}\n')

    def test_a_new_or_edited_version_installs_alone(self):
        one = [("1.0.0", "a")]
        self.assertEqual(self.changed(self.descriptor(one), self.descriptor(one + [("1.1.0", "b")])), {"1.1.0"})
        self.assertEqual(self.changed(self.descriptor(one + [("1.1.0", "b")]),
                                      self.descriptor(one + [("1.1.0", "c")])), {"1.1.0"})

    def test_comments_change_nothing(self):
        one = [("1.0.0", "a")]
        self.assertEqual(self.changed(self.descriptor(one, comment=" -- tests/examples/demo"),
                                      "-- a new line of prose\n" + self.descriptor(one, comment=" -- moved")), set())

    def test_code_outside_xpm_or_the_platforms_deps_install_everything(self):
        one = [("1.0.0", "a")]
        self.assertIsNone(self.changed(self.descriptor(one, mcpp="a"), self.descriptor(one, mcpp="b")))
        self.assertIsNone(self.changed(self.descriptor(one), self.descriptor(one, deps='deps = { "x:y@1" }, ')))


if __name__ == "__main__":
    unittest.main()
