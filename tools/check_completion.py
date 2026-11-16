"""Completion-record runner check. Rejects any scripted run whose record does not match its run file, or
does not match what the service itself recorded.

The client's own "passed" flags are NOT trusted. This checker recomputes every assertion from the
states and responses in the record, and cross-checks the record against independent service evidence
(GET /test/evidence: the service's accepted-command log, its permission-denial audit log, and its state).

Rejects when ANY of these hold:
  - the record has an error, is unreadable, or is missing a required field
  - run_id differs, or run_file_sha256 differs from the run file on disk
  - actions_run, len(commands_sent), len(responses) or len(states)-1 differ from the number of actions
  - assertions_run differs from the number of assertions; results do not list the run file's assertions in order
  - any assertion, recomputed here from the recorded states/responses, fails (whatever the record claims)
  - checkpoints_hit is not exactly the run file's checkpoints, in order
  - the run file, the record or the service evidence holds NaN, Infinity, an overflowing number, an integer beyond 2^53,
    or a number written with digits that differ from its value (100.000000000000001 reads as 100.0)
    (JSON cannot carry them exactly: a writer turns the first three into null, and the others merge different values)
  - the run file, the record or the service evidence is unreadable, is not an object, repeats an object key, or nests deeper
    than 32 levels (the checker returns that as a reason, it never raises)
  - a checkpoint's after_action is not a whole number from 0 to the number of actions, or checkpoints_hit is not the run
    file's checkpoints in the order the client records them (by position, then file order)
  - a recorded response has any field other than status, code, reason, replayed (the only ones the service evidences),
    or an assertion reads a response field other than those
  - the client exited non-zero (when the exit code is supplied)
  - no service evidence is supplied (unless --no-service-evidence is passed, for record-only unit checks)
  - with service evidence: the service's state differs from the record's final state; the service's
    accepted-command log differs from [setup commands] + [commands the record says were accepted];
    or the service's denial audit differs from the commands the record says were denied
  - with service evidence, against the service's attempt log (every attempt, accepted or rejected, with the
    state after it), taking EVERY attempt after the baseline (the service's attempt count just before the client
    launched): the first is not the run file's setup control; any other privileged control follows it; the number
    of attempts after setup is not the number of actions; for any action, the command the client says it sent, the command the service received,
    the actor, the response (status, code, reason, replayed) and the state after it differ; a typed action
    (decide, reflect, complete) was not sent as that type, with the id and revision the client's own prior state implies
  - an L3 Business tab press ("press": "post:<role>" | "hire:<candidate id>") did not send the command its key and the
    prior state imply (press_command), or not as the identity it acted as ("act_as")

Usage: python tools/check_completion.py <run.json> <record.json> <service-evidence.json> --attempts-before=N [--client-exit=N]
       python tools/check_completion.py <run.json> <record.json> --no-service-evidence   (record-only, not for acceptance)
exit 0 = accepted, 1 = rejected
"""
import hashlib
import json
import math
import sys
from decimal import Decimal

DEFAULT_ACTOR = "local-test-identity"
TYPED = ("decide", "reflect", "complete")


MAX_SAFE_INTEGER = 2 ** 53 - 1


def _non_finite(root):
    """True if a parsed JSON document holds a number the service's evidence cannot return exactly: NaN or an infinite
    number (an overflowing literal such as 1e400 serialises as null), or an integer or whole-number float beyond
    2^53 (two different literals become the same number in the service, so the evidence cannot tell them apart)."""
    pending = [root]
    while pending:
        v = pending.pop()
        if isinstance(v, float) and (not math.isfinite(v) or (v.is_integer() and abs(v) > MAX_SAFE_INTEGER)):
            return True
        if isinstance(v, int) and not isinstance(v, bool) and abs(v) > MAX_SAFE_INTEGER:
            return True
        if isinstance(v, dict):
            pending.extend(v.values())
        elif isinstance(v, list):
            pending.extend(v)
    return False


def _position(checkpoint, n):
    """The action count after which a checkpoint fires, or None if it is not a whole number from 0 to n."""
    v = checkpoint.get("after_action") if isinstance(checkpoint, dict) else None
    if isinstance(v, bool) or not isinstance(v, (int, float)) or not float(v).is_integer() or not 0 <= v <= n:
        return None
    return int(v)


