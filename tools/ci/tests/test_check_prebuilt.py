#!/usr/bin/env python3
"""tools/ci/check_prebuilt.py: a `mcpp_prebuilt` line is held to the xim index and to what mcpp says of it."""
import sys
import tempfile
import textwrap
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import check_prebuilt as c  # noqa: E402

DIGEST = "a" * 64

DESCRIPTOR = textwrap.dedent(f"""\
    package = {{
        spec = "1",
        namespace = "compat",
        name = "zlib",
        xpm = {{
            linux = {{
                ["1.3.2"] = {{ url = "https://example.invalid/z-1.3.2.tar.gz", sha256 = "{DIGEST}" }},
                ["1.4"] = {{ url = "https://example.invalid/z-1.4.tar.gz", sha256 = "{DIGEST}",
                           mcpp_prebuilt = "xim:zlib-dev@1.4" }},
            }},
            macosx = {{ ref = "linux" }},
        }},
    }}
    """)

# As `mcpp emit xpkg --package` writes one: digests by architecture, `latest` by reference.
XIM = textwrap.dedent(f"""\
    package = {{
        spec = "2",
        name = "zlib-dev",
        archs = {{ "x86_64", "aarch64" }},
        xpm = {{
            linux = {{
                ["latest"] = {{ ref = "1.4" }},
                ["1.4"] = {{ url = "https://example.invalid/zlib-1.4-${{arch}}.tar.gz",
                           sha256 = {{ x86_64 = "{DIGEST}", aarch64 = "{DIGEST}" }} }},
            }},
            macosx = {{ ["1.4"] = {{ url = "https://example.invalid/zlib-1.4.tar.gz", sha256 = "{DIGEST}" }} }},
        }},
    }}
    import("xim.pkgindex.library")
    function install() return library.install({{}}) end
    """)


class Fixture(unittest.TestCase):
    def setUp(self):
        self._tmp = tempfile.TemporaryDirectory()
        self.root = Path(self._tmp.name)
        self.write("pkgs/c/compat.zlib.lua", DESCRIPTOR)
        self.write("xim/pkgs/z/zlib-dev.lua", XIM)

    def tearDown(self):
        self._tmp.cleanup()

    def write(self, relative, text):
        path = self.root / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")
        return path

    def lines(self):
        return c.stated(c.descriptors("__ALL__", self.root))


class Lines(Fixture):
    def test_each_system_that_states_the_line_is_one_line(self):
        lines = self.lines()
        self.assertEqual([(line.system, line.version) for line in lines], [("linux", "1.4"), ("macosx", "1.4")])
        self.assertEqual(c.identity(lines[0]), "compat.zlib")

    def test_the_lines_pass_to_a_runner_without_lua_as_they_are(self):
        lines = self.lines()
        self.assertEqual(c.from_json(c.as_json(lines, self.root), self.root), lines)

    def test_a_descriptor_that_is_not_named_is_not_read(self):
        self.assertEqual(c.stated(c.descriptors("", self.root)), [])
        self.assertEqual(c.stated(c.descriptors("pkgs/c/absent.lua", self.root)), [])


class Xim(Fixture):
    def test_the_version_listed_for_each_system_passes(self):
        self.assertEqual(c.check_xim(self.lines(), self.root / "xim"), [])

    def test_a_reference_that_lags_is_refused_with_the_command_that_makes_the_package(self):
        self.write("pkgs/c/compat.zlib.lua", DESCRIPTOR.replace('["1.4"]', '["1.5"]').replace("@1.4", "@1.5"))
        problems = c.check_xim(self.lines(), self.root / "xim")
        self.assertEqual(len(problems), 2)
        self.assertIn("lists no 1.5 of `zlib-dev` for linux (it lists 1.4, latest)", problems[0])
        self.assertIn("gh workflow run prebuilt.yml -R mcpplibs/mcpp-index -f package=compat.zlib@1.5 "
                      "-f publish=true", problems[0])

    def test_a_system_the_xim_entry_does_not_serve_is_refused(self):
        self.write("xim/pkgs/z/zlib-dev.lua", XIM.replace("macosx = {", "windows = {"))
        problems = c.check_xim(self.lines(), self.root / "xim")
        self.assertEqual(len(problems), 1)
        self.assertIn("for macosx", problems[0])

    def test_a_package_the_index_has_not_and_a_reference_of_another_form_are_refused(self):
        self.write("pkgs/c/compat.zlib.lua", DESCRIPTOR.replace("xim:zlib-dev@1.4", "xim:absent@1.4"))
        self.assertIn("no package `xim:absent`", c.check_xim(self.lines(), self.root / "xim")[0])
        self.write("pkgs/c/compat.zlib.lua", DESCRIPTOR.replace("xim:zlib-dev@1.4", "zlib-dev@1.4"))
        self.assertIn("is not `<namespace>:<package>@<version>`", c.check_xim(self.lines(), self.root / "xim")[0])

    def test_a_package_with_a_namespace_is_named_with_it(self):
        self.write("pkgs/c/compat.zlib.lua", DESCRIPTOR.replace("xim:zlib-dev@1.4", "acme:zlib-dev@1.4"))
        self.assertIn("no package `acme:zlib-dev`", c.check_xim(self.lines(), self.root / "xim")[0])
        self.write("xim/pkgs/z/zlib-dev.lua", XIM.replace('name = "zlib-dev",', 'namespace = "acme", name = "zlib-dev",'))
        self.assertEqual(c.check_xim(self.lines(), self.root / "xim"), [])
        self.write("pkgs/c/compat.zlib.lua", DESCRIPTOR)
        self.assertIn("no package `xim:zlib-dev`", c.check_xim(self.lines(), self.root / "xim")[0])


