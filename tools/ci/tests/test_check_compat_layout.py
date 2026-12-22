#!/usr/bin/env python3
"""python3 tools/ci/tests/test_check_compat_layout.py"""
import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "tests" / "lint"))
import check_compat_layout as layout  # noqa: E402


def descriptor(namespace: str, name: str, extra: str = "") -> str:
    return f'package = {{\n    namespace = "{namespace}",\n    name = "{name}",\n{extra}}}\n'


class Layout(unittest.TestCase):
    def tree(self, files: dict[str, str]) -> Path:
        directory = Path(self.enterContext(tempfile.TemporaryDirectory()))
        for relative, text in files.items():
            (directory / relative).parent.mkdir(parents=True, exist_ok=True)
            (directory / relative).write_text(text, encoding="utf-8")
        return directory

    def mirror(self, files: dict[str, str], hotfix: str | None = None) -> dict[str, str]:
        base = self.tree({f"pkgs/mwrap-compat/{n}": t for n, t in files.items()})
        record = f'source = "mcpplibs/mwrap"\ntree_sha256 = "{layout.tree_hash(base / "pkgs/mwrap-compat")}"\n'
        return {**{f"pkgs/mwrap-compat/{n}": t for n, t in files.items()}, "tools/mwrap-compat/SYNC.toml": record}

    def test_a_good_tree(self):
        root = self.tree({"pkgs/compat/curl.lua": descriptor("compat", "curl"), "pkgs/c/cmdline.lua": descriptor("mcpplibs", "cmdline"),
                          **self.mirror({"zlib.lua": descriptor("compat", "zlib")})})
        self.assertEqual(layout.check(root), [])

    def test_a_compat_package_elsewhere_is_found(self):
        root = self.tree({"pkgs/c/compat.zstd.lua": descriptor("compat", "zstd")})
        self.assertTrue(any("pkgs/compat/zstd.lua" in p for p in layout.check(root)))

    def test_the_inline_old_form_name_is_the_same_package(self):
        root = self.tree({"pkgs/compat/curl.lua": descriptor("compat", "compat.curl")})
        self.assertEqual(layout.check(root), [])

    def test_a_package_in_both_directories_has_two_owners(self):
        files = self.mirror({"zlib.lua": descriptor("compat", "zlib")})
        files["pkgs/compat/zlib.lua"] = descriptor("compat", "zlib")
        self.assertTrue(any("one owner" in p for p in layout.check(self.tree(files))))

    def test_other_namespaces_and_other_files_do_not_belong(self):
        root = self.tree({"pkgs/compat/x.lua": descriptor("mcpplibs", "x"), "pkgs/compat/notes.txt": "x"})
        found = layout.check(root)
        self.assertTrue(any("compat packages only" in p for p in found))
        self.assertTrue(any("descriptors only" in p for p in found))

    def test_a_hand_edited_mirror_is_found(self):
        files = self.mirror({"zlib.lua": descriptor("compat", "zlib")})
        files["pkgs/mwrap-compat/zlib.lua"] += "-- edited here\n"
        self.assertTrue(any("SYNC.toml records" in p or "not what its SYNC.toml" in p for p in layout.check(self.tree(files))))

    def test_a_mirror_has_no_autoupdate(self):
        files = self.mirror({"zlib.lua": descriptor("compat", "zlib", "    extensions = { autoupdate = { tag = 'v' } },\n")})
        self.assertTrue(any("autoupdate" in p for p in layout.check(self.tree(files))))

    def test_a_comment_about_autoupdate_is_not_one(self):
        files = self.mirror({"zlib.lua": "-- No extensions.autoupdate: the version moves with mwrap's pins.\n" + descriptor("compat", "zlib")})
        self.assertEqual(layout.check(self.tree(files)), [])

    def test_a_mirror_without_a_record(self):
        root = self.tree({"pkgs/mwrap-compat/zlib.lua": descriptor("compat", "zlib")})
        self.assertTrue(any("SYNC.toml is missing" in p for p in layout.check(root)))


if __name__ == "__main__":
    unittest.main()
