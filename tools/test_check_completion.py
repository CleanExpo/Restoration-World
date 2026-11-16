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

    def problems(self, mutate=None, ev_mutate=None, exit_code=0, before=0):
        rec, ev = copy.deepcopy(self.good), copy.deepcopy(self.evidence)
        if mutate:
            mutate(rec)
        if ev_mutate:
            ev_mutate(ev)
        return cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), exit_code, attempts_before=before)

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

    def with_run_file(self, **changes):
        """Write the run file with some SPEC keys changed; return (spec, its sha256)."""
        spec = dict(SPEC, **changes)
        raw = json.dumps(spec).encode("utf-8")
        with open(self.run, "wb") as f:
            f.write(raw)
        return spec, hashlib.sha256(raw).hexdigest()

    def test_checkpoint_positions_must_be_reachable_and_hits_follow_position_order(self):
        # Sweep finding: the checker never read after_action. A position the run can never reach is refused; so is a bool or fraction.
        for after in (99, -5, 3, 0.5, "x", True):
            _, sha = self.with_run_file(checkpoints=[{"name": "start", "after_action": 0}, {"name": "end", "after_action": after}])
            rec = dict(copy.deepcopy(self.good), run_file_sha256=sha)
            found = cc.check(self.run, self.write(rec), self.write(self.evidence, "ev.json"), 0, attempts_before=0)
            self.assertTrue(any("checkpoint" in p and "after_action" in p for p in found), (after, found))
        # The client records hits by position, then file order, so a run file listing them out of order has that expected order.
        for after, hits, accepted in ((2.0, ["start", "end"], True), (2, ["end", "start"], False)):
            _, sha = self.with_run_file(checkpoints=[{"name": "end", "after_action": after}, {"name": "start", "after_action": 0}])
            rec = dict(copy.deepcopy(self.good), run_file_sha256=sha, checkpoints_hit=hits)
            found = cc.check(self.run, self.write(rec), self.write(self.evidence, "ev.json"), 0, attempts_before=0)
            self.assertEqual(found == [], accepted, (after, hits, found))

    def test_a_run_whose_own_command_ids_start_with_goto_is_accepted_but_a_forged_leading_event_is_not(self):
        # Sweep finding: every event with a goto- id was taken as setup, so a run's own goto-... ids were counted twice.
        _, sha = self.with_run_file(run_id="goto-t1")

        def rename(obj):
            return json.loads(json.dumps(obj).replace('"t1-1"', '"goto-t1-1"'))
        rec, ev = rename(self.good), rename(self.evidence)
        rec.update(run_id="goto-t1", run_file_sha256=sha)
        self.assertEqual(cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), 0, attempts_before=0), [])
        ev["events"].insert(0, {"id": "forged"})
        found = cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), 0, attempts_before=0)
        self.assertTrue(any("accepted-command log differs" in p for p in found), found)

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

    def rejected_for(self, text, mutate=None, ev_mutate=None, before=0):
        found = self.problems(mutate, ev_mutate, before=before)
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

    # ---- every attempt after the launch baseline is accounted for (review P4 finding 2) ----

    @staticmethod
    def renumber(attempts):
        for i, a in enumerate(attempts):
            a["seq"] = i + 1

    def hidden_reflect(self):
        return {"seq": 0, "kind": "command", "actor": "local-test-identity", "input": {"id": "hidden", "expectedRevision": 0, "type": "reflect"},
                "control": None, "outcome": "rejected", "code": "stage-conflict", "reason": None, "status": 409, "state": S0}

    def goto(self, outcome="accepted"):
        return {"seq": 0, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": outcome,
                "code": None, "reason": None, "status": 200, "state": S0}

    def test_the_review_p4_sequence_goto_hidden_reflect_goto_actions_is_rejected(self):
        def forge(e):
            a = e["attempts"]
            e["attempts"] = [a[0], self.hidden_reflect(), self.goto(), a[1], a[2]]
            self.renumber(e["attempts"])
        found = self.problems(ev_mutate=forge)
        self.assertTrue(any("privileged control after setup" in p for p in found), found)
        self.assertTrue(any("4 command attempts after setup" in p for p in found), found)

    def test_a_stray_attempt_between_launch_and_setup_is_rejected(self):
        def forge(e):
            e["attempts"] = [self.hidden_reflect()] + e["attempts"]
            self.renumber(e["attempts"])
        self.rejected_for("first attempt after the client launched", ev_mutate=forge)

    def test_a_logged_transport_reject_of_a_control_after_setup_is_rejected(self):
        def forge(e):
            reject = dict(self.goto("rejected"), input=None, status=400, code="invalid-command")
            e["attempts"].insert(1, reject)
            self.renumber(e["attempts"])
        self.rejected_for("privileged control after setup", ev_mutate=forge)

    def test_attempts_from_earlier_runs_before_the_baseline_are_not_this_runs(self):
        def prepend(e):
            e["attempts"] = [self.goto(), self.hidden_reflect(), self.goto()] + e["attempts"]
            self.renumber(e["attempts"])
        self.assertEqual(self.problems(ev_mutate=prepend, before=3), [])
        self.rejected_for("privileged control after setup", ev_mutate=prepend, before=2)

    def test_a_baseline_is_required_and_must_fit_the_log(self):
        rec, ev = self.write(self.good), self.write(self.evidence, "ev.json")
        self.assertTrue(any("no attempt baseline" in p for p in cc.check(self.run, rec, ev)))
        self.rejected_for("attempt baseline", before=9)
        self.rejected_for("attempt baseline", before=-1)
        self.rejected_for("no setup control", before=3)

    # ---- responses and assertions rest only on fields the service evidences (review P5 finding 3) ----

    def test_a_recorded_response_must_be_exactly_the_fields_the_service_binds(self):
        self.rejected_for("not exactly the fields", lambda r: r["responses"][0].update(state={"stage": "invented-stage"}))
        self.rejected_for("not exactly the fields", lambda r: r["responses"][0].pop("reason"))
        self.rejected_for("not exactly the fields", lambda r: r["responses"].__setitem__(0, "x"))

    def forged_spec(self, inject):
        spec = copy.deepcopy(SPEC)
        spec["assertions"].append({"after_action": 1, "response": "state", "equals": {"stage": "invented-stage"}})
        raw = json.dumps(spec).encode("utf-8")
        with open(self.run, "wb") as f:
            f.write(raw)

        def forge(r):
            r["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
            r["assertions_run"] = r["assertions_passed"] = 4
            if inject:
                r["responses"][0]["state"] = {"stage": "invented-stage"}
            r["results"].append({"assertion": spec["assertions"][3], "actual": {"stage": "invented-stage"} if inject else None, "passed": inject})
        return forge

    def test_the_review_p5_forgery_an_assertion_on_an_invented_response_field_is_rejected(self):
        self.rejected_for("not exactly the fields", self.forged_spec(inject=True))
        self.rejected_for("does not bind", self.forged_spec(inject=True))
        self.rejected_for("does not bind", self.forged_spec(inject=False))

    # ---- equality is type-aware all the way down (review P6 finding 2) ----

    def test_a_nested_boolean_is_not_a_number(self):
        self.assertFalse(cc._same({"a": 1}, {"a": True}))
        self.assertFalse(cc._same([1], [True]))
        self.assertFalse(cc._same({"a": [{"b": 0}]}, {"a": [{"b": False}]}))
        self.assertTrue(cc._same({"a": 1.0}, {"a": 1}))
        self.assertTrue(cc._same({"a": True}, {"a": True}))

    def nested_state(self, value):
        return dict(S1, progression={"reflections": value})

    def with_nested(self, final):
        def rec(r):
            r["states"][1] = r["states"][2] = self.nested_state(1)
            r["final_state"] = self.nested_state(final)

        def ev(e):
            e["state"] = e["attempts"][1]["state"] = e["attempts"][2]["state"] = self.nested_state(1)
        return rec, ev

    def test_a_final_state_that_differs_only_by_a_nested_boolean_is_rejected(self):
        rec, ev = self.with_nested(1)
        self.assertEqual(self.problems(rec, ev), [])  # the same state with the number is accepted, so the rejection below is the boolean alone
        rec, ev = self.with_nested(True)
        found = self.problems(rec, ev)
        self.assertTrue(any("final_state differs" in p for p in found), found)
        self.assertTrue(any("service state differs from the record's final state" in p for p in found), found)

    def test_an_assertion_or_recorded_actual_that_swaps_a_number_for_a_boolean_is_rejected(self):
        rec, ev = self.with_nested(1)
        spec = copy.deepcopy(SPEC)
        spec["assertions"].append({"after_action": 2, "path": "progression", "equals": {"reflections": True}})
        raw = json.dumps(spec).encode("utf-8")
        with open(self.run, "wb") as f:
            f.write(raw)

        def forged(r, actual):
            rec(r)
            r["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
            r["assertions_run"] = r["assertions_passed"] = 4
            r["results"].append({"assertion": spec["assertions"][3], "actual": actual, "passed": True})
        self.rejected_for("fails on recomputation", lambda r: forged(r, {"reflections": True}), ev)
        spec["assertions"][3]["equals"] = {"reflections": 1}
        raw = json.dumps(spec).encode("utf-8")
        with open(self.run, "wb") as f:
            f.write(raw)
        self.assertEqual(self.problems(lambda r: forged(r, {"reflections": 1}), ev), [])
        self.rejected_for("record's actual", lambda r: forged(r, {"reflections": True}), ev)

    # ---- a number JSON cannot carry loses its value in the evidence (review P7 finding 2) ----

    def test_a_non_finite_number_in_the_record_the_evidence_or_the_run_file_is_rejected(self):
        self.assertEqual(self.problems(), [])  # the same inputs without it are accepted, so each rejection below is the number alone
        self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=float("inf")))
        self.rejected_for("service evidence holds a number JSON cannot carry exactly", ev_mutate=lambda e: e["attempts"][1]["input"].update(extra=float("nan")))
        spec = copy.deepcopy(SPEC)
        spec["actions"][1]["raw"]["extra"] = float("-inf")
        with open(self.run, "wb") as f:
            f.write(json.dumps(spec).encode("utf-8"))
        found = cc.check(self.run, self.write(self.good), self.write(self.evidence, "ev.json"), attempts_before=0)
        self.assertTrue(any("run file holds a number JSON cannot carry exactly" in p for p in found), found)
        with open(self.run, "wb") as f:  # restore the real run file: the run-file problem would otherwise come first
            f.write(json.dumps(SPEC).encode("utf-8"))
        # An integer beyond 2^53 is refused too: 1000000000000000100 and 1000000000000000128 are the same number in the service.
        self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=1000000000000000100))
        self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=-(2 ** 53)))
        # A float with no fractional part is the same number as the integer (the checker already treats 1.0 as 1): same rule.
        self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=1.0000000000000001e+18))
        self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=-(2.0 ** 53)))
        self.assertEqual(self.problems(lambda r: [r["states"][1].update(extra=2 ** 53 - 1), r["states"][2].update(extra=2 ** 53 - 1),
                                                  r.update(final_state=r["states"][2])], lambda e: [e["attempts"][1]["state"].update(extra=2 ** 53 - 1),
                                                  e["attempts"][2]["state"].update(extra=2 ** 53 - 1), e["state"].update(extra=2 ** 53 - 1)]), [])

    def test_a_number_whose_written_digits_differ_from_its_value_is_rejected(self):
        # 100.000000000000001 reads as 100.0 and 1e-400 as 0.0, so a file declaring them cannot say what was sent (review P10 finding 2).
        def run_file_problems(literal):
            spec = copy.deepcopy(SPEC)
            spec["actions"][1]["raw"]["extra"] = "@@"
            with open(self.run, "wb") as f:
                f.write(json.dumps(spec).replace('"@@"', literal).encode("utf-8"))
            return cc.check(self.run, self.write(self.good), self.write(self.evidence, "ev.json"), attempts_before=0)

        def record_problems(literal):
            rec = copy.deepcopy(self.good)
            rec["states"][1]["extra"] = "@@"
            path = os.path.join(self.dir, "rec_digits.json")
            with open(self.run, "wb") as f:  # the real run file: a bad run file would otherwise be reported before the record
                f.write(json.dumps(SPEC).encode("utf-8"))
            with open(path, "w", encoding="utf-8") as f:
                f.write(json.dumps(rec).replace('"@@"', literal))
            return cc.check(self.run, path, self.write(self.evidence, "ev.json"), attempts_before=0)
        for literal in ("100.000000000000001", "100.0000000000000000000000001", "1e-400", "-1e-400", "2.5e-324", "0.10000000000000001"):
            self.assertTrue(any("run file holds a number JSON cannot carry exactly" in p for p in run_file_problems(literal)), literal)
            self.assertTrue(any("record holds a number JSON cannot carry exactly" in p for p in record_problems(literal)), literal)
        # Numbers spelled exactly as their value are not refused, however JSON spells them.
        for literal in ("0", "-0.0", "1.0", "0.1", "100.01", "1e-300", "5e-324", "1E2", "1.5e+2", "0.30000000000000004"):
            self.assertFalse(any("holds a number JSON cannot carry exactly" in p for p in run_file_problems(literal)), literal)
            self.assertFalse(any("holds a number JSON cannot carry exactly" in p for p in record_problems(literal)), literal)

    def raw_problems(self, run_text=None, rec_text=None, ev_text=None):
        """Run the checker on files written from raw text, so JSON the Python parser dislikes can be tested."""
        with open(self.run, "wb") as f:
            f.write((run_text if run_text is not None else json.dumps(SPEC)).encode("utf-8"))
        paths = []
        for text, obj, name in ((rec_text, self.good, "rec_raw.json"), (ev_text, self.evidence, "ev_raw.json")):
            paths.append(os.path.join(self.dir, name))
            with open(paths[-1], "w", encoding="utf-8") as f:
                f.write(text if text is not None else json.dumps(obj))
        return cc.check(self.run, paths[0], paths[1], 0, attempts_before=0)

    def test_a_file_that_cannot_be_read_one_way_is_refused_with_a_reason_never_a_crash(self):
        # Sweep findings: Godot reads JSON that Python refuses, so the checker raised and run_harness.py aborted; repeated keys were accepted.
        self.assertEqual(self.raw_problems(), [])  # the same inputs, plain, are accepted
        spec = copy.deepcopy(SPEC)
        spec["actions"][1]["raw"]["extra"] = "@@"
        deep = json.dumps({"x": [[[[0]]]]}).replace("[[[[0]]]]", "[" * 40 + "0" + "]" * 40)
        cases = [
            ("run file repeats an object key", dict(run_text=json.dumps(SPEC).replace('"run_id": "t1"', '"run_id": "t1", "run_id": "t1"'))),
            ("run file unreadable", dict(run_text=json.dumps(SPEC)[:-1] + ",}")),
            ("run file unreadable", dict(run_text="[" * 100000)),
            ("run file is not an object", dict(run_text="[]")),
            ("run file holds a number JSON cannot carry exactly", dict(run_text=json.dumps(spec).replace('"@@"', "0e99999999999999999999"))),
            ("run file unreadable", dict(run_text=json.dumps(spec).replace('"@@"', "1" * 5000))),
            ("run file nests deeper than 32", dict(run_text=json.dumps(spec).replace('"@@"', "[" * 40 + "0" + "]" * 40))),
            ("record repeats an object key", dict(rec_text=json.dumps(self.good).replace('"run_id": "t1"', '"run_id": "t1", "run_id": "other"'))),
            ("record nests deeper than 32", dict(rec_text=json.dumps(dict(self.good, deep=json.loads(deep))))),
            ("service evidence is not an object", dict(ev_text="[]")),
            ("service evidence unreadable", dict(ev_text="[" * 100000 + "]" * 100000)),
        ]
        for text, kwargs in cases:
            found = self.raw_problems(**kwargs)
            self.assertTrue(any(text in p for p in found), (text, found))

    def test_a_run_file_of_a_shape_the_checker_cannot_evaluate_is_refused_not_raised(self):
        for changes in (dict(checkpoints=5), dict(checkpoints=[7]), dict(checkpoints=[{"after_action": 0}]), dict(actions=[1, 2]),
                        dict(assertions=["x"]), dict(actions="abc")):
            found = self.raw_problems(run_text=json.dumps(dict(SPEC, **changes)))
            self.assertTrue(found, changes)

    def test_unreadable_inputs(self):
        p = os.path.join(self.dir, "bad.json")
        with open(p, "w") as f:
            f.write("{not json")
        self.assertTrue(cc.check(self.run, p))
        self.assertTrue(cc.check(self.run, self.write(self.good), p))



