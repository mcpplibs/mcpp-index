#!/usr/bin/env python3
"""tools/ci/pr_comment.py: what the comment says of a pull request, from the API's answers alone."""
import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import pr_comment as c  # noqa: E402

REPO = "o/index"
HOOK = "package = {}\n\nfunction install()\n    return true\nend\n"
PATH = "pkgs/c/thing.lua"


def pull(head_repo="someone/index", user="User", body=""):
    return {"number": 7, "body": body, "user": {"type": user}, "base": {"sha": "b" * 40},
            "head": {"sha": "a" * 40, "label": "someone:topic", "repo": {"full_name": head_repo}}}


class Api:
    """Answers by the start of the path; records what is written."""

    def __init__(self, answers):
        self.answers, self.written = answers, []

    def __call__(self, method, path, body=None, raw=False):
        if method != "GET":
            self.written.append((method, path, body))
            return {}
        for prefix, answer in self.answers.items():
            if path.startswith(prefix):
                return answer
        return None


def api(job="success", checks=(), comments=(), head=HOOK, base=None):
    return Api({
        f"/repos/{REPO}/actions/runs/1/jobs": {"jobs": [{"name": "binaries", "conclusion": job, "html_url": "J"}]},
        f"/repos/{REPO}/pulls/7/files": [{"filename": PATH, "status": "added"},
                                         {"filename": "docs/a.md", "status": "modified"}],
        f"/repos/someone/index/contents/{PATH}": head,
        f"/repos/{REPO}/contents/{PATH}": base,
        "/repos/someone/index/commits/": {"check_runs": list(checks)},
        "/repos/someone/index/pulls?": [{"html_url": "F"}],
        f"/repos/{REPO}/issues/7/comments": list(comments),
        f"/repos/{REPO}/pulls?": [pull()],
    })


class Comment(unittest.TestCase):
    def test_a_hook_without_a_reason_and_no_run_on_the_fork(self):
        text = c.compose(api(job="failure"), REPO, "1", pull())
        self.assertIn("❌ Binary check failed", text)
        self.assertIn(f"❌ Hook: `install()` is added or changed in `{PATH}`", text)
        self.assertIn("no `required` run on the fork", text)
        self.assertNotIn(" @", text)

    def test_a_reason_and_a_green_fork(self):
        body = "## Hook reason\n\nLinks the payload of xim.\n\n## Not verified\n"
        green = {"status": "completed", "conclusion": "success", "html_url": "R"}
        text = c.compose(api(checks=[green]), REPO, "1", pull(body=body))
        self.assertIn("✅ Binary check passed", text)
        self.assertIn("✅ Hook", text)
        self.assertIn("passed on the fork for `aaaaaaaaaa` ([run](R), [fork PR](F))", text)

    def test_the_template_left_empty_is_no_reason(self):
        for body in ("## Hook reason\n<!-- why -->\n\n## Source\nx\n", "## Hook reason\nN/A\n", "## hook 理由\n无\n", ""):
            for heading in c.HOOK_SECTIONS:
                self.assertFalse(c.section_is_filled(body, heading), body)

    def test_a_reason_under_the_earlier_heading_counts(self):
        self.assertIn("✅ Hook", c.hook_line([PATH], "## hook 理由\n\nLinks the payload of xim.\n"))

    def test_the_comment_is_in_english(self):
        for job in ("success", "failure", "skipped"):
            self.assertTrue(c.compose(api(job=job), REPO, "1", pull()).replace("✅", "").replace("❌", "")
                            .replace("➖", "").isascii(), job)

    def test_an_unchanged_hook_is_not_asked_about(self):
        text = c.compose(api(base=HOOK), REPO, "1", pull())
        self.assertIn("no `install()` is added or changed", text)

    def test_maintainers_branches_and_bots_need_no_fork_run(self):
        self.assertIn("a branch of this repository", c.fork_line(api(), REPO, pull(head_repo=REPO)))
        self.assertIn("bot's pull request", c.fork_line(api(), REPO, pull(user="Bot")))

    def test_one_comment_is_updated(self):
        old = {"id": 5, "user": {"type": "Bot"}, "body": c.MARKER + "\nold"}
        calls = api(comments=[old])
        c.publish(calls, REPO, 7, c.MARKER + "\nnew")
        self.assertEqual([(m, p) for m, p, _ in calls.written], [("PATCH", f"/repos/{REPO}/issues/comments/5")])
        calls = api()
        c.publish(calls, REPO, 7, c.MARKER + "\nnew")
        self.assertEqual([m for m, _, _ in calls.written], ["POST"])

    def test_a_head_that_moved_on_gets_no_comment(self):
        self.assertIsNone(c.find_pull(api(), REPO, "someone/index", "topic", "c" * 40))


if __name__ == "__main__":
    unittest.main()