NON_FINITE = ("holds a number JSON cannot carry exactly (NaN, Infinity, an overflowing literal, an integer beyond 2^53, "
              "or digits that differ from the value they read as), so the evidence could lose or merge a value")


MAX_DEPTH = 32  # the service refuses a request nested deeper than this, so no honest file is


def _depth(root):
    deepest, pending = 0, [(root, 1)]
    while pending:
        v, d = pending.pop()
        if isinstance(v, (dict, list)):
            deepest = max(deepest, d)
            pending.extend((c, d + 1) for c in (v.values() if isinstance(v, dict) else v))
    return deepest


def _read(text, what):
    """Parse one JSON document the checker will trust. Returns (document, problem): problem is None, or why the file is
    refused. It never raises: the client's JSON reader accepts text Python refuses, and a raised error would abort the
    whole harness run instead of rejecting that file. Refused: unreadable, not an object, a number JSON cannot carry
    exactly (including digits that differ from the value they read as: 100.000000000000001 reads as 100.0, 1e-400 as 0.0),
    an object that repeats a key, and nesting deeper than the service accepts."""
    inexact, repeated = [], []

    def parse_float(literal):
        value = float(literal)
        try:
            if not math.isfinite(value) or Decimal(literal) != Decimal(repr(value)):
                inexact.append(literal)
        except ArithmeticError:  # an exponent too large for Decimal to hold
            inexact.append(literal)
        return value

    def pairs(items):
        if len({k for k, _ in items}) != len(items):
            repeated.append(True)
        return dict(items)
    try:
        doc = json.loads(text, parse_float=parse_float, object_pairs_hook=pairs)
    except (ValueError, RecursionError) as e:
        return None, f"{what} unreadable: {e}"
    if not isinstance(doc, dict):
        return None, f"{what} is not an object"
    if inexact or _non_finite(doc):
        return None, f"{what} {NON_FINITE}"
    if repeated:
        return None, f"{what} repeats an object key, so it cannot be read one way"
    if _depth(doc) > MAX_DEPTH:
        return None, f"{what} nests deeper than {MAX_DEPTH} levels"
    return doc, None


def _norm(x):
    """Canonical form for field-for-field comparison: Godot writes 1 as 1.0, the service writes 1; bool stays distinct from int."""
    if isinstance(x, bool):
        return ("bool", x)
    if isinstance(x, float) and x.is_integer():
        return int(x)
    if isinstance(x, dict):
        return {k: _norm(v) for k, v in x.items()}
    if isinstance(x, list):
        return [_norm(v) for v in x]
    return x


def _eq(a, b):
    return _norm(a) == _norm(b)

# The only response fields the service's attempt log binds (status, code, reason, replayed). A recorded response with
# any other field, or an assertion that reads one, would rest on something the service never evidenced.
RESPONSE_FIELDS = ("status", "code", "reason", "replayed")

REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit",
            "results", "commands_sent", "responses", "states", "final_state"]


def _dig(state, path):
    cur = state
    for part in path.split("."):
        # A3: a list is indexed by a whole number ("job.decisions.0.call").
        if isinstance(cur, list) and part.isdigit() and int(part) < len(cur):
            cur = cur[int(part)]
            continue
        if not isinstance(cur, dict) or part not in cur:
            return None
        cur = cur[part]
    return cur


def _same(a, b):
    """Recursive and type-aware: a nested true is not 1, in any object or array. Python's own == would say it is."""
    return _eq(a, b)


def evaluate(assertion, states, responses, actions_run):
    """Recompute one assertion. Returns (actual, passed)."""
    after = int(assertion.get("after_action", actions_run))
    if "path" in assertion:
        if not 0 <= after < len(states):
            return None, False
        actual = _dig(states[after], str(assertion["path"]))
    elif "response" in assertion:
        if not 1 <= after <= len(responses) or str(assertion["response"]) not in RESPONSE_FIELDS:
            return None, False
        actual = responses[after - 1].get(str(assertion["response"]))
    else:
        return None, False
    return actual, _same(actual, assertion.get("equals"))