class PressCommandTests(unittest.TestCase):
    """L3: the command a Business tab press must send is derived from its key and the prior state, never taken from the
    record."""
    PRIOR = {"revision": 5, "business": {"vacancy": {"id": "vacancy-5", "status": "open"}}}

    def test_post(self):
        self.assertEqual(cc.press_command({"press": "post:administrator"}, {"revision": 4}),
                         {"id": "ui-post-4", "expectedRevision": 4, "type": "post-vacancy", "role": "administrator"})

    def test_hire_uses_the_prior_vacancy(self):
        self.assertEqual(cc.press_command({"press": "hire:mia-tran"}, self.PRIOR),
                         {"id": "ui-hire-5", "expectedRevision": 5, "type": "hire-candidate", "vacancyId": "vacancy-5",
                          "candidateId": "mia-tran"})

    def test_a_hire_carrying_made_up_details_does_not_match(self):
        sent = dict(cc.press_command({"press": "hire:mia-tran"}, self.PRIOR), name="Made Up")
        self.assertFalse(cc._eq(sent, cc.press_command({"press": "hire:mia-tran"}, self.PRIOR)))

    def test_a_revision_written_as_a_float(self):
        self.assertEqual(cc.press_command({"press": "post:administrator"}, {"revision": 6.0})["id"], "ui-post-6")

    def test_unknown_key(self):
        self.assertIsNone(cc.press_command({"press": "fire:riley-okafor"}, self.PRIOR))


if __name__ == "__main__":
    unittest.main()
