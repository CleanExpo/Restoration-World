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
  - the client exited non-zero (when the exit code is supplied)
  - with service evidence: the service's state differs from the record's final state; the service's
    accepted-command log differs from [setup commands] + [commands the record says were accepted];
    or the service's denial audit differs from the commands the record says were denied

Usage: python tools/check_completion.py <run.json> <record.json> [<service-evidence.json>] [--client-exit N]
exit 0 = accepted, 1 = rejected
"""
import hashlib
import json
import sys

REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit",
            "results", "commands_sent", "responses", "states", "final_state"]


def _dig(state, path):
    cur = state
    for part in path.split("."):
        if not isinstance(cur, dict) or part not in cur:
            return None
        cur = cur[part]
    return cur


def _same(a, b):
    num = (int, float)
    if isinstance(a, num) and not isinstance(a, bool) and isinstance(b, num) and not isinstance(b, bool):
        return float(a) == float(b)
    return type(a) is type(b) and a == b


def evaluate(assertion, states, responses, actions_run):
    """Recompute one assertion. Returns (actual, passed)."""
    after = int(assertion.get("after_action", actions_run))
    if "path" in assertion:
        if not 0 <= after < len(states):
            return None, False
        actual = _dig(states[after], str(assertion["path"]))
    elif "response" in assertion:
        if not 1 <= after <= len(responses):
            return None, False
        actual = responses[after - 1].get(str(assertion["response"]))
    else:
        return None, False
    return actual, _same(actual, assertion.get("equals"))


def check(run_path, record_path, evidence_path=None, client_exit=None):
    problems = []
    with open(run_path, "rb") as f:
        raw = f.read()
    spec = json.loads(raw.decode("utf-8"))
    try:
        with open(record_path, encoding="utf-8") as f:
            rec = json.load(f)
    except (OSError, ValueError) as e:
        return [f"record unreadable: {e}"]
    if not isinstance(rec, dict):
        return ["record is not an object"]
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
    expected_cps = [c["name"] for c in spec.get("checkpoints", [])]
    n = len(actions)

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
    if not isinstance(results, list) or [r.get("assertion") for r in results] != assertions:
        problems.append("results do not list the run file's assertions, in order")
    if problems:
        return problems + exit_problem
    problems.extend(exit_problem)

    # Raw actions must have been sent exactly as written.
    for i, action in enumerate(actions):
        if "raw" in action and rec["commands_sent"][i] != action["raw"]:
            problems.append(f"action {i + 1}: raw command sent differs from the run file")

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
    if rec["states"][-1] != rec["final_state"]:
        problems.append("final_state differs from the last recorded state")

    if evidence_path:
        try:
            with open(evidence_path, encoding="utf-8") as f:
                ev = json.load(f)
        except (OSError, ValueError) as e:
            return problems + [f"service evidence unreadable: {e}"]
        if ev.get("state") != rec["final_state"]:
            problems.append("service state differs from the record's final state")
        accepted = [c for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("status") == 200 and not r.get("replayed")]
        denied_ids = [c.get("id") if isinstance(c, dict) else None
                      for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("code") == "permission-denied"]
        events = ev.get("events", [])
        setup = [e for e in events if isinstance(e, dict) and str(e.get("id", "")).startswith("goto-")]
        if events != setup + accepted:
            problems.append("service accepted-command log differs from setup + commands the record says were accepted")
        # Each recorded state must carry exactly the history the service logged up to that point.
        count = len(setup)
        for i, state in enumerate(rec["states"]):
            if i > 0:
                r = rec["responses"][i - 1]
                if r.get("status") == 200 and not r.get("replayed"):
                    count += 1
            if not isinstance(state, dict) or state.get("history") != events[:count]:
                problems.append(f"recorded state {i} history does not match the service log at that point")
                break
        # The audit log is append-only across runs, so this run's denials must be its most recent entries.
        audit_ids = [a.get("commandId") for a in ev.get("audit", [])]
        if len(denied_ids) > len(audit_ids):
            problems.append("record claims more permission denials than the service audited")
        elif denied_ids and audit_ids[-len(denied_ids):] != denied_ids:
            problems.append("service denial audit does not match the commands the record says were denied")
    return problems


def main(argv):
    args = [a for a in argv[1:] if not a.startswith("--client-exit")]
    client_exit = None
    for a in argv[1:]:
        if a.startswith("--client-exit="):
            client_exit = int(a.split("=", 1)[1])
    if len(args) not in (2, 3):
        print(__doc__)
        return 2
    problems = check(args[0], args[1], args[2] if len(args) == 3 else None, client_exit)
    if problems:
        print("REJECTED")
        for p in problems:
            print(" -", p)
        return 1
    print("ACCEPTED")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
