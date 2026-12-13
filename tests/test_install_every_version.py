"""python3 -m unittest tests.test_install_every_version

A descriptor that only moved to another directory is read at the path it had."""
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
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


if __name__ == "__main__":
    unittest.main()
