"""Exercise CI audit boundaries with real Git baselines and Lua descriptors."""
import json
import subprocess
import tempfile
import tomllib
import unittest
from pathlib import Path
from unittest.mock import patch

import ci


def descriptor(name):
    return '''package = {
 spec = "1", namespace = "compat", name = "%s",
 extensions = { autoupdate = {
   tag = "v${version}", url = "https://github.com/acme/%s/archive/refs/tags/${tag}.tar.gz",
 } },
 xpm = { linux = { ["1.0.0"] = {
   url = "https://github.com/acme/%s/archive/refs/tags/v1.0.0.tar.gz",
   sha256 = "%s",
 } } },
}
''' % (name, name, name, "a" * 64)


class BaselineTests(unittest.TestCase):
    def test_linux_candidate_respects_static_library_abi(self):
        with tempfile.TemporaryDirectory() as directory, patch.object(ci, "ROOT", Path(directory)):
            record = {"path": "pkgs/compat/example.lua"}
            path = ci.ROOT / record["path"]
            path.parent.mkdir(parents=True)
            text = descriptor("example")
            path.write_text(text)
            self.assertEqual(ci.candidate_toolchains(record, "linux"), ("default", "llvm"))
            path.write_text(text.replace("xpm = ", 'mcpp = { linux = { requires = { "mcpp:c++-abi=libstdc++" } } }, xpm = '))
            for platform in ("linux", "macosx", "windows"):
                self.assertEqual(ci.candidate_toolchains(record, platform), ("default",))

    def test_several_added_releases_are_proven_at_the_newest(self):
        self.assertEqual(ci.newest({"0.2.0", "0.3.0"}), "0.3.0")
        self.assertEqual(ci.newest({"0.9.0", "0.10.0"}), "0.10.0")
        self.assertEqual(ci.newest({"2026.11.7.2", "2026.11.10.1"}), "2026.11.10.1")

    def test_one_consumer_uses_all_and_only_its_planned_candidates(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            source = root / "tests/members/kernel"
            source.mkdir(parents=True)
            (source / "mcpp.toml").write_text(
                '[package]\nname="kernel"\nversion="0.1.0"\n'
                '[dependencies.mcpplibs]\nabi="0.23.0"\n'
                '[target.linux.dependencies.mcpplibs]\nbackend="0.24.2"\n'
                '[build-dependencies.compat]\nhelper="1.0.0"\n')
            other = root / "tests/members/other"
            other.mkdir()
            (other / "mcpp.toml").write_text(
                '[package]\nname="other"\nversion="0.1.0"\n'
                '[dependencies.compat]\nunrelated="1.0.0"\n')
            plan = root / "plan.json"
            candidates = [{"id": "mcpplibs:abi", "candidate": "0.24.0"},
                          {"id": "mcpplibs:backend", "candidate": "0.25.0"},
                          {"id": "compat:unrelated", "candidate": "2.0.0"}]
            with patch.object(ci, "ROOT", root):
                for identity in ("mcpplibs:abi", "mcpplibs:backend"):
                    plan.write_text(json.dumps({"packages": candidates}))
                    dest = root / identity.split(":")[1]
                    ci.prepare(plan, identity, dest)
                    manifest = tomllib.loads((dest / "mcpp.toml").read_text())
                    self.assertEqual(manifest["dependencies"]["mcpplibs"]["abi"], "0.24.0")
                    self.assertEqual(manifest["target"]["linux"]["dependencies"]["mcpplibs"]["backend"], "0.25.0")
                    self.assertEqual(manifest["build-dependencies"]["compat"]["helper"], "1.0.0")
                    self.assertNotIn("unrelated", manifest.get("dependencies", {}).get("compat", {}))
                # No implicit companion upgrade when it is absent from the plan.
                plan.write_text(json.dumps({"packages": candidates[:1]}))
                dest = root / "single"
                ci.prepare(plan, "mcpplibs:abi", dest)
                manifest = tomllib.loads((dest / "mcpp.toml").read_text())
                self.assertEqual(manifest["dependencies"]["mcpplibs"]["abi"], "0.24.0")
                self.assertEqual(manifest["target"]["linux"]["dependencies"]["mcpplibs"]["backend"], "0.24.2")

    def test_candidate_is_tested_against_its_own_version(self):
        # A member's test expects one release as a literal; the candidate defines the macros first.
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for name, source, manifest in (
                    ("sdl3", "tests/init.cpp", '[dependencies.compat]\nsdl3 = "3.4.18"\n'),
                    ("quickjs-ng", "tests/engine.cpp", '[dependencies.compat]\nquickjs-ng = "0.17.0"\n')):
                member = root / "tests/members" / name
                (member / "tests").mkdir(parents=True)
                (member / "mcpp.toml").write_text('[package]\nname="t"\nversion="0.1.0"\n' + manifest)
                (member / source).write_text("// the test\n")
            plan = root / "plan.json"
            with patch.object(ci, "ROOT", root):
                for identity, version, expected in (
                        ("compat:sdl3", "3.4.20", ["#define SDL3_EXPECT_MAJOR 3", "#define SDL3_EXPECT_MINOR 4",
                                                    "#define SDL3_EXPECT_PATCH 20"]),
                        ("compat:quickjs-ng", "0.18.0", ['#define QUICKJS_NG_EXPECT_VERSION "0.18.0"'])):
                    plan.write_text(json.dumps({"packages": [{"id": identity, "candidate": version}]}))
                    dest = root / identity.split(":")[1]
                    ci.prepare(plan, identity, dest)
                    source = "tests/init.cpp" if "sdl3" in identity else "tests/engine.cpp"
                    text = (dest / source).read_text()
                    self.assertEqual(text.splitlines()[:len(expected)], expected)
                    self.assertTrue(text.endswith("// the test\n"))
                # A version the macros cannot express is refused rather than guessed.
                plan.write_text(json.dumps({"packages": [{"id": "compat:sdl3", "candidate": "3.4"}]}))
                with self.assertRaisesRegex(RuntimeError, "three-part numeric"):
                    ci.prepare(plan, "compat:sdl3", root / "bad")

    def test_candidate_carries_the_root_override_it_needs(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            (root / "mcpp.toml").write_text(
                '[workspace]\nmembers = ["tests/members/mcr"]\n'
                '[workspace.dependencies]\ncompat.openssl = { version = "3.5.9", override = true }\n')
            member = root / "tests/members/mcr"
            (member / "tests").mkdir(parents=True)
            (member / "tests/api.cpp").write_text("// api\n")
            (member / "mcpp.toml").write_text(
                '[package]\nname="mcr-tests"\nversion="0.1.0"\n'
                '[dependencies.yizhinailong]\nmcr = "0.1.5"\n')
            plan = root / "plan.json"
            plan.write_text(json.dumps({"packages": [{"id": "yizhinailong:mcr", "candidate": "0.3.0"}]}))
            with patch.object(ci, "ROOT", root):
                dest = root / "mcr"
                ci.prepare(plan, "yizhinailong:mcr", dest)
                manifest = tomllib.loads((dest / "mcpp.toml").read_text())
                self.assertEqual(manifest["dependencies"]["yizhinailong"]["mcr"], "0.3.0")
                self.assertEqual(manifest["dependencies"]["compat"]["openssl"],
                                 {"version": "3.5.9", "override": True})
                # The root states no such override: refuse, rather than build a graph that cannot resolve.
                (root / "mcpp.toml").write_text('[workspace]\nmembers = []\n')
                with self.assertRaisesRegex(RuntimeError, "no override of compat.openssl"):
                    ci.prepare(plan, "yizhinailong:mcr", root / "mcr2")

    def test_commit_snapshot_is_manual_but_historical_bytes_are_still_guarded(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            path = root / "pkgs/mwrap/mcpplibs.mwrap.example.lua"
            path.parent.mkdir(parents=True)
            original = '''package = {
spec="1", namespace="mcpplibs.mwrap", name="example",
xpm={linux={["1.0.0"]={
revision=1, floor=1,
url="https://github.com/acme/example/archive/1111111111111111111111111111111111111111.tar.gz",
sha256="aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa",
}}},
}'''
            path.write_text(original)
            for args in (("init",), ("add", "."),
                         ("-c", "user.name=Test", "-c", "user.email=test@example.com", "commit", "-m", "baseline")):
                subprocess.run(["git", *args], cwd=root, check=True, capture_output=True)
            with patch.object(ci, "ROOT", root):
                report = root / "coverage.json"
                ci.audit("HEAD", report)
                self.assertEqual(len(json.loads(report.read_text())["manual"]), 1)
                path.write_text(original.replace("a" * 64, "b" * 64))
                with self.assertRaisesRegex(RuntimeError, "without a revision bump"):
                    ci.audit("HEAD", report)
                path.write_text(original)
                release = path.with_name("mcpplibs.mwrap.release.lua")
                release.write_text(original.replace('name="example"', 'name="release"').replace(
                    'archive/1111111111111111111111111111111111111111', 'archive/refs/tags/v1.0.0'))
                with self.assertRaisesRegex(RuntimeError, "missing autoupdate"):
                    ci.audit("HEAD", report)

    def test_what_mwrap_versions_needs_no_update_bot_but_the_rest_does(self):
        descriptor = ('package = { spec = "1", namespace = "%s", name = "%s",\n'
                      ' xpm = { linux = { ["1.0.0"] = { url = "https://github.com/acme/shared/archive/refs/tags/v1.0.0.tar.gz",'
                      ' sha256 = "%s" } } } }\n')
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for relative, namespace, name in (("pkgs/mwrap-compat/shared.lua", "compat", "shared"),
                                              ("pkgs/mwrap/mwrap.lua", "mcpplibs", "mwrap")):
                path = root / relative
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(descriptor % (namespace, name, "a" * 64))
            for args in (("init",), ("add", "."),
                         ("-c", "user.name=Test", "-c", "user.email=test@example.com", "commit", "-m", "baseline")):
                subprocess.run(["git", *args], cwd=root, check=True, capture_output=True)
            with patch.object(ci, "ROOT", root):
                report = root / "coverage.json"
                ci.audit("HEAD", report)
                self.assertEqual({m["id"] for m in json.loads(report.read_text())["manual"]}, {"compat:shared", "mcpplibs:mwrap"})
                other = root / "pkgs/compat/other.lua"
                other.parent.mkdir(parents=True)
                other.write_text(descriptor % ("compat", "other", "b" * 64))
                with self.assertRaisesRegex(RuntimeError, "missing autoupdate: compat:other"):
                    ci.audit("HEAD", report)

    def test_a_package_none_of_whose_versions_installs_has_no_upstream_to_ask(self):
        descriptor = ('package = { spec = "1", namespace = "acme", name = "gone",\n'
                      ' xpm = { linux = { %s }, windows = { ref = "linux" } } }\n')
        entry = ('["%s"] = { url = "https://github.com/acme/gone/archive/refs/tags/v%s.tar.gz", sha256 = "' + "a" * 64 + '" }')
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            path = root / "pkgs/a/acme.gone.lua"
            table = root / "tests/data/versions-not-installing.tsv"
            for parent in (path.parent, table.parent):
                parent.mkdir(parents=True)
            path.write_text(descriptor % (entry % ("1.0.0", "1.0.0")))
            table.write_text("# listed versions that do not install\nlinux\tacme.gone@1.0.0\tits repository answers 404\n")
            for args in (("init",), ("add", "."),
                         ("-c", "user.name=Test", "-c", "user.email=test@example.com", "commit", "-m", "baseline")):
                subprocess.run(["git", *args], cwd=root, check=True, capture_output=True)
            with patch.object(ci, "ROOT", root):
                report = root / "coverage.json"
                ci.audit("HEAD", report)
                self.assertEqual(json.loads(report.read_text())["manual"],
                                 [{"id": "acme:gone", "path": "pkgs/a/acme.gone.lua", "reason": "its repository answers 404"}])
                # One that installs is one to follow.
                path.write_text(descriptor % ", ".join(entry % (v, v) for v in ("1.0.0", "2.0.0")))
                with self.assertRaisesRegex(RuntimeError, "missing autoupdate: acme:gone"):
                    ci.audit("HEAD", report)

    def test_a_version_written_in_place_that_names_the_same_table_is_not_a_change(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            path = root / "pkgs/c/compat.shared.lua"
            path.parent.mkdir(parents=True)
            entry = ('{ url = "https://github.com/acme/shared/archive/refs/tags/v1.0.0.tar.gz", '
                     'sha256 = "%s", revision = 1 }' % ("a" * 64))
            path.write_text('local versions = { ["1.0.0"] = ' + entry + ' }\n'
                            'package = { spec = "1", namespace = "compat", name = "shared",\n'
                            ' extensions = { autoupdate = { tag = "v${version}" } },\n'
                            ' xpm = { linux = { ["1.0.0"] = versions["1.0.0"] } } }\n')
            for args in (("init",), ("add", "."),
                         ("-c", "user.name=Test", "-c", "user.email=test@example.com", "commit", "-m", "baseline")):
                subprocess.run(["git", *args], cwd=root, check=True, capture_output=True)
            inline = ('package = { spec = "1", namespace = "compat", name = "shared",\n'
                      ' extensions = { autoupdate = { tag = "v${version}" } },\n'
                      ' xpm = { linux = { ["1.0.0"] = ' + entry + ' } } }\n')
            with patch.object(ci, "ROOT", root):
                report = root / "coverage.json"
                path.write_text(inline)
                ci.audit("HEAD", report)
                path.write_text(inline.replace("a" * 64, "b" * 64))
                with self.assertRaisesRegex(RuntimeError, "without a revision bump"):
                    ci.audit("HEAD", report)

    def test_where_prebuilt_libraries_of_a_version_are_is_no_change_of_it(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            path = root / "pkgs/c/compat.shared.lua"
            path.parent.mkdir(parents=True)
            text = ('package = { spec = "1", namespace = "compat", name = "shared",\n'
                    ' extensions = { autoupdate = { tag = "v${version}" } },\n'
                    ' xpm = { linux = { ["1.0.0"] = {\n'
                    '                url = "https://github.com/acme/shared/archive/refs/tags/v1.0.0.tar.gz",\n'
                    '                sha256 = "%s",%s\n'
                    '            } } } }\n')
            line = '\n                mcpp_prebuilt = "xim:shared@1.0.0",'
            path.write_text(text % ("a" * 64, ""))
            commit = (("add", "."), ("-c", "user.name=Test", "-c", "user.email=test@example.com", "commit", "-m", "baseline"))
            for args in (("init",), *commit):
                subprocess.run(["git", *args], cwd=root, check=True, capture_output=True)
            with patch.object(ci, "ROOT", root):
                report = root / "coverage.json"
                path.write_text(text % ("a" * 64, line))
                ci.audit("HEAD", report)
                path.write_text(text % ("b" * 64, line))
                with self.assertRaisesRegex(RuntimeError, "without a revision bump"):
                    ci.audit("HEAD", report)
                # Changed and taken away again.
                path.write_text(text % ("a" * 64, line))
                for args in commit:
                    subprocess.run(["git", *args], cwd=root, check=True, capture_output=True)
                for now in (line.replace("1.0.0", "1.0.0.1"), ""):
                    path.write_text(text % ("a" * 64, now))
                    ci.audit("HEAD", report)

    def test_versions_written_once_and_referred_to_are_not_a_change(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            path = root / "pkgs/c/compat.shared.lua"
            path.parent.mkdir(parents=True)
            entry = ('{ url = "https://github.com/acme/shared/archive/refs/tags/v1.0.0.tar.gz", '
                     'sha256 = "%s", revision = 1 }' % ("a" * 64))
            head = ('package = { spec = "1", namespace = "compat", name = "shared",\n'
                    ' extensions = { autoupdate = { tag = "v${version}" } },\n')
            path.write_text(head + ' xpm = { linux = { ["1.0.0"] = ' + entry + ' },\n'
                            ' macosx = { ["1.0.0"] = ' + entry + ' },\n'
                            ' windows = { ["1.0.0"] = ' + entry + ' } } }\n')
            for args in (("init",), ("add", "."),
                         ("-c", "user.name=Test", "-c", "user.email=test@example.com", "commit", "-m", "baseline")):
                subprocess.run(["git", *args], cwd=root, check=True, capture_output=True)
            once = (head + ' xpm = { linux = { ["1.0.0"] = ' + entry + ' },\n'
                    ' macosx = { ref = "linux" }, windows = { inherits = "linux" } } }\n')
            with patch.object(ci, "ROOT", root):
                report = root / "coverage.json"
                path.write_text(once)
                ci.audit("HEAD", report)
                path.write_text(once.replace("a" * 64, "b" * 64))
                with self.assertRaisesRegex(RuntimeError, "without a revision bump"):
                    ci.audit("HEAD", report)

    def test_mwrap_candidate_uses_its_actual_member_and_qualified_dependency(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            source = root / "tests/members/mwrap/example"
            (source / "tests").mkdir(parents=True)
            (source / "mcpp.toml").write_text(
                '[package]\nname="consumer"\nversion="0.1.0"\n'
                '[dependencies]\n"mcpplibs.mwrap.example"="1.0.0"\n')
            (source / "tests/probe.cpp").write_text('int main() { return 0; }\n')
            plan = root / "plan.json"
            plan.write_text(json.dumps({"packages": [
                {"id": "mcpplibs.mwrap:example", "candidate": "1.0.1"}]}))
            with patch.object(ci, "ROOT", root):
                self.assertEqual(ci.direct_member("mcpplibs.mwrap:example"), "example")
                dest = root / "candidate"
                ci.prepare(plan, "mcpplibs.mwrap:example", dest)
                result = tomllib.loads((dest / "mcpp.toml").read_text())
                self.assertEqual(result["dependencies"]["mcpplibs.mwrap.example"], "1.0.1")
                self.assertEqual((dest / "tests/probe.cpp").read_text(), 'int main() { return 0; }\n')

    def test_an_unquoted_identity_key_is_replaced(self):
        # The key mcpp recommends (2026.11.8.1): the identity, dotted and unquoted, which TOML
        # reads as nested tables.
        text = '[dev-dependencies]\nmcpplibs.mtest.capi = "0.2.0"\nmcpplibs.mtest = "0.2.0"\n'
        replaced = ci.replace_candidate(text, "mcpplibs.mtest:capi", "0.3.0")
        self.assertIn('mcpplibs.mtest.capi = "0.3.0"', replaced)
        self.assertIn('mcpplibs.mtest = "0.2.0"', replaced)
        replaced = ci.replace_candidate(text, "mcpplibs:mtest", "0.3.0")
        self.assertIn('mcpplibs.mtest = "0.3.0"', replaced)
        self.assertIn('mcpplibs.mtest.capi = "0.2.0"', replaced)

    def test_a_package_below_a_namespace_does_not_name_the_namespace_package(self):
        # `mcpplibs.mtest.capi = ...` reads as the table mcpplibs.mtest = {capi = ...}, which names
        # mcpplibs.mtest:capi and not mcpplibs:mtest.
        deps = tomllib.loads('[dependencies]\nmcpplibs.mtest.capi = "0.2.0"\n')["dependencies"]
        self.assertTrue(ci.names_dependency(deps, "mcpplibs.mtest", "capi"))
        self.assertFalse(ci.names_dependency(deps, "mcpplibs", "mtest"))

    def test_candidate_discovers_dev_dependencies(self):
        # mtest-gtest states the adapter under [dev-dependencies] beside compat.gtest.
        manifest = (
            '[package]\nname="mtest-gtest-tests"\nversion="0.1.0"\n'
            '[dev-dependencies]\ncompat.gtest = "1.18.0"\nmcpplibs.mtest.gtest = "0.5.2"\n'
            '[test]\nmain = { from = "mcpplibs.mtest.gtest/main" }\n')
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            member = root / "tests/members/mtest-gtest"
            member.mkdir(parents=True)
            (member / "mcpp.toml").write_text(manifest, encoding="utf-8")
            with patch.object(ci, "ROOT", root):
                self.assertEqual(ci.direct_member("mcpplibs.mtest:gtest"), "mtest-gtest")
                self.assertEqual(ci.direct_member("compat:gtest"), "mtest-gtest")
                self.assertEqual(ci.member_platforms("mtest-gtest", "mcpplibs.mtest:gtest"),
                                 {"linux", "macosx", "windows"})
        # The candidate replaces its own pin and leaves the sibling dev-dependency alone.
        replaced = ci.replace_candidate(manifest, "mcpplibs.mtest:gtest", "0.6.1")
        self.assertIn('mcpplibs.mtest.gtest = "0.6.1"', replaced)
        self.assertIn('compat.gtest = "1.18.0"', replaced)

    def test_dev_dependency_is_proven_by_the_build_log(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            consumer = root / "consumer"
            consumer.mkdir()
            (consumer / "mcpp.toml").write_text(
                '[package]\nname="t"\nversion="0.1.0"\n[dev-dependencies]\ncompat.gtest="1.18.0"\nmcpplibs.mtest.gtest="0.6.1"\n',
                encoding="utf-8")
            plan = root / "plan.json"
            plan.write_text(json.dumps({"packages": [{"id": "mcpplibs.mtest:gtest", "candidate": "0.6.1"}]}))
            log = consumer / "candidate.log"
            # No lockfile at all, as `mcpp test` leaves a project of dev-dependencies only.
            log.write_text("   Compiling compat.gtest v1.18.0\n   Compiling mcpplibs.mtest.gtest v0.6.1\n", encoding="utf-8")
            ci.verify(plan, "mcpplibs.mtest:gtest", consumer)
            log.write_text("   Compiling mcpplibs.mtest.gtest v0.5.2\n", encoding="utf-8")
            with self.assertRaisesRegex(RuntimeError, "does not prove"):
                ci.verify(plan, "mcpplibs.mtest:gtest", consumer)
            log.write_text("   Compiling compat.gtest v1.18.0\n", encoding="utf-8")
            with self.assertRaisesRegex(RuntimeError, "does not prove"):
                ci.verify(plan, "mcpplibs.mtest:gtest", consumer)
            # A regular dependency still needs its lock row.
            (consumer / "mcpp.toml").write_text(
                '[package]\nname="t"\nversion="0.1.0"\n[dependencies]\nmcpplibs.mtest.gtest="0.6.1"\n', encoding="utf-8")
            with self.assertRaises(OSError):
                ci.verify(plan, "mcpplibs.mtest:gtest", consumer)

    def test_candidate_discovers_target_and_build_dependencies(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            source = root / "tests/members/mwrap/tools"
            source.mkdir(parents=True)
            (source / "mcpp.toml").write_text(
                '[package]\nname="tools"\nversion="0.1.0"\n'
                '[target.\'cfg(unix)\'.dependencies.grpc]\ngrpc="1.83.0"\n'
                '[build-dependencies]\n"mcpplibs.grpcgen"={version="1.83.0",host-module=true}\n')
            with patch.object(ci, "ROOT", root):
                self.assertEqual(ci.direct_member("grpc:grpc"), "tools")
                self.assertEqual(ci.direct_member("mcpplibs:grpcgen"), "tools")
                self.assertIsNone(ci.direct_member("grpc:grpc-plugin"))
                plan = root / "plan.json"
                plan.write_text(json.dumps({"packages": [
                    {"id": "mcpplibs:grpcgen", "candidate": "1.83.0.1"}]}))
                dest = root / "candidate"
                ci.prepare(plan, "mcpplibs:grpcgen", dest)
                result = tomllib.loads((dest / "mcpp.toml").read_text())
                self.assertEqual(result["build-dependencies"]["mcpplibs.grpcgen"]["version"], "1.83.0.1")

    def test_dedicated_mwrap_consumer_precedes_shorter_legacy_example(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for category, name in (("members", "old"), ("members/mwrap", "headless")):
                source = root / "tests" / category / name
                source.mkdir(parents=True)
                (source / "mcpp.toml").write_text(
                    '[package]\nname="consumer"\nversion="0.1.0"\n'
                    '[dependencies]\n"ocornut.imgui"="1.92.8.1"\n')
            with patch.object(ci, "ROOT", root):
                self.assertEqual(ci.direct_member("ocornut:imgui"), "headless")

    def test_coupled_consumer_uses_one_complete_builtin_index(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            source = root / "tests/members/mwrap/tools"
            source.mkdir(parents=True)
            (source / "mcpp.toml").write_text(
                '[package]\nname="tools"\nversion="0.1.0"\n'
                '[indices]\ngrpc={path="../../.."}\n'
                '[dependencies]\n"grpc.grpc-plugin"="1.83.0.1"\n'
                '[build-dependencies]\n"mcpplibs.grpcgen"={version="1.83.0.1",host-module=true}\n')
            (root / "index.toml").write_text('[index]\nname="mcpplibs"\n')
            package = root / "pkgs/mwrap/example.lua"
            package.parent.mkdir(parents=True)
            package.write_bytes(b'-- unchanged descriptor bytes\n')
            home = root / "home"
            stale = home / "indices/mcpplibs/pkgs/old.lua"
            stale.parent.mkdir(parents=True)
            stale.write_text('-- stale')
            plan = root / "plan.json"
            plan.write_text(json.dumps({"packages": [
                {"id": "mcpplibs:grpcgen", "candidate": "1.83.0.1"}]}))
            with patch.object(ci, "ROOT", root):
                dest = root / "consumer"
                ci.prepare(plan, "mcpplibs:grpcgen", dest, home)
                manifest = tomllib.loads((dest / "mcpp.toml").read_text())
                self.assertNotIn("indices", manifest)
                self.assertIn("grpc.grpc-plugin", manifest["dependencies"])
                self.assertIn("mcpplibs.grpcgen", manifest["build-dependencies"])
                self.assertEqual((home / "indices/mcpplibs/pkgs/mwrap/example.lua").read_bytes(), package.read_bytes())
                self.assertFalse(stale.exists())

    def test_added_descriptor_and_removed_historical_descriptor(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            pkgs = root / "pkgs/f"
            pkgs.mkdir(parents=True)
            old = pkgs / "compat.old.lua"
            old.write_text(descriptor("old"))
            for args in (("init",), ("add", "."),
                         ("-c", "user.name=Test", "-c", "user.email=test@example.com", "commit", "-m", "baseline")):
                subprocess.run(["git", *args], cwd=root, check=True, capture_output=True)
            (pkgs / "compat.new.lua").write_text(descriptor("new"))
            plan = root / "plan.json"
            plan.write_text(json.dumps({"packages": []}))
            with patch.object(ci, "ROOT", root):
                ci.audit("HEAD", root / "coverage.json")
                self.assertEqual(json.loads((root / "coverage.json").read_text())["covered"], 2)
                ci.matrix(plan, root / "matrix.json", "HEAD")
                self.assertEqual(json.loads((root / "matrix.json").read_text()), {"include": []})
                # A normal bump is already present when discovery runs. Shared
                # definitions must still produce jobs for that exact version.
                resource = '{ url = "https://github.com/acme/old/archive/refs/tags/v1.1.0.tar.gz", sha256 = "' + "b" * 64 + '" }'
                old.write_text('local versions = { ["1.1.0"] = ' + resource + ' }\n' +
                               old.read_text().replace('xpm = { linux = {',
                                   'xpm = { linux = { ["1.1.0"] = versions["1.1.0"],'))
                consumer = root / "tests/members/old"
                consumer.mkdir(parents=True)
                (consumer / "mcpp.toml").write_text('[dependencies.compat]\nold = "1.1.0"\n')
                ci.audit("HEAD", root / "coverage.json")
                ci.matrix(plan, root / "matrix.json", "HEAD")
                jobs = json.loads((root / "matrix.json").read_text())["include"]
                self.assertEqual(len(jobs), 2)
                self.assertTrue(all(job["candidate"] == "1.1.0" for job in jobs))
                generated = json.loads((root / "build-plan.json").read_text())["packages"][0]
                self.assertEqual(generated["status"], "existing-candidate")
                self.assertEqual(generated["assets"][0]["resources"]["GLOBAL"]["sha256"], "b" * 64)
                old.unlink()
                with self.assertRaisesRegex(RuntimeError, "existing descriptors removed"):
                    ci.audit("HEAD", root / "coverage.json")

    def test_a_moved_descriptor_is_audited_against_the_file_it_came_from(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            pkgs = root / "pkgs/f"
            pkgs.mkdir(parents=True)
            (pkgs / "compat.old.lua").write_text(descriptor("old"))
            git = lambda *args: subprocess.run(
                ["git", "-c", "user.name=Test", "-c", "user.email=test@example.com", *args],
                cwd=root, check=True, capture_output=True)
            for args in (("init",), ("add", "."), ("commit", "-m", "baseline")):
                git(*args)
            with patch.object(ci, "ROOT", root):
                # Moved with every row kept: fine.
                (root / "pkgs/mcpp").mkdir()
                git("mv", "pkgs/f/compat.old.lua", "pkgs/mcpp/compat.old.lua")
                git("commit", "-m", "move")
                ci.audit("HEAD~1", root / "coverage.json")
                # Moved and a published version dropped: still refused.
                moved = root / "pkgs/mcpp/compat.old.lua"
                moved.write_text(moved.read_text().replace('["1.0.0"]', '["9.9.9"]'))
                git("commit", "-am", "drop a version")
                with self.assertRaisesRegex(RuntimeError, "existing version removed"):
                    ci.audit("HEAD~2", root / "coverage.json")

    def test_mysql_namespace_move_preserves_published_versions(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            old = root / "pkgs/compat/libmysqlclient.lua"
            new = root / "pkgs/w/wellwei.libmysqlclient.lua"
            old.parent.mkdir(parents=True)
            new.parent.mkdir()
            old.write_text(descriptor("libmysqlclient"))
            for args in (("init",), ("add", "."), ("commit", "-m", "baseline")):
                subprocess.run(["git", "-c", "user.name=Test", "-c", "user.email=test@example.com",
                                *args], cwd=root, check=True, capture_output=True)
            text = old.read_text().replace('namespace = "compat"', 'namespace = "wellwei"')
            old.unlink()
            with patch.object(ci, "ROOT", root):
                new.write_text(text)
                ci.audit("HEAD", root / "coverage.json")
                new.write_text(text.replace('["1.0.0"]', '["2.0.0"]'))
                with self.assertRaisesRegex(RuntimeError, "existing version removed"):
                    ci.audit("HEAD", root / "coverage.json")
                new.unlink()
                with self.assertRaisesRegex(RuntimeError, "existing descriptors removed"):
                    ci.audit("HEAD", root / "coverage.json")

    def test_revision_allows_packaging_fix_but_not_resource_drift(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            pkgs = root / "pkgs/f"
            pkgs.mkdir(parents=True)
            descriptor_path = pkgs / "compat.old.lua"
            descriptor_path.write_text(descriptor("old"))
            for args in (("init",), ("add", "."),
                         ("-c", "user.name=Test", "-c", "user.email=test@example.com", "commit", "-m", "baseline")):
                subprocess.run(["git", *args], cwd=root, check=True, capture_output=True)
            baseline = descriptor_path.read_text()
            with patch.object(ci, "ROOT", root):
                # A revision bump is the documented way to replace an installed
                # payload without inventing a new upstream version.
                descriptor_path.write_text(baseline.replace(
                    'sha256 = "' + "a" * 64 + '",',
                    'sha256 = "' + "a" * 64 + '",\n   revision = 1,'))
                ci.audit("HEAD", root / "coverage.json")

                # A resource change without that bump is still rejected.
                descriptor_path.write_text(baseline.replace("a" * 64, "b" * 64))
                with self.assertRaisesRegex(RuntimeError, "without a revision bump"):
                    ci.audit("HEAD", root / "coverage.json")

                # Revisions are monotonic; replacing revision 1 with 0 would
                # make an installed client treat the old payload as current.
                descriptor_path.write_text(baseline.replace(
                    'sha256 = "' + "a" * 64 + '",',
                    'sha256 = "' + "a" * 64 + '",\n   revision = 1,'))
                subprocess.run(["git", "add", "."], cwd=root, check=True, capture_output=True)
                subprocess.run(["git", "-c", "user.name=Test", "-c", "user.email=test@example.com",
                                "commit", "-m", "revision 1"], cwd=root, check=True, capture_output=True)
                descriptor_path.write_text(baseline.replace(
                    'sha256 = "' + "a" * 64 + '",',
                    'sha256 = "' + "a" * 64 + '",\n   revision = 0,'))
                with self.assertRaisesRegex(RuntimeError, "revision decreased"):
                    ci.audit("HEAD", root / "coverage.json")


class MemberPlatformTests(unittest.TestCase):
    """A candidate is asked of the runners its consumer builds it on, and of no other."""

    def member(self, root, text):
        member = root / "tests/members/probe"
        member.mkdir(parents=True)
        (member / "mcpp.toml").write_text(text, encoding="utf-8")

    def test_mwrap_host_tools_keep_all_native_candidate_jobs(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            member = root / "tests/members/mwrap/grpc-tools"
            member.mkdir(parents=True)
            (member / "mcpp.toml").write_text(
                '[package]\nname="grpc-tools"\nversion="1.83.0.1"\n'
                '[dependencies]\n"grpc.grpc-plugin"={version="1.83.0.1",tools=["grpc_cpp_plugin"]}\n'
                '[build-dependencies]\n"mcpplibs.grpcgen"={version="1.83.0.1",host-module=true}\n')
            plan = root / "plan.json"
            plan.write_text(json.dumps({"packages": [
                {"id": identity, "candidate": "1.83.0.1", "status": "existing-candidate",
                 "assets": [{"platform": platform} for platform in ("linux", "macosx", "windows")]}
                for identity in ("grpc:grpc-plugin", "mcpplibs:grpcgen")]}))
            output = root / "matrix.json"
            with patch.object(ci, "ROOT", root):
                for identity in ("grpc:grpc-plugin", "mcpplibs:grpcgen"):
                    self.assertEqual(ci.member_platforms("grpc-tools", identity),
                                     {"linux", "macosx", "windows"})
                ci.matrix(plan, output, None)
                jobs = json.loads(output.read_text())["include"]
                self.assertEqual(len(jobs), 8)
                self.assertEqual({job["member"] for job in jobs}, {"grpc-tools"})
                for identity in ("grpc:grpc-plugin", "mcpplibs:grpcgen"):
                    self.assertEqual(sorted(job["platform"] for job in jobs if job["id"] == identity),
                                     ["linux", "linux", "macosx", "windows"])

    def test_one_archive_is_built_by_the_job_of_the_package_a_member_names(self):
        archive = "https://github.com/acme/image/archive/refs/tags/0.1.1.tar.gz"
        other = "https://github.com/acme/other/archive/refs/tags/1.0.0.tar.gz"
        def record(identity, url):
            return {"id": identity, "candidate": "0.1.1", "status": "existing-candidate",
                    "assets": [{"platform": "macosx", "resources": {"GLOBAL": {"url": url, "sha256": "a" * 64}}}]}
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            member = root / "tests/members/image-tools"
            member.mkdir(parents=True)
            (member / "mcpp.toml").write_text(
                '[package]\nname="image-tools"\nversion="0.1.0"\n'
                '[build-dependencies.acme]\ntools={version="0.1.1",tools=["okld"]}\n')
            plan = root / "plan.json"
            plan.write_text(json.dumps({"packages": [
                record("acme:ld", archive), record("acme:run", archive), record("acme:tools", archive)]}))
            output = root / "matrix.json"
            with patch.object(ci, "ROOT", root):
                ci.matrix(plan, output, None)
                jobs = json.loads(output.read_text())["include"]
                self.assertEqual([(job["id"], job["member"]) for job in jobs], [("acme:tools", "image-tools")])
                # A package of another archive that no member names has no job to share.
                plan.write_text(json.dumps({"packages": [record("acme:ld", other), record("acme:tools", archive)]}))
                with self.assertRaisesRegex(RuntimeError, "no candidate consumer: acme:ld"):
                    ci.matrix(plan, output, None)

    def test_conditions_select_runners(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            self.member(root, """[package]
name = "probe"
version = "0.1.0"

[dependencies.acme]
spec = "1.0.0"

[target.'cfg(os = "linux")'.dependencies.acme]
on-linux = "1.0.0"

[target.'cfg(os = "macos")'.dependencies.acme]
on-macos = "1.0.0"

[target.'cfg(windows)'.dependencies.acme]
on-windows = "1.0.0"

[target.'cfg(all(os = "linux", env = "musl"))'.dependencies.acme]
on-musl = "1.0.0"
""")
            with patch.object(ci, "ROOT", root):
                self.assertEqual(ci.member_platforms("probe", "acme:spec"), {"linux", "macosx", "windows"})
                self.assertEqual(ci.member_platforms("probe", "acme:on-linux"), {"linux"})
                self.assertEqual(ci.member_platforms("probe", "acme:on-macos"), {"macosx"})
                self.assertEqual(ci.member_platforms("probe", "acme:on-windows"), {"windows"})
                self.assertEqual(ci.member_platforms("probe", "acme:on-musl"), set())
                self.assertEqual(ci.member_platforms("probe", "other:spec"), set())

    def test_a_selected_platform_is_a_consumer(self):
        # mcpp SPEC-013: a member that selects a platform builds it on the
        # systems its condition names; `[host]` selects it everywhere.
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            self.member(root, """[package]
name = "probe"
version = "0.1.0"

[target.'cfg(any(linux, macos))']
platform = "plat@1.0.0"

[host]
platform = { name = "acme.hostplat", version = "1.0.0" }
""")
            with patch.object(ci, "ROOT", root):
                self.assertEqual(ci.direct_member("acme:plat"), "probe")
                self.assertEqual(ci.member_platforms("probe", "acme:plat"), {"linux", "macosx"})
                self.assertEqual(ci.member_platforms("probe", "acme:hostplat"), {"linux", "macosx", "windows"})
                self.assertIsNone(ci.direct_member("acme:other"))
