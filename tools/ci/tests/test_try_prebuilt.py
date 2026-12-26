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
    def asked(self, text, identity="compat.zlib", version="1.4"):
        data = tomllib.loads(t.with_try_prebuilt(text, identity, version))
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
        self.asked("[target.'cfg(unix)'.dependencies.grpc]\ngrpc = \"1.83.0\"\n", "grpc.grpc", "1.83.0")

    def test_the_version_asked_for_is_the_one_on_trial(self):
        self.assertEqual(self.asked('[dependencies.compat]\nzlib = "1.3.2"\n')["version"], "1.4")
        kept = self.asked('[dependencies.compat]\nzlib = { features = ["shared"], version = "1.3.2" }\n')
        self.assertEqual(kept, {"features": ["shared"], "version": "1.4", "try-prebuilt": True})

    def test_the_same_word_elsewhere_is_left(self):
        text = '[indices]\nzlib = "x"\n\n[dependencies.compat]\nzlib = "1.4"\n'
        self.assertIn('[indices]\nzlib = "x"\n', t.with_try_prebuilt(text, "compat.zlib", "1.4"))

    def test_a_form_that_is_not_rewritten_is_refused(self):
        with self.assertRaises(SystemExit):
            t.with_try_prebuilt('[dependencies.compat.zlib]\nversion = "1.4"\n', "compat.zlib", "1.4")

    def test_the_members_of_this_index_are_read(self):
        self.assertEqual(t.member_of("compat", "zlib"), "zlib")
        self.assertEqual(t.member_of("opencv", "opencv"), "opencv-module")
        # grpc-codegen asks for a feature the package of the defaults does not hold.
        self.assertEqual(t.member_of("grpc", "grpc"), "grpc-module")

    def members(self, directory, **manifests):
        for name, text in manifests.items():
            manifest = Path(directory) / "tests" / "members" / name / "mcpp.toml"
            manifest.parent.mkdir(parents=True)
            manifest.write_text(text, encoding="utf-8")
        return Path(directory)

    def test_the_member_asks_for_no_feature_the_package_lacks(self):
        with tempfile.TemporaryDirectory() as d:
            root = self.members(d, a='[dependencies.compat]\nlib = { version = "1", features = ["x", "y"] }\n',
                                b="[target.'cfg(unix)'.dependencies]\ncompat.lib = \"1\"\n",
                                c='[dependencies]\nother = "1"\n')
            self.assertEqual(t.member_of("compat", "lib", root=root), "b")
            self.assertEqual(t.member_of("compat", "lib", root=root, features=t.listed("y,x")), "a")
            self.assertEqual(t.member_of("compat", "lib", "a", root), "a")
            for wrong in (dict(name="lib", wanted="c"), dict(name="another")):
                with self.assertRaises(SystemExit):
                    t.member_of("compat", root=root, **wrong)

    def test_a_package_no_member_can_use_is_refused_with_what_they_ask(self):
        with tempfile.TemporaryDirectory() as d:
            root = self.members(d, a='[dependencies.compat]\nlib = { version = "1", features = ["x"] }\n')
            with self.assertRaisesRegex(SystemExit, r"a \(x\)"):
                t.member_of("compat", "lib", root=root)

    def test_the_member_reads_the_package_from_the_checkout(self):
        for text in ('[package]\nname = "a"\n', '[indices]\ncompat = { path = "../../.." }\n\n[package]\nname = "a"\n'):
            data = tomllib.loads(t.with_index(text, "grpc"))
            self.assertEqual(data["indices"]["grpc"], {"path": "../../.."})
            self.assertEqual(data["package"], {"name": "a"})
        stated = '[indices]\ngrpc = { path = "../../.." }\n'
        self.assertEqual(t.with_index(stated, "grpc"), stated)


class Toolchains(unittest.TestCase):
    def test_of_each_cxx_library_the_oldest_and_the_newest_a_leg_allows(self):
        def chosen(system, *legs):
            return t.toolchains_for(system, legs)
        self.assertEqual(chosen("linux-x86_64", ["glibc >=2.14"]),
                         ["gcc@15.1.0", "gcc@16.1.0", "llvm@20.1.7", "llvm@23.1.3"])
        self.assertEqual(chosen("linux-x86_64", ["libstdc++ >=16", "c++ >=23"]), ["gcc@16.1.0"])
        self.assertEqual(chosen("linux-x86_64", ["libstdc++ >=15"], ["libc++ >=23"]),
                         ["gcc@15.1.0", "gcc@16.1.0", "llvm@23.1.3"])
        self.assertEqual(chosen("macos-aarch64", ["libc++ >=22"]), ["llvm@22.1.8", "llvm@23.1.3"])
        self.assertEqual(chosen("windows-x86_64", ["msvc-stl >=14.44"]), ["default"])

    def test_a_leg_of_a_system_is_each_cxx_librarys(self):
        with tempfile.TemporaryDirectory() as d:
            (Path(d) / "mcpp.toml").write_text('[distribution.legs."x86_64-linux-gnu/libstdcxx"]\n'
                                               'requires = ["libstdc++ >=15"]\n'
                                               '[distribution.legs."x86_64-linux-gnu/libcxx"]\n'
                                               'requires = ["libc++ >=22"]\n', encoding="utf-8")
            self.assertEqual(t.requirements(Path(d), "x86_64-linux-gnu"), [["libstdc++ >=15"], ["libc++ >=22"]])
            self.assertEqual(t.requirements(Path(d), "aarch64-macos"), [])

    def test_an_input_states_the_toolchains_of_the_systems_it_names(self):
        text = "linux-x86_64=gcc@16.1.0,llvm@22.1.8 macos-aarch64=llvm@22.1.8"
        self.assertEqual(t.stated_for("linux-x86_64", text), ["gcc@16.1.0", "llvm@22.1.8"])
        self.assertEqual(t.stated_for("macos-aarch64", text), ["llvm@22.1.8"])
        self.assertEqual(t.stated_for("windows-x86_64", text), [])
        for wrong in ("gcc@16.1.0", "linux=gcc@16.1.0", "linux-x86_64="):
            with self.assertRaises(SystemExit):
                t.stated_for("linux-x86_64", wrong)

    def test_a_consumer_is_tried_with_what_a_library_is_made_with(self):
        for system, made in t.MADE_WITH.items():
            for toolchain in made:
                self.assertTrue(any(toolchain == library[0] for library in t.CONSUMERS[system]), (system, toolchain))


class Home(unittest.TestCase):
    def test_the_home_of_the_run_reads_the_two_checkouts(self):
        with tempfile.TemporaryDirectory() as d:
            home = Path(d) / "home"
            t.check_prebuilt.make_home(home, Path("/index"), Path("/some where/\"xim\" été"))
            stated = tomllib.loads((home / "config.toml").read_text(encoding="utf-8"))
            self.assertEqual(stated, {"xlings": {"provider": "builtin"},
                                      "index": {"repos": {"xim": {"url": "/some where/\"xim\" été"},
                                                          "mcpplibs": {"url": "/index"}}}})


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
