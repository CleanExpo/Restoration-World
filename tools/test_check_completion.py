"""Tests for tools/check_completion.py. A consistent record is accepted; every kind of inconsistency
the checker can detect is rejected, including the review-P1 case (pass flags flipped on a failed run)."""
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
        self.evidence = {"events": [DECIDE], "audit": [{"seq": 1, "actor": "intruder", "commandId": "x", "reason": "unknown-actor"}], "state": S1,
                         "attempts": [
                             {"seq": 1, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": "accepted",
                              "code": None, "reason": None, "status": 200, "state": S0},
                             {"seq": 2, "kind": "command", "actor": "local-test-identity", "input": DECIDE, "control": None, "outcome": "accepted",
                              "code": None, "reason": None, "status": 200, "state": S1},
                             {"seq": 3, "kind": "command", "actor": "intruder", "input": RAW, "control": None, "outcome": "rejected",
                              "code": "permission-denied", "reason": "unknown-actor", "status": 403, "state": S1}]}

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

    def test_review_p1_case_flipped_pass_flags_rejected(self):
        def flip(r):  # a failed run whose flags say passed to "passed"
            r["states"][1] = dict(S1, stage="briefing")
            r["results"][0].update(actual="briefing", passed=True)
        self.assertTrue(self.problems(flip))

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

    # ---- binding to the service's attempt log (review P3 findings 8-10) ----

    def rejected_for(self, text, mutate=None, ev_mutate=None):
        found = self.problems(mutate, ev_mutate)
        self.assertTrue(any(text in p for p in found), f"expected a problem containing {text!r}, got {found}")

    def test_numbers_written_as_floats_are_the_same_numbers(self):
        def floats(r):
            r["states"][1] = dict(S1, revision=1.0)
            r["states"][2] = dict(S1, revision=1.0)
            r["final_state"] = dict(S1, revision=1.0)
            r["commands_sent"][0] = dict(DECIDE, expectedRevision=0.0)
        self.assertEqual(self.problems(floats, lambda e: e.update(state=dict(S1, revision=1.0))), [])

    def test_no_service_evidence_is_not_accepted_unless_explicitly_record_only(self):
        self.assertTrue(any("no service evidence" in p for p in cc.check(self.run, self.write(self.good))))
        self.assertEqual(cc.check(self.run, self.write(self.good), allow_no_evidence=True), [])

    def test_attempt_log_missing_or_not_contiguous(self):
        self.rejected_for("no attempt log", ev_mutate=lambda e: e.pop("attempts"))
        self.rejected_for("contiguous", ev_mutate=lambda e: e["attempts"][2].update(seq=9))

    def test_rejected_attempt_missing_from_the_service_log(self):
        # The client says it sent two commands; the service logged only one after setup.
        self.rejected_for("1 command attempts after setup", ev_mutate=lambda e: e["attempts"].pop())

    def test_extra_attempt_the_record_does_not_mention(self):
        extra = {"seq": 4, "kind": "command", "actor": "local-test-identity", "input": {"id": "z"}, "control": None, "outcome": "rejected",
                 "code": "invalid-command", "reason": None, "status": 400, "state": S1}
        self.rejected_for("3 command attempts after setup", ev_mutate=lambda e: e["attempts"].append(extra))

    def test_typed_action_must_be_the_typed_command_the_run_file_asks_for(self):
        def forge(choice=None, cid=None, rev=None, kind=None):
            command = dict(DECIDE)
            if choice: command["choice"] = choice
            if cid: command["id"] = cid
            if rev is not None: command["expectedRevision"] = rev
            if kind: command["type"] = kind
            def rec(r): r["commands_sent"][0] = command
            def ev(e): e["attempts"][1]["input"] = command  # service saw the same forged command: only the run file can catch it
            return rec, ev
        for kwargs in ({"choice": "rush-response"}, {"cid": "t1-9"}, {"rev": 4}, {"kind": "reflect"}):
            rec, ev = forge(**kwargs)
            self.rejected_for("not what the run file's action requires", rec, ev)

    def test_service_must_have_received_what_the_record_says_was_sent(self):
        self.rejected_for("received a different command", ev_mutate=lambda e: e["attempts"][1].update(input=dict(DECIDE, choice="rush-response")))

    def test_actor_must_match_the_run_file(self):
        self.rejected_for("saw actor", ev_mutate=lambda e: e["attempts"][1].update(actor="intruder"))
        self.rejected_for("saw actor", ev_mutate=lambda e: e["attempts"][2].update(actor=None))

    def test_response_must_match_the_service(self):
        self.rejected_for("recorded response", lambda r: r["responses"][1].update(status=409))
        self.rejected_for("recorded response", lambda r: r["responses"][1].update(reason="missing-role"))
        self.rejected_for("recorded response", lambda r: r["responses"][0].update(replayed=True))

    def test_every_intermediate_state_must_match_the_service(self):
        # Not in the history, so only the attempt binding can catch it.
        self.rejected_for("state after the action", lambda r: r["states"].__setitem__(1, dict(S1, warehouse={"availableCapacity": 99})))
        self.rejected_for("initial state", lambda r: r["states"].__setitem__(0, dict(S0, warehouse={"availableCapacity": 99})))
        self.rejected_for("state after its last attempt", ev_mutate=lambda e: e.update(state=dict(S1, revision=7)))

    def test_setup_must_be_the_run_files_setup(self):
        self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(input="complete"))
        self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(outcome="rejected"))
        self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(control="reset"))

    def test_unreadable_inputs(self):
        p = os.path.join(self.dir, "bad.json")
        with open(p, "w") as f:
            f.write("{not json")
        self.assertTrue(cc.check(self.run, p))
        self.assertTrue(cc.check(self.run, self.write(self.good), p))


if __name__ == "__main__":
    unittest.main()
