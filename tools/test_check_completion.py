"""Tests for tools/check_completion.py. A consistent record is accepted; every kind of mismatch or forgery
the checker can detect is rejected, including the review-P1 attack (flipping pass flags on a failed run)."""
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
    "actions": [{"type": "decide", "choice": "seek-support"}, {"raw": {"id": "x", "expectedRevision": 0, "type": "reflect"}, "actor": "intruder"}],
    "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"},
                   {"after_action": 2, "response": "code", "equals": "permission-denied"},
                   {"after_action": 2, "path": "revision", "equals": 1}],
    "checkpoints": [{"name": "start", "after_action": 0}, {"name": "end", "after_action": 2}],
}
DECIDE = {"id": "t1-1", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}
RAW = {"id": "x", "expectedRevision": 0, "type": "reflect"}
S0 = {"stage": "briefing", "revision": 0, "history": []}
S1 = {"stage": "consequence", "revision": 1, "history": [DECIDE]}


class CheckCompletionTests(unittest.TestCase):
    def setUp(self):
        self.dir = tempfile.mkdtemp()
        self.run = os.path.join(self.dir, "run.json")
        raw = json.dumps(SPEC).encode("utf-8")
        with open(self.run, "wb") as f:
            f.write(raw)
        self.good = {
            "run_id": "t1", "run_file_sha256": hashlib.sha256(raw).hexdigest(), "actions_run": 2,
            "assertions_run": 3, "assertions_passed": 3, "checkpoints_hit": ["start", "end"],
            "results": [{"assertion": SPEC["assertions"][0], "actual": "consequence", "passed": True},
                        {"assertion": SPEC["assertions"][1], "actual": "permission-denied", "passed": True},
                        {"assertion": SPEC["assertions"][2], "actual": 1, "passed": True}],
            "commands_sent": [DECIDE, RAW],
            "responses": [{"status": 200, "code": "", "reason": "", "replayed": False},
                          {"status": 403, "code": "permission-denied", "reason": "unknown-actor", "replayed": False}],
            "states": [S0, S1, S1], "final_state": S1,
        }
        self.evidence = {"events": [DECIDE], "audit": [{"seq": 1, "actor": "intruder", "commandId": "x", "reason": "unknown-actor"}], "state": S1}

    def write(self, obj, name="rec.json"):
        p = os.path.join(self.dir, name)
        with open(p, "w", encoding="utf-8") as f:
            json.dump(obj, f)
        return p

    def problems(self, mutate=None, ev_mutate=None, exit_code=0):
        rec, ev = copy.deepcopy(self.good), copy.deepcopy(self.evidence)
        if mutate:
            mutate(rec)
        if ev_mutate:
            ev_mutate(ev)
        return cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), exit_code)

    def test_consistent_record_accepted(self):
        self.assertEqual(self.problems(), [])

    def test_review_p1_attack_flipped_pass_flags_rejected(self):
        def forge(r):  # a failed run with its flags flipped to "passed"
            r["states"][1] = dict(S1, stage="briefing")
            r["results"][0].update(actual="briefing", passed=True)
        self.assertTrue(self.problems(forge))

    def test_stripped_details_rejected(self):
        for key in ("results", "commands_sent", "responses", "states", "final_state"):
            self.assertTrue(self.problems(lambda r, k=key: r.pop(k)), key)
        self.assertTrue(self.problems(lambda r: r.update(results=[{"passed": True}] * 3)))

    def test_counts_and_checkpoints(self):
        self.assertTrue(self.problems(lambda r: r.update(actions_run=1)))
        self.assertTrue(self.problems(lambda r: r.update(assertions_passed=2)))
        self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["end", "start"])))
        self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["start"])))
        self.assertTrue(self.problems(lambda r: r["states"].pop()))

    def test_record_for_a_different_or_edited_file(self):
        self.assertTrue(self.problems(lambda r: r.update(run_file_sha256="0" * 64)))
        self.assertTrue(self.problems(lambda r: r.update(run_id="other")))

    def test_raw_command_must_be_sent_exactly(self):
        self.assertTrue(self.problems(lambda r: r["commands_sent"].__setitem__(1, dict(RAW, expectedRevision=1))))

    def test_client_exit_and_error(self):
        self.assertTrue(self.problems(exit_code=1))
        self.assertTrue(self.problems(lambda r: r.update(error="boom")))

    def test_record_must_match_service_evidence(self):
        self.assertTrue(self.problems(ev_mutate=lambda e: e.update(state=S0)))
        self.assertTrue(self.problems(ev_mutate=lambda e: e.update(events=[])))
        self.assertTrue(self.problems(ev_mutate=lambda e: e.update(audit=[])))
        self.assertTrue(self.problems(ev_mutate=lambda e: e["audit"][0].update(commandId="other")))
        self.assertTrue(self.problems(lambda r: r["states"].__setitem__(1, dict(S1, history=[]))))

    def test_unreadable_inputs(self):
        p = os.path.join(self.dir, "bad.json")
        with open(p, "w") as f:
            f.write("{not json")
        self.assertTrue(cc.check(self.run, p))
        self.assertTrue(cc.check(self.run, self.write(self.good), p))


if __name__ == "__main__":
    unittest.main()