def bind_attempts(spec, rec, ev, attempts_before):
    """Bind the record to the service's own attempt log, field for field. Returns a list of problems.

    `attempts_before` is how many attempts the service had logged just before this run's client launched (the
    harness reads it from the evidence route). EVERY attempt after it belongs to this run and must be accounted
    for: the run file's setup control first, then exactly one command attempt per action, and nothing else."""
    problems = []
    attempts = ev.get("attempts")
    if not isinstance(attempts, list) or not all(isinstance(a, dict) for a in attempts):
        return ["service evidence has no attempt log"]
    if [a.get("seq") for a in attempts] != list(range(1, len(attempts) + 1)):
        return ["service attempt log is not a contiguous sequence from 1"]
    if not isinstance(attempts_before, int) or isinstance(attempts_before, bool) or not 0 <= attempts_before <= len(attempts):
        return [f"attempt baseline {attempts_before!r} is not a count between 0 and the {len(attempts)} attempts the service logged"]
    window = attempts[attempts_before:]
    if not window:
        return ["service attempt log has no setup control before the run"]
    setup = window[0]
    want_stage = spec.get("setup", {}).get("goto", "briefing")
    if not (setup.get("control") == "goto" and setup.get("input") == want_stage and setup.get("outcome") == "accepted"):
        problems.append(f"the first attempt after the client launched is not the run file's setup control (an accepted goto {want_stage!r}): "
                        f"{setup.get('kind')!r} {setup.get('control')!r} {setup.get('input')!r} {setup.get('outcome')!r}")
    for a in window[1:]:
        if a.get("kind") == "control":
            problems.append(f"the service logged a privileged control after setup, which the run file does not declare: "
                            f"seq {a.get('seq')} {a.get('control')!r} {a.get('outcome')!r}")
    if not _eq(rec["states"][0], setup.get("state")):
        problems.append("recorded initial state differs from the service state after setup")
    run_attempts = window[1:]
    actions = spec.get("actions", [])
    if len(run_attempts) != len(actions):
        problems.append(f"service logged {len(run_attempts)} command attempts after setup; the run file has {len(actions)} actions")
        return problems
    last_state = run_attempts[-1].get("state") if run_attempts else setup.get("state")
    if not _eq(ev.get("state"), last_state):
        problems.append("service state differs from the state after its last attempt")
    run_id = spec.get("run_id")
    for i, (action, att) in enumerate(zip(actions, run_attempts)):
        label = f"action {i + 1}"
        sent = rec["commands_sent"][i]
        prior = rec["states"][i]
        if not isinstance(rec["responses"][i], dict) or not isinstance(prior, dict):
            problems.append(f"{label}: recorded response or state is not an object")
            continue
        # What this action must have turned into, derived from the run file and the client's own prior state.
        if "raw" in action:
            expected = action["raw"]
        elif "press" in action:
            expected = press_command(action, prior)
        elif action.get("type") in TYPED:
            expected = {"id": f"{run_id}-{i + 1}", "expectedRevision": prior.get("revision"), "type": action["type"]}
            if action["type"] == "decide":
                expected["choice"] = str(action.get("choice", ""))
        else:
            expected = action
        if not _eq(sent, expected):
            problems.append(f"{label}: the command the record says was sent is not what the run file's action requires")
        if not _eq(att.get("input"), sent):
            problems.append(f"{label}: the service received a different command than the record says was sent")
        who = action.get("act_as") if "press" in action else action.get("actor")
        want_actor = DEFAULT_ACTOR if who is None else (None if who == "" else who)
        if att.get("actor") != want_actor:
            problems.append(f"{label}: the service saw actor {att.get('actor')!r}, the run file requires {want_actor!r}")
        resp = rec["responses"][i]
        seen = {"status": att.get("status"), "code": att.get("code") or "", "reason": att.get("reason") or "",
                "replayed": att.get("outcome") == "replayed"}
        if not _eq({k: resp.get(k) for k in seen}, seen):
            problems.append(f"{label}: recorded response {json.dumps({k: resp.get(k) for k in seen})} != service {json.dumps(seen)}")
        if not _eq(rec["states"][i + 1], att.get("state")):
            problems.append(f"{label}: recorded state after the action differs from the service's state after that attempt")
    return problems


