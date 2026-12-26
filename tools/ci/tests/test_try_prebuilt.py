"""tools/ci/try_prebuilt.py: the edits it makes and the names it chooses."""
import sys
import tempfile
import tomllib
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import try_prebuilt as t  # noqa: E402

REF = "xim:zlib-dev@1.4"


class Line(unittest.TestCase):
    def test_every_entry_written_out_holds_it_and_a_reference_does_not(self):
        text = ('xpm = {\n    linux = {\n        ["latest"] = { ref = "1.4" },\n        ["1.4"] = {\n'
                '            url = "u",\n        },\n    },\n'
                '    macosx = {\n        ["1.4"] = { url = "u", sha256 = "s" },\n    },\n'
                '    windows = {\n        ["1.4"] = { ref = "linux" },\n    },\n}\n')
        out = t.with_line(text, "1.4", REF)
        self.assertEqual(out.count(f'mcpp_prebuilt = "{REF}"'), 2)
        self.assertIn('["1.4"] = {\n            mcpp_prebuilt = "xim:zlib-dev@1.4",\n            url', out)
        self.assertIn('["1.4"] = { mcpp_prebuilt = "xim:zlib-dev@1.4", url = "u"', out)

    def test_a_version_the_descriptor_does_not_write_out_is_refused(self):
        with self.assertRaises(SystemExit):
            t.with_line('xpm = { linux = { ["1.3"] = { url = "u" } } }\n', "1.4", REF)


class Member(unittest.TestCase):
    def asked(self, text, identity="compat.zlib"):
        data = tomllib.loads(t.with_try_prebuilt(text, identity))
        deps = data.get("dependencies") or data["target"]["cfg(unix)"]["dependencies"]
        namespace, name = identity.split(".")
        value = deps.get(identity) or deps.get(namespace, {}).get(name) or deps.get(name)
        self.assertIs(value["try-prebuilt"], True)
        return value

    def test_each_form_a_member_writes(self):
        self.assertEqual(self.asked('[dependencies.compat]\nzlib = "1.4"\n')["version"], "1.4")
        self.assertEqual(self.asked('[dependencies]\nzlib = "1.4"  # the library\n')["version"], "1.4")
        self.assertEqual(self.asked('[dependencies]\ncompat.zlib = "1.4"\n')["version"], "1.4")
        kept = self.asked('[dependencies.compat]\nzlib = { version = "1.4", features = ["shared"] }\n')
        self.assertEqual(kept["features"], ["shared"])
        self.asked("[target.'cfg(unix)'.dependencies.grpc]\ngrpc = \"1.83.0\"\n", "grpc.grpc")

    def test_the_same_word_elsewhere_is_left(self):
        text = '[indices]\nzlib = "x"\n\n[dependencies.compat]\nzlib = "1.4"\n'
        self.assertIn('[indices]\nzlib = "x"\n', t.with_try_prebuilt(text, "compat.zlib"))

    def test_a_form_that_is_not_rewritten_is_refused(self):
        with self.assertRaises(SystemExit):
            t.with_try_prebuilt('[dependencies.compat.zlib]\nversion = "1.4"\n', "compat.zlib")

    def test_the_members_of_this_index_are_read(self):
        self.assertEqual(t.member_of("compat", "zlib"), "zlib")
        self.assertEqual(t.member_of("opencv", "opencv"), "opencv-module")


class Toolchains(unittest.TestCase):
    def test_the_oldest_the_range_allows_and_the_newest_tested(self):
        self.assertEqual(t.toolchains_for("linux", ["glibc >=2.14"]), ["gcc@15.1.0", "gcc@16.1.0", "llvm@23.1.3"])
        self.assertEqual(t.toolchains_for("linux", ["libstdc++ >=16", "c++ >=23"]), ["gcc@16.1.0", "llvm@23.1.3"])
        self.assertEqual(t.toolchains_for("macos", ["libc++ >=22"]), ["llvm@22.1.8", "llvm@23.1.3"])
        self.assertEqual(t.toolchains_for("windows", ["msvc >=19.44"]), ["default"])

    def test_the_range_is_the_one_of_the_leg_asked(self):
        with tempfile.TemporaryDirectory() as d:
            (Path(d) / "mcpp.toml").write_text('[distribution.legs."x86_64-linux-gnu/libstdcxx"]\n'
                                               'requires = ["libstdc++ >=16"]\n', encoding="utf-8")
            self.assertEqual(t.requirements(Path(d), "x86_64-linux-gnu"), ["libstdc++ >=16"])
            self.assertEqual(t.requirements(Path(d), "aarch64-macos"), [])


class Names(unittest.TestCase):
    def test_a_name_another_package_holds_takes_dev(self):
        with tempfile.TemporaryDirectory() as d:
            xim = Path(d)
            for name, body in (("zlib", "package = {}"), ("abseil", 'import("xim.pkgindex.library")')):
                path = xim / "pkgs" / name[0] / f"{name}.lua"
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(body, encoding="utf-8")
            self.assertEqual(t.xim_name("zlib", xim), "zlib-dev")
            self.assertEqual(t.xim_name("abseil", xim), "abseil")
            self.assertEqual(t.xim_name("re2", xim), "re2")

    def test_a_package_is_named_with_its_namespace(self):
        self.assertEqual(t.split_package("compat.zlib@1.4"), ("compat", "zlib", "1.4"))
        self.assertEqual(t.split_package("zlib@1.4"), ("compat", "zlib", "1.4"))
        with self.assertRaises(SystemExit):
            t.split_package("compat.zlib")


if __name__ == "__main__":
    unittest.main()
