"""A2c evidence check: reads the level-run.json and record of each A2c run (W1 on every house type but T3) and of the A1
run (WM5 on T3), and fails unless every one used the clean service at the given commit, passed, caught the planted
wrong-house control, and showed the job site at two or more checkpoints with that run's own house type.

Usage: check_a2c_runs.py --service <sha> --a2c <dir prefix> --a1 <dir>
  e.g. --a2c %TEMP%/rw-v14-a2c- reads %TEMP%/rw-v14-a2c-t1 ... -t10. Exit 0 = all good, 1 = a run failed the check."""
import argparse, json, os, sys

TYPES = ["T1", "T2", "T4", "T5", "T6", "T7", "T8", "T9", "T10"]
CONTROL = "job site shows a house the service's model does not describe"


def check(out_dir, run_id, house, sha):
    try:
        lr = json.load(open(os.path.join(out_dir, "level-run.json"), encoding="utf-8"))
        rec = json.load(open(os.path.join(out_dir, run_id + ".record.json"), encoding="utf-8"))
    except (OSError, ValueError) as e:
        return f"unreadable ({e})"
    shown = [v.get("house", {}).get("houseType") for v in rec.get("display", {}).values() if v.get("level") == "job-site"]
    problems = []
    if lr.get("service_tree_clean") is not True or lr.get("service_commit") != sha:
        problems.append(f"service {lr.get('service_commit')} clean={lr.get('service_tree_clean')}")
    if lr.get("verdict") != "PASS":
        problems.append(f"verdict {lr.get('verdict')}")
    if lr.get("controls", {}).get(CONTROL) is not True:
        problems.append("wrong-house control not caught")
    if len(shown) < 2 or set(shown) != {house}:
        problems.append(f"job site showed {shown}, expected {house} at two or more checkpoints")
    return "; ".join(problems)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--service", required=True)
    ap.add_argument("--a2c", required=True)
    ap.add_argument("--a1", required=True)
    a = ap.parse_args()
    runs = [(a.a2c + t.lower(), f"a2c-w1-{t.lower()}", t) for t in TYPES] + [(a.a1, "a1-wm5-queenslander", "T3")]
    bad = 0
    for out_dir, run_id, house in runs:
        problem = check(os.path.expandvars(out_dir), run_id, house, a.service)
        print(f"{run_id}: {'ok' if not problem else 'BAD: ' + problem}")
        bad += bool(problem)
    print("A2C EVIDENCE:", "PASS" if bad == 0 else f"FAIL ({bad} of {len(runs)})")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
