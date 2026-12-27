#!/usr/bin/env python3
"""validate.yml's `required` job lists every job a pull request runs: a job left out could fail and merge."""
import re
import unittest
from pathlib import Path

WORKFLOW = Path(__file__).resolve().parents[3] / ".github" / "workflows" / "validate.yml"
# Jobs no pull request runs.
NOT_OF_A_PULL_REQUEST = {"sweep-alert"}


class Required(unittest.TestCase):
    def test_every_job_is_listed(self):
        jobs_part = WORKFLOW.read_text(encoding="utf-8").split("\njobs:\n", 1)[1]
        jobs = set(re.findall(r"^  ([A-Za-z0-9_-]+):$", jobs_part, re.M))
        needs = re.search(r"^  required:\n(?:    .*\n)*?    needs:\n((?:      - .*\n)+)", jobs_part, re.M)
        self.assertIsNotNone(needs, "no `required` job with a needs list")
        listed = set(re.findall(r"- ([A-Za-z0-9_-]+)", needs.group(1)))
        self.assertEqual(listed, jobs - NOT_OF_A_PULL_REQUEST - {"required"})


if __name__ == "__main__":
    unittest.main()