def envelope(prebuilt, status="ok"):
    package = {"package": {"namespace": "compat", "name": "zlib"}, "root": False}
    if prebuilt is not None:
        package["prebuilt"] = prebuilt
    root = {"package": {"namespace": "", "name": "prebuilt-check"}, "root": True}
    return {"data": {"status": status, "packages": [root, package]},
            "diagnostics": [] if status == "ok" else [{"message": "'include' does not match what was packaged"}]}


class Serve(Fixture):
    def test_what_mcpp_says_is_the_answer(self):
        line = self.lines()[0]
        self.assertIsNone(c.answer(envelope({"form": "native", "package": "xim:zlib-dev@1.4"}), line))
        self.assertIsNone(c.answer(envelope({"form": "linux image"}), line))
        self.assertEqual(c.answer(envelope({"form": "source", "reason": "the prebuilt has no x86_64-linux"}), line),
                         "the prebuilt has no x86_64-linux")
        self.assertIn("does not read `mcpp_prebuilt`", c.answer(envelope(None), line))
        self.assertIn("does not match what was packaged", c.answer(envelope(None, "refused"), line))

    def test_the_project_asks_try_prebuilt_with_the_features_the_members_ask(self):
        self.write("tests/members/zlib/mcpp.toml", '[package]\nname = "z"\n[dependencies.compat]\nzlib = "1.4"\n')
        self.write("tests/members/zlib-gz/mcpp.toml",
                   '[package]\nname = "zg"\n[dependencies.compat]\nzlib = { version = "1.4", features = ["gz"] }\n')
        self.assertEqual(c.member_features(self.root)["compat.zlib"], [set(), {"gz"}])
        project = self.root / "consumer"
        c.consumer(project, self.lines()[0], {"gz"})
        manifest = c.tomllib.loads((project / "mcpp.toml").read_text(encoding="utf-8"))
        self.assertEqual(manifest["dependencies"]["compat"]["zlib"],
                         {"version": "1.4", "try-prebuilt": True, "features": ["gz"]})
        self.assertNotIn("indices", manifest)

    def test_a_line_serves_one_of_the_sets_of_features_its_members_ask(self):
        for name, features in (("zlib", ""), ("zlib-gz", ', features = ["gz"]')):
            self.write(f"tests/members/{name}/mcpp.toml",
                       f'[package]\nname = "m"\n[dependencies.compat]\nzlib = {{ version = "1.4"{features} }}\n')
        fake = self.write("fake-mcpp", "#!/bin/sh\n[ \"$1\" = index ] && exit 0\nif grep -q '\"gz\"' mcpp.toml; then cat <<'EOF'\n"
                          + c.json.dumps(envelope({"form": "source", "reason": "the prebuilt has no feature 'gz'"}))
                          + "\nEOF\nelse cat <<'EOF'\n" + c.json.dumps(envelope({"form": "native"})) + "\nEOF\nfi\n")
        fake.chmod(0o755)
        if sys.platform != "win32":
            self.assertEqual(c.serve(self.lines(), fake, system="linux", root=self.root), [])
            (self.root / "tests/members/zlib/mcpp.toml").unlink()
            self.assertIn("has no feature 'gz'", c.serve(self.lines(), fake, system="linux", root=self.root)[0])

    def test_mcpp_reads_this_checkout_as_the_index_of_its_home(self):
        fake = self.write("fake-mcpp", '#!/bin/sh\n[ "$1" = index ] && { cp "$MCPP_HOME/config.toml" "' + str(self.root) + '/seen.toml"; exit 0; }\n'
                          + "cat <<'EOF'\n" + c.json.dumps(envelope({"form": "native"})) + "\nEOF\n")
        fake.chmod(0o755)
        if sys.platform != "win32":
            self.assertEqual(c.serve(self.lines(), fake, system="linux", root=self.root), [])
            seen = c.tomllib.loads((self.root / "seen.toml").read_text(encoding="utf-8"))
            self.assertEqual(seen["index"]["repos"], {"mcpplibs": {"url": self.root.as_posix()}})

    def test_a_version_whose_sources_are_refused_here_is_not_asked_of_the_line(self):
        refused = c.json.dumps(envelope(None, "refused"))
        served = c.json.dumps(envelope(None))
        for otherwise, count in ((refused, 0), (served, 1)):
            fake = self.write("fake-mcpp", "#!/bin/sh\nif grep -q try-prebuilt mcpp.toml 2>/dev/null; then cat <<'EOF'\n"
                              + refused + "\nEOF\nelse cat <<'EOF'\n" + otherwise + "\nEOF\nfi\n")
            fake.chmod(0o755)
            if sys.platform != "win32":
                self.assertEqual(len(c.serve(self.lines(), fake, system="linux", root=self.root)), count)

    def test_a_refusal_of_mcpp_fails_the_line(self):
        fake = self.write("fake-mcpp", "#!/bin/sh\ncat <<'EOF'\n"
                          + c.json.dumps(envelope({"form": "source", "reason": "it needs a newer mcpp"}))
                          + "\nEOF\n")
        fake.chmod(0o755)
        if sys.platform != "win32":
            problems = c.serve(self.lines(), fake, system="linux", root=self.root)
            self.assertEqual(len(problems), 1)
            self.assertIn("xim:zlib-dev@1.4: it needs a newer mcpp", problems[0])


if __name__ == "__main__":
    unittest.main()
