"""Forgery controls for the completion checker: the three attacks review P3 (findings 8-10) used to get a false
record accepted, replayed against the REAL records and service evidence a harness run just produced.

  - the untouched smoke and negative runs are accepted (so a rejection below is caused by the forgery alone)
  - F8: the run file's declared choice is changed and the record's file hash updated; the record still shows the original choice
  - F9: an intermediate state is fabricated (capacity -500, completedScenarios 999)
  - F10: a rejected attempt (the negative run's invalid-stage) is removed from the service's evidence
  - F14 (review P5 finding 3): an assertion on a response field the service never evidenced, with the record's response, results,
    counts and file hash rebound to it
  - F15-F17 (review P6 finding 2): a nested true where the service evidenced the number 1: in the final state only; in an
    assertion's expected value; in a fabricated recorded actual
  - F18 (review P7 finding 2): an overflowing number (JSON cannot carry it) in the run file, the record and the evidence, so
    every comparison agrees; the service itself now refuses such a body (HTTP test in the service worktree)
  - F19 (review P8): the same with an integer beyond 2^53, which the service cannot tell from a neighbouring integer
  - F20 (review P10 finding 2): the run file writes a number whose digits differ from the value the client reads and sends
  - F21-F22 (in-house sweep): a checkpoint at an action count the run can never reach; a repeated object key in the run file
  - F11-F13 (review P4 finding 2): attempts the record never mentions are hidden in the service's log (a rejected
    command and a second goto after setup; a rejected privileged control after setup; an attempt before setup)

Each forgery must be REJECTED, and for the reason that forgery should trigger.
Usage: python tools/forgery_controls.py <dir with p4-smoke / p4-negative records and service evidence>
exit 0 = every control behaved, 1 = a forgery was accepted (or an original was rejected)
"""
import copy
import hashlib
import json
import os
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))
import check_completion as cc  # noqa: E402

RUNS = os.path.join(ROOT, "client", "harness", "runs")


def load(path):
    with open(path, encoding="utf-8") as f:
        return json.load(f)