def press_command(action, prior):
    """L3: the command a Business tab press must send (client/levels/world/world.gd): the ids the control names and the
    revision on screen, nothing the client made up. "post:<role>" posts a vacancy for that role; "hire:<candidate id>" hires
    that candidate from the vacancy the prior state holds. None for a key the tab has no control for."""
    key = str(action.get("press", ""))
    rev = prior.get("revision")
    if isinstance(rev, float) and rev.is_integer():
        rev = int(rev)  # the client's JSON writes whole numbers as 4.0; the id it builds says 4
    kind, _, arg = key.partition(":")
    if kind == "post":
        return {"id": f"ui-post-{rev}", "expectedRevision": rev, "type": "post-vacancy", "role": arg}
    if kind == "hire":
        business = prior.get("business") if isinstance(prior.get("business"), dict) else {}
        vacancy = business.get("vacancy") if isinstance(business.get("vacancy"), dict) else {}
        return {"id": f"ui-hire-{rev}", "expectedRevision": rev, "type": "hire-candidate", "vacancyId": vacancy.get("id"),
                "candidateId": arg}
    return None


def check(*args, **kwargs):
    """_check, except that files whose shape the checker cannot evaluate (a checkpoints list that is a number, an action that
    is not an object) are refused with a reason instead of raising and aborting the whole harness run. Nothing is accepted."""
    try:
        return _check(*args, **kwargs)
    except (KeyError, IndexError, TypeError, AttributeError, ValueError, RecursionError, ArithmeticError) as e:
        return [f"checker could not evaluate the files ({type(e).__name__}: {e}), so nothing is accepted"]


