"""Tests for tools/check_completion.py: a good record is accepted; every kind of mismatch is rejected."""
import copy
import hashlib
import json
import os
import sys
import tempfile
import unittest

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import check_completion as cc  # noqa: E402

SPEC = {
    "run_id": "t1",
    "actions": [{"type": "decide", "choice": "seek-support"}, {"type": "reflect"}],
    "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"},
                   {"after_action": 2, "path": "stage", "equals": "reflected"}],
    "checkpoints": [{"name": "start", "after_action": 0}, {"name": "end", "after_action": 2}],
}


class CheckCompletionTests(unittest.TestCase):
    def setUp(self):
        self.dir = tempfile.mkdtemp()
        self.run = os.path.join(self.dir, "run.json")
        raw = json.dumps(SPEC).encode("utf-8")
        with open(self.run, "wb") as f:
            f.write(raw)
        self.good = {
            "run_id": "t1", "run_file_sha256": hashlib.sha256(raw).hexdigest(), "actions_run": 2,
            "assertions_run": 2, "assertions_passed": 2, "checkpoints_hit": ["start", "end"],
            "results": [{"passed": True}, {"passed": True}],
        }

    def write(self, rec):
        p = os.path.join(self.dir, "rec.json")
        with open(p, "w", encoding="utf-8") as f:
            json.dump(rec, f)
        return p

    def rejected(self, mutate):
        rec = copy.deepcopy(self.good)
        mutate(rec)
        return bool(cc.check(self.run, self.write(rec)))

    def test_good_record_accepted(self):
        self.assertEqual(cc.check(self.run, self.write(self.good)), [])

    def test_mismatched_action_count(self):
        self.assertTrue(self.rejected(lambda r: r.update(actions_run=1)))
        self.assertTrue(self.rejected(lambda r: r.update(actions_run=3)))

    def test_mismatched_assertion_count(self):
        self.assertTrue(self.rejected(lambda r: r.update(assertions_run=1, assertions_passed=1, results=[{"passed": True}])))

    def test_failed_assertion(self):
        self.assertTrue(self.rejected(lambda r: r.update(assertions_passed=1)))
        self.assertTrue(self.rejected(lambda r: r["results"][1].update(passed=False)))

    def test_missing_extra_or_reordered_checkpoint(self):
        self.assertTrue(self.rejected(lambda r: r.update(checkpoints_hit=["start"])))
        self.assertTrue(self.rejected(lambda r: r.update(checkpoints_hit=["start", "end", "bonus"])))
        self.assertTrue(self.rejected(lambda r: r.update(checkpoints_hit=["end", "start"])))

    def test_record_for_a_different_or_edited_file(self):
        self.assertTrue(self.rejected(lambda r: r.update(run_file_sha256="0" * 64)))
        with open(self.run, "ab") as f:
            f.write(b" ")
        self.assertTrue(cc.check(self.run, self.write(self.good)))

    def test_missing_field_error_and_garbage(self):
        self.assertTrue(self.rejected(lambda r: r.pop("checkpoints_hit")))
        self.assertTrue(self.rejected(lambda r: r.update(error="boom")))
        self.assertTrue(self.rejected(lambda r: r.update(run_id="other")))
        p = os.path.join(self.dir, "bad.json")
        with open(p, "w") as f:
            f.write("{not json")
        self.assertTrue(cc.check(self.run, p))


if __name__ == "__main__":
    unittest.main()