def main(argv):
    if len(argv) != 2:
        print(__doc__)
        return 2
    out = os.path.abspath(argv[1])
    smoke_run = os.path.join(RUNS, "p4-smoke.json")
    neg_run = os.path.join(RUNS, "p4-negative.json")
    smoke_rec = load(os.path.join(out, "p4-smoke.record.json"))
    smoke_ev = load(os.path.join(out, "p4-smoke.service-evidence.json"))
    neg_rec = load(os.path.join(out, "p4-negative.record.json"))
    neg_ev = load(os.path.join(out, "p4-negative.service-evidence.json"))
    # The service is shared across runs: each run's checker call needs the attempt count the harness noted before its launch.
    base = {name: run["attempts_before"] for name, run in load(os.path.join(out, "run-harness.json"))["runs"].items()}
    tmp = tempfile.mkdtemp(prefix="rw-forge-")
    ok = True

    def write(name, obj, raw=None):
        p = os.path.join(tmp, name)
        with open(p, "wb" if raw is not None else "w", **({} if raw is not None else {"encoding": "utf-8"})) as f:
            f.write(raw) if raw is not None else json.dump(obj, f)
        return p

    def expect(label, problems, reason):
        nonlocal ok
        hit = reason is not None and any(reason in p for p in problems)
        good = (not problems) if reason is None else hit
        ok &= good
        print(("PASS " if good else "FAIL ") + label + ("" if good else f"  got {problems}"))

    def chk(run, rec, ev, name):
        return cc.check(run, rec, ev, attempts_before=base[name])

    # Originals are accepted.
    expect("original smoke record accepted", chk(smoke_run, write("a.json", smoke_rec), write("ae.json", smoke_ev), "p4-smoke"), None)
    expect("original negative record accepted", chk(neg_run, write("b.json", neg_rec), write("be.json", neg_ev), "p4-negative"), None)

    # F8: declared choice changed in the run file, record's hash updated, original commands and service evidence untouched.
    spec = load(smoke_run)
    spec["actions"][0]["choice"] = "rush-response"
    raw = json.dumps(spec).encode("utf-8")
    rec8 = copy.deepcopy(smoke_rec)
    rec8["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
    expect("F8 declared action changed, record rebound to the new file: rejected",
           chk(write("f8.run.json", None, raw), write("f8.rec.json", rec8), write("f8.ev.json", smoke_ev), "p4-smoke"),
           "not what the run file's action requires")

    # F9: fabricated intermediate state.
    rec9 = copy.deepcopy(smoke_rec)
    rec9["states"][1]["warehouse"]["availableCapacity"] = -500
    rec9["states"][1]["completedScenarios"] = 999
    expect("F9 fabricated intermediate state: rejected",
           chk(smoke_run, write("f9.rec.json", rec9), write("f9.ev.json", smoke_ev), "p4-smoke"), "state after the action")

    # F10: a rejected attempt removed from the service's own log (the invalid-stage command, action 4).
    ev10 = copy.deepcopy(neg_ev)
    dropped = [a for a in ev10["attempts"] if isinstance(a.get("input"), dict) and a["input"].get("id") == "neg-stage"]
    assert len(dropped) == 1, "control needs the negative run's invalid-stage attempt in the evidence"
    ev10["attempts"] = [a for a in ev10["attempts"] if a is not dropped[0]]
    for i, a in enumerate(ev10["attempts"]):
        a["seq"] = i + 1
    expect("F10 rejected attempt missing from service evidence: rejected",
           chk(neg_run, write("f10.rec.json", neg_rec), write("f10.ev.json", ev10), "p4-negative"), "command attempts after setup")

    # Review P4 finding 2: attempts the record never mentions, hidden among the service's own. The real sequence the
    # reviewer used: setup goto, a rejected hidden reflect, a second goto, then the run's own actions. The record and
    # every action's evidence are untouched, so only accounting for EVERY attempt after the launch baseline catches it.
    def with_extra(ev, name, extras):
        forged = copy.deepcopy(ev)
        at = base[name]
        forged["attempts"][at + 1:at + 1] = copy.deepcopy(extras)
        for i, a in enumerate(forged["attempts"]):
            a["seq"] = i + 1
        return forged

    setup_state = smoke_ev["attempts"][base["p4-smoke"]]["state"]
    hidden_reflect = {"seq": 0, "kind": "command", "actor": "local-test-identity", "control": None, "outcome": "rejected",
                      "input": {"id": "hidden", "expectedRevision": 0, "type": "reflect"}, "code": "stage-conflict", "reason": None,
                      "status": 409, "state": setup_state}
    second_goto = {"seq": 0, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": "accepted",
                   "code": None, "reason": None, "status": 200, "state": setup_state}
    transport_reject = {"seq": 0, "kind": "control", "actor": None, "input": None, "control": "reset", "outcome": "rejected",
                        "code": "invalid-command", "reason": None, "status": 400, "state": setup_state}
    expect("F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected",
           chk(smoke_run, write("f11.rec.json", smoke_rec), write("f11.ev.json", with_extra(smoke_ev, "p4-smoke", [hidden_reflect, second_goto])), "p4-smoke"),
           "privileged control after setup")
    expect("F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected",
           chk(smoke_run, write("f12.rec.json", smoke_rec), write("f12.ev.json", with_extra(smoke_ev, "p4-smoke", [transport_reject])), "p4-smoke"),
           "privileged control after setup")
    ev13 = copy.deepcopy(smoke_ev)
    ev13["attempts"].insert(base["p4-smoke"], copy.deepcopy(hidden_reflect))
    for i, a in enumerate(ev13["attempts"]):
        a["seq"] = i + 1
    expect("F13 an attempt between the client launch and its setup: rejected",
           chk(smoke_run, write("f13.rec.json", smoke_rec), write("f13.ev.json", ev13), "p4-smoke"),
           "first attempt after the client launched")

    # Review P5 finding 3: an assertion on a response field the service never evidenced. The run file gains the assertion,
    # the record gains the invented field, its result and counts, and its file hash follows; the service evidence is untouched.
    spec14 = load(smoke_run)
    invented = {"after_action": 1, "response": "state", "equals": {"stage": "invented-stage"}}
    spec14["assertions"].append(invented)
    raw14 = json.dumps(spec14).encode("utf-8")
    rec14 = copy.deepcopy(smoke_rec)
    rec14["run_file_sha256"] = hashlib.sha256(raw14).hexdigest()
    rec14["assertions_run"] += 1
    rec14["assertions_passed"] += 1
    rec14["responses"][0]["state"] = {"stage": "invented-stage"}
    rec14["results"].append({"assertion": invented, "actual": {"stage": "invented-stage"}, "passed": True})
    expect("F14 assertion on an invented response field, record and run file rebound: rejected",
           chk(write("f14.run.json", None, raw14), write("f14.rec.json", rec14), write("f14.ev.json", smoke_ev), "p4-smoke"),
           "not exactly the fields")

    # Review P6 finding 2: a nested boolean where the service evidenced the number 1 (Python's == says they are equal).
    # progression.reflections is the number 1 in the service's evidence; every forgery below swaps it for true somewhere.
    real_progression = smoke_rec["states"][3]["progression"]
    assert real_progression["reflections"] == 1 and real_progression["reflections"] is not True, "control needs the numeric 1 in the smoke evidence"

    def add_assertion(equals):
        spec = load(smoke_run)
        assertion = {"after_action": 3, "path": "progression", "equals": equals}
        spec["assertions"].append(assertion)
        raw = json.dumps(spec).encode("utf-8")
        rec = copy.deepcopy(smoke_rec)
        rec["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
        rec["assertions_run"] += 1
        return raw, rec, assertion

    swapped = dict(real_progression, reflections=True)
    rec15 = copy.deepcopy(smoke_rec)
    rec15["final_state"]["progression"]["reflections"] = True
    expect("F15 final_state differs from the service only by a nested true for 1: rejected",
           chk(smoke_run, write("f15.rec.json", rec15), write("f15.ev.json", smoke_ev), "p4-smoke"), "final_state differs")

    raw16, rec16, a16 = add_assertion(swapped)
    rec16["assertions_passed"] += 1
    rec16["results"].append({"assertion": a16, "actual": swapped, "passed": True})
    expect("F16 assertion expecting a nested true, record rebound to it: rejected",
           chk(write("f16.run.json", None, raw16), write("f16.rec.json", rec16), write("f16.ev.json", smoke_ev), "p4-smoke"),
           "fails on recomputation")

    raw17, rec17, a17 = add_assertion(real_progression)
    rec17["assertions_passed"] += 1
    rec17["results"].append({"assertion": a17, "actual": swapped, "passed": True})
    expect("F17 correct numeric expectation, recorded actual fabricated with a nested true: rejected",
           chk(write("f17.run.json", None, raw17), write("f17.rec.json", rec17), write("f17.ev.json", smoke_ev), "p4-smoke"),
           "record's actual")

    # Review P7 finding 2: a number JSON cannot carry (1e400 parses to Infinity) turned into null when evidence was written,
    # so a declared null matched it. The service now refuses such a body (tested over HTTP in world-service.test.ts); this
    # is the checker's own refusal, built on the real negative run: the run file's "neg-effect" action, the record and the
    # evidence all hold an overflowing availableCapacity, so every comparison between them agrees.
    spec18 = load(neg_run)
    spec18["actions"][2]["raw"]["availableCapacity"] = float("inf")
    raw18 = json.dumps(spec18).encode("utf-8")
    rec18 = copy.deepcopy(neg_rec)
    rec18["run_file_sha256"] = hashlib.sha256(raw18).hexdigest()
    rec18["commands_sent"][2]["availableCapacity"] = float("inf")
    ev18 = copy.deepcopy(neg_ev)
    lost = [a for a in ev18["attempts"] if isinstance(a.get("input"), dict) and a["input"].get("id") == "neg-effect"]
    assert len(lost) == 1, "control needs the negative run's neg-effect attempt in the evidence"
    lost[0]["input"]["availableCapacity"] = float("inf")
    expect("F18 run file, record and service evidence all hold an overflowing number: rejected",
           chk(write("f18.run.json", None, raw18), write("f18.rec.json", rec18), write("f18.ev.json", ev18), "p4-negative"),
           "number JSON cannot carry exactly")

    # Review P8: an integer beyond 2^53. The service reads 1000000000000000100 and 1000000000000000128 as the same number,
    # so a run file declaring one while the client sent the other left no trace. Same construction as F18 with the integer.
    spec19 = load(neg_run)
    spec19["actions"][2]["raw"]["availableCapacity"] = 1000000000000000100
    raw19 = json.dumps(spec19).encode("utf-8")
    rec19 = copy.deepcopy(neg_rec)
    rec19["run_file_sha256"] = hashlib.sha256(raw19).hexdigest()
    rec19["commands_sent"][2]["availableCapacity"] = 1000000000000000100
    ev19 = copy.deepcopy(neg_ev)
    big = [a for a in ev19["attempts"] if isinstance(a.get("input"), dict) and a["input"].get("id") == "neg-effect"]
    assert len(big) == 1, "control needs the negative run's neg-effect attempt in the evidence"
    big[0]["input"]["availableCapacity"] = 1000000000000000100
    expect("F19 run file, record and service evidence all hold an integer beyond 2^53: rejected",
           chk(write("f19.run.json", None, raw19), write("f19.rec.json", rec19), write("f19.ev.json", ev19), "p4-negative"),
           "number JSON cannot carry exactly")

    # Review P10 finding 2: the run file WRITES 100.000000000000001, which Python and the Godot client both read as 100.0, so the
    # client sent 100 and the record and the service evidence (untouched, honest) hold 100. Only the file's own text differs.
    spec20 = load(neg_run)
    spec20["actions"][2]["raw"]["availableCapacity"] = "@@"
    raw20 = json.dumps(spec20).replace('"@@"', "100.000000000000001").encode("utf-8")
    rec20 = copy.deepcopy(neg_rec)
    rec20["run_file_sha256"] = hashlib.sha256(raw20).hexdigest()
    expect("F20 run file writes 100.000000000000001 where the client read and sent 100: rejected",
           chk(write("f20.run.json", None, raw20), write("f20.rec.json", rec20), write("f20.ev.json", neg_ev), "p4-negative"),
           "number JSON cannot carry exactly")

    # Sweep finding: the checker never read a checkpoint's after_action, so one placed where the run can never reach it passed.
    spec21 = load(smoke_run)
    spec21["checkpoints"][-1]["after_action"] = 99
    raw21 = json.dumps(spec21).encode("utf-8")
    rec21 = copy.deepcopy(smoke_rec)
    rec21["run_file_sha256"] = hashlib.sha256(raw21).hexdigest()
    expect("F21 a checkpoint at an action count the run can never reach: rejected",
           chk(write("f21.run.json", None, raw21), write("f21.rec.json", rec21), write("f21.ev.json", smoke_ev), "p4-smoke"),
           "after_action")

    # Sweep finding: a repeated key (every parser keeps the last, a reader that keeps the first would see another command).
    # The repeat holds the same value, so the file means exactly what the real one means: only the repeat is wrong.
    raw22 = json.dumps(load(smoke_run)).replace('"run_id": ', '"run_id": "p4-smoke", "run_id": ', 1).encode("utf-8")
    rec22 = copy.deepcopy(smoke_rec)
    rec22["run_file_sha256"] = hashlib.sha256(raw22).hexdigest()
    expect("F22 run file repeats an object key: rejected",
           chk(write("f22.run.json", None, raw22), write("f22.rec.json", rec22), write("f22.ev.json", smoke_ev), "p4-smoke"),
           "repeats an object key")

    print("FORGERY CONTROLS:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv))