def _check(run_path, record_path, evidence_path=None, client_exit=None, allow_no_evidence=False, attempts_before=None):
    problems = []
    with open(run_path, "rb") as f:
        raw = f.read()
    try:
        spec, bad = _read(raw.decode("utf-8"), "run file")
    except ValueError as e:  # bytes that are not UTF-8
        return [f"run file unreadable: {e}"]
    if bad:
        return [bad]
    try:
        with open(record_path, encoding="utf-8") as f:
            rec, bad = _read(f.read(), "record")
    except (OSError, ValueError) as e:
        return [f"record unreadable: {e}"]
    if bad:
        return [bad]
    if "error" in rec:
        problems.append(f"run reported error: {rec['error']}")
    for k in REQUIRED:
        if k not in rec:
            problems.append(f"missing field: {k}")
    if problems:
        return problems
    # Recorded, but reported together with every other problem so the reasons are complete.
    exit_problem = [f"client exited {client_exit}"] if client_exit is not None and client_exit != 0 else []

    actions = spec.get("actions", [])
    assertions = spec.get("assertions", [])
    n = len(actions)
    cps = spec.get("checkpoints", [])
    positions = [_position(c, n) for c in cps]
    if None in positions:
        problems.append("run file has a checkpoint whose after_action is not a whole number from 0 to the number of actions")
    # The client records hits by position (launch, then after each action), and in file order within one position.
    expected_cps = [cps[i]["name"] for i in sorted(range(len(cps)), key=lambda i: (n + 1 if positions[i] is None else positions[i], i))]

    if rec["run_id"] != spec.get("run_id"):
        problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
    if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
        problems.append("run_file_sha256 does not match the run file on disk")
    if rec["actions_run"] != n:
        problems.append(f"actions_run {rec['actions_run']} != {n} in run file")
    if len(rec["commands_sent"]) != n or len(rec["responses"]) != n or len(rec["states"]) != n + 1:
        problems.append("commands_sent/responses/states lengths do not match the run file's actions")
    if rec["assertions_run"] != len(assertions):
        problems.append(f"assertions_run {rec['assertions_run']} != {len(assertions)} in run file")
    if list(rec["checkpoints_hit"]) != expected_cps:
        problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
    results = rec["results"]
    if not isinstance(results, list) or not all(isinstance(r, dict) for r in results) \
            or not _eq([r.get("assertion") for r in results], assertions):
        problems.append("results do not list the run file's assertions, in order")
    if problems:
        return problems + exit_problem
    problems.extend(exit_problem)

    # Raw actions must have been sent exactly as written.
    for i, action in enumerate(actions):
        if "raw" in action and not _eq(rec["commands_sent"][i], action["raw"]):
            problems.append(f"action {i + 1}: raw command sent differs from the run file")

    # A recorded response carries exactly the fields the service evidences, nothing invented.
    for i, a in enumerate(assertions):
        if "response" in a and str(a["response"]) not in RESPONSE_FIELDS:
            problems.append(f"assertion {i + 1} reads response field {a['response']!r}, which the service evidence does not bind "
                            f"(allowed: {list(RESPONSE_FIELDS)})")
    bad_responses = [i + 1 for i, r in enumerate(rec["responses"]) if not isinstance(r, dict) or set(r) != set(RESPONSE_FIELDS)]
    if bad_responses:
        problems.append(f"actions {bad_responses}: recorded response is not exactly the fields the service evidence binds {list(RESPONSE_FIELDS)}")
        return problems

    # Recompute every assertion; never trust the record's own pass flags.
    recomputed_pass = 0
    for i, a in enumerate(assertions):
        actual, ok = evaluate(a, rec["states"], rec["responses"], n)
        if ok:
            recomputed_pass += 1
        else:
            problems.append(f"assertion {i + 1} fails on recomputation: {json.dumps(a)} actual={json.dumps(actual)}")
        if not _same(results[i].get("actual"), actual) and not (results[i].get("actual") is None and actual is None):
            problems.append(f"assertion {i + 1}: record's actual {json.dumps(results[i].get('actual'))} != recomputed {json.dumps(actual)}")
    if rec["assertions_passed"] != recomputed_pass:
        problems.append(f"assertions_passed {rec['assertions_passed']} != recomputed {recomputed_pass}")
    if not _eq(rec["states"][-1], rec["final_state"]):
        problems.append("final_state differs from the last recorded state")

    if not evidence_path and not allow_no_evidence:
        problems.append("no service evidence supplied: a record is only accepted against the service's own attempt log")
    if evidence_path:
        try:
            with open(evidence_path, encoding="utf-8") as f:
                ev, bad = _read(f.read(), "service evidence")
        except (OSError, ValueError) as e:
            return problems + [f"service evidence unreadable: {e}"]
        if bad:
            return problems + [bad]
        if not _eq(ev.get("state"), rec["final_state"]):
            problems.append("service state differs from the record's final state")
        accepted = [c for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("status") == 200 and not r.get("replayed")]
        denied_ids = [c.get("id") if isinstance(c, dict) else None
                      for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("code") == "permission-denied"]
        events = ev.get("events", [])
        # Setup events are the leading ones (the goto control replays commands with goto- ids); the rest are this run's own.
        split = len(events) - len(accepted)
        setup = events[:split] if split >= 0 else []
        if split < 0 or not all(isinstance(e, dict) and str(e.get("id", "")).startswith("goto-") for e in setup) \
                or not _eq(events[split:], accepted):
            problems.append("service accepted-command log differs from setup + commands the record says were accepted")
        # Each recorded state must carry exactly the history the service logged up to that point.
        count = len(setup)
        for i, state in enumerate(rec["states"]):
            if i > 0:
                r = rec["responses"][i - 1]
                if r.get("status") == 200 and not r.get("replayed"):
                    count += 1
            if not isinstance(state, dict) or not _eq(state.get("history"), events[:count]):
                problems.append(f"recorded state {i} history does not match the service log at that point")
                break
        # The audit log is append-only across runs, so this run's denials must be its most recent entries.
        audit_ids = [a.get("commandId") for a in ev.get("audit", [])]
        if len(denied_ids) > len(audit_ids):
            problems.append("record claims more permission denials than the service audited")
        elif denied_ids and audit_ids[-len(denied_ids):] != denied_ids:
            problems.append("service denial audit does not match the commands the record says were denied")
        if attempts_before is None:
            problems.append("no attempt baseline supplied: the checker cannot tell which service attempts belong to this run")
        else:
            problems.extend(bind_attempts(spec, rec, ev, attempts_before))
    return problems


def main(argv):
    flags = [a for a in argv[1:] if a.startswith("--")]
    args = [a for a in argv[1:] if not a.startswith("--")]
    client_exit = None
    attempts_before = None
    for a in flags:
        if a.startswith("--client-exit="):
            client_exit = int(a.split("=", 1)[1])
        if a.startswith("--attempts-before="):
            attempts_before = int(a.split("=", 1)[1])
    no_evidence = "--no-service-evidence" in flags
    if len(args) not in (2, 3) or (len(args) == 3 and no_evidence):
        print(__doc__)
        return 2
    problems = check(args[0], args[1], args[2] if len(args) == 3 else None, client_exit, allow_no_evidence=no_evidence,
                     attempts_before=attempts_before)
    if problems:
        print("REJECTED")
        for p in problems:
            print(" -", p)
        return 1
    print("ACCEPTED")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
