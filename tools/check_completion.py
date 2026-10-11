"""Completion-record runner check. Rejects any scripted run whose record does not match its run file.

Rejects when ANY of these hold:
  - the record has an error, or is missing a required field
  - run_file_sha256 differs from the run file on disk (record is for a different or edited file)
  - actions_run != number of actions in the run file
  - assertions_run != number of assertions in the run file
  - assertions_passed != assertions_run
  - checkpoints_hit is not exactly the run file's checkpoints, in order (missing, extra or reordered)
  - results length differs from assertions_run, or any result is marked failed

Usage: python tools/check_completion.py <run.json> <record.json>    exit 0 = accepted, 1 = rejected
"""
import hashlib
import json
import sys

REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit", "results"]


def check(run_path, record_path):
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

    if rec["run_id"] != spec.get("run_id"):
        problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
    if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
        problems.append("run_file_sha256 does not match the run file on disk")
    n_actions = len(spec.get("actions", []))
    n_assert = len(spec.get("assertions", []))
    expected_cps = [c["name"] for c in spec.get("checkpoints", [])]
    if rec["actions_run"] != n_actions:
        problems.append(f"actions_run {rec['actions_run']} != {n_actions} in run file")
    if rec["assertions_run"] != n_assert:
        problems.append(f"assertions_run {rec['assertions_run']} != {n_assert} in run file")
    if rec["assertions_passed"] != rec["assertions_run"]:
        problems.append(f"assertions_passed {rec['assertions_passed']} != assertions_run {rec['assertions_run']}")
    if list(rec["checkpoints_hit"]) != expected_cps:
        problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
    results = rec["results"]
    if not isinstance(results, list) or len(results) != rec["assertions_run"]:
        problems.append("results length does not match assertions_run")
    elif any(not r.get("passed") for r in results):
        problems.append("a result is marked failed")
    return problems


def main(argv):
    if len(argv) != 3:
        print(__doc__)
        return 2
    problems = check(argv[1], argv[2])
    if problems:
        print("REJECTED")
        for p in problems:
            print(" -", p)
        return 1
    print("ACCEPTED")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
