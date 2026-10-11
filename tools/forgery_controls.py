"""Forgery controls for the completion checker: the three attacks review P3 (findings 8-10) used to get a false
record accepted, replayed against the REAL records and service evidence a harness run just produced.

  - the untouched smoke and negative runs are accepted (so a rejection below is caused by the forgery alone)
  - F8: the run file's declared choice is changed and the record's file hash updated; the record still shows the original choice
  - F9: an intermediate state is fabricated (capacity -500, completedScenarios 999)
  - F10: a rejected attempt (the negative run's invalid-stage) is removed from the service's evidence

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

    # Originals are accepted.
    expect("original smoke record accepted", cc.check(smoke_run, write("a.json", smoke_rec), write("ae.json", smoke_ev)), None)
    expect("original negative record accepted", cc.check(neg_run, write("b.json", neg_rec), write("be.json", neg_ev)), None)

    # F8: declared choice changed in the run file, record's hash updated, original commands and service evidence untouched.
    spec = load(smoke_run)
    spec["actions"][0]["choice"] = "rush-response"
    raw = json.dumps(spec).encode("utf-8")
    rec8 = copy.deepcopy(smoke_rec)
    rec8["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
    expect("F8 declared action changed, record rebound to the new file: rejected",
           cc.check(write("f8.run.json", None, raw), write("f8.rec.json", rec8), write("f8.ev.json", smoke_ev)),
           "not what the run file's action requires")

    # F9: fabricated intermediate state.
    rec9 = copy.deepcopy(smoke_rec)
    rec9["states"][1]["warehouse"]["availableCapacity"] = -500
    rec9["states"][1]["completedScenarios"] = 999
    expect("F9 fabricated intermediate state: rejected",
           cc.check(smoke_run, write("f9.rec.json", rec9), write("f9.ev.json", smoke_ev)), "state after the action")

    # F10: a rejected attempt removed from the service's own log (the invalid-stage command, action 4).
    ev10 = copy.deepcopy(neg_ev)
    dropped = [a for a in ev10["attempts"] if isinstance(a.get("input"), dict) and a["input"].get("id") == "neg-stage"]
    assert len(dropped) == 1, "control needs the negative run's invalid-stage attempt in the evidence"
    ev10["attempts"] = [a for a in ev10["attempts"] if a is not dropped[0]]
    for i, a in enumerate(ev10["attempts"]):
        a["seq"] = i + 1
    expect("F10 rejected attempt missing from service evidence: rejected",
           cc.check(neg_run, write("f10.rec.json", neg_rec), write("f10.ev.json", ev10)), "command attempts after setup")

    print("FORGERY CONTROLS:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv))
