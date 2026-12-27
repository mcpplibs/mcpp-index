#!/usr/bin/env python3
"""tools/ci/check_binaries.py: what a descriptor downloads is read, and a binary the list does not name fails."""
import io
import sys
import tarfile
import tempfile
import textwrap
import unittest
import zipfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import check_binaries as c  # noqa: E402

ELF = b"\x7fELF\x02\x01\x01" + bytes(57)
PE = b"MZ" + bytes(58) + (64).to_bytes(4, "little") + b"PE\0\0" + bytes(32)
AR = b"!<arch>\nfoo.o/          "
MACHO = b"\xcf\xfa\xed\xfe" + bytes(28)
FAT = b"\xca\xfe\xba\xbe" + (2).to_bytes(4, "big") + bytes(40)
CLASS = b"\xca\xfe\xba\xbe\x00\x00\x00\x34" + bytes(40)

DESCRIPTOR = textwrap.dedent("""\
    package = {
        spec = "1",
        namespace = "compat",
        name = "thing",
        xpm = {
            linux = {
                ["1.0"] = { url = { GLOBAL = "https://example.invalid/thing.tar.gz", CN = "https://example.invalid/cn" },
                            sha256 = "aa" },
                ["latest"] = { ref = "1.0" },
            },
            macosx = { ref = "linux" },
        },
    }
    """)


def tar_gz(path, files):
    with tarfile.open(path, "w:gz") as tar:
        for name, data in files.items():
            info = tarfile.TarInfo(name)
            info.size = len(data)
            tar.addfile(info, io.BytesIO(data))


class Kinds(unittest.TestCase):
    def test_the_four_formats(self):
        self.assertEqual([c.kind(x) for x in (ELF, PE, AR, MACHO, FAT)], ["ELF", "PE", "ar", "Mach-O", "Mach-O"])

    def test_what_is_not_one(self):
        for data in (CLASS, b"MZ is how this text starts, and it has no header", b"#include <stdio.h>\n", b""):
            self.assertIsNone(c.kind(data))


class Archives(unittest.TestCase):
    def setUp(self):
        self._tmp = tempfile.TemporaryDirectory()
        self.dir = Path(self._tmp.name)

    def tearDown(self):
        self._tmp.cleanup()

    def test_a_tar_names_files_below_its_top_directory(self):
        tar_gz(self.dir / "a", {"thing-1.0/src/a.c": b"int a;\n", "thing-1.0/lib/a.so": ELF})
        self.assertEqual(c.binaries(self.dir / "a"), [("lib/a.so", "ELF")])

    def test_a_zip_without_a_top_directory_keeps_its_names(self):
        with zipfile.ZipFile(self.dir / "z", "w") as archive:
            archive.writestr("bin/a.dll", PE)
            archive.writestr("include/a.h", "int a;\n")
        self.assertEqual(c.binaries(self.dir / "z"), [("bin/a.dll", "PE")])

    def test_a_file_that_is_no_archive_is_read_itself(self):
        (self.dir / "f").write_bytes(ELF)
        self.assertEqual(c.binaries(self.dir / "f"), [("", "ELF")])
        (self.dir / "f").write_bytes(b"MIT License\n")
        self.assertEqual(c.binaries(self.dir / "f"), [])

    def test_an_archive_that_cannot_be_read_is_not_passed(self):
        (self.dir / "f").write_bytes(b"7z\xbc\xaf\x27\x1c" + bytes(20))
        with self.assertRaises(c.Unreadable):
            c.binaries(self.dir / "f")


class List(unittest.TestCase):
    def test_an_entry_names_a_file_a_directory_or_everything(self):
        self.assertTrue(c.covers("tests/data", "tests/data/x/y"))
        self.assertTrue(c.covers("thirdparty/_install*", "thirdparty/_install-arm/lib/a.a"))
        self.assertTrue(c.covers("a/b.so", "a/b.so"))
        self.assertTrue(c.covers(".", "anything"))
        self.assertFalse(c.covers("tests/data", "tests/data.so"))
        self.assertFalse(c.covers("tests/data", "src/tests/data/x"))

    def test_the_form(self):
        entries, problems = c.parse_exceptions("# c\n[unused]\ncompat.a | tests | fixtures\n")
        self.assertEqual((len(entries), problems), (1, []))
        for bad in ("compat.a | tests | no section\n", "[unused]\ncompat.a | tests\n", "[other]\n",
                    "[unused]\ncompat.a | tests | r\ncompat.a | tests | r\n"):
            self.assertTrue(c.parse_exceptions(bad)[1], bad)

    def test_to_migrate_only_shrinks(self):
        base = "[to-migrate]\ncompat.a | lib | why\n"
        more = base + "compat.a | bin | why\n"
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "pkgs/c").mkdir(parents=True)
            (root / "pkgs/c/a.lua").write_text('package = { spec = "1", namespace = "compat", name = "a", xpm = {} }\n')
            self.assertEqual(c.check_exceptions(base, base, root), [])
            self.assertEqual(c.check_exceptions("[to-migrate]\n", base, root), [])
            self.assertIn("only shrinks", c.check_exceptions(more, base, root)[0])
            self.assertIn("no package", c.check_exceptions("[unused]\ncompat.b | . | r\n", None, root)[0])

    def test_the_list_of_this_index(self):
        text = (c.ROOT / c.EXCEPTIONS).read_text(encoding="utf-8")
        self.assertEqual(c.check_exceptions(text, None), [])


class Scan(unittest.TestCase):
    def setUp(self):
        self._tmp = tempfile.TemporaryDirectory()
        self.root = Path(self._tmp.name)
        (self.root / "pkgs/c").mkdir(parents=True)
        self.path = self.root / "pkgs/c/thing.lua"
        self.path.write_text(DESCRIPTOR)

    def tearDown(self):
        self._tmp.cleanup()

    def scan(self, files, entries=()):
        def get(item, target):
            tar_gz(target, files)
        return c.scan([self.path], list(entries), None, self.root, get)

    def test_the_downloads_of_a_descriptor(self):
        self.assertEqual([(d.package, d.platform, d.version, d.sha256) for d in c.downloads(self.path)],
                         [("compat.thing", "linux", "1.0", "aa"), ("compat.thing", "macosx", "1.0", "aa")])

    def test_a_binary_fails_until_it_is_listed(self):
        files = {"thing/lib/a.a": AR, "thing/a.c": b"int a;\n"}
        report = self.scan(files)
        self.assertEqual([(f["package"], f["count"]) for f in report["findings"]], [("compat.thing", 1)])
        self.assertEqual(report["downloads"], 1, "one digest is read once")
        self.assertIn("lib/a.a", c.render(report))
        listed = c.Exception_("unused", "compat.thing", "lib", "r")
        report = self.scan(files, [listed])
        self.assertEqual((report["findings"], len(report["excused"])), ([], 1))

    def test_another_package_s_entry_does_not_excuse(self):
        other = c.Exception_("unused", "compat.other", ".", "r")
        self.assertTrue(self.scan({"thing/a.so": ELF}, [other])["findings"])


if __name__ == "__main__":
    unittest.main()
