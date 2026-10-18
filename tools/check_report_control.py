"""Negative control for check_report.py: it must fail on a broken copy of the goals.

Copies the real goals to a temp dir and records their hashes as a baseline, then (1) alters
one contract and checks --baseline fails, (2) corrupts one state.json and checks the report
fails. Exit 0 only if both fail and the untouched copy passes (proves the control can go
green too).
"""
import json
import os
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
SCRIPT = os.path.join(HERE, "check_report.py")


def run(root, *extra):
    return subprocess.run([sys.executable, "-B", SCRIPT, "--root", root, *extra],
                          capture_output=True, text=True).returncode


def main():
    sys.dont_write_bytecode = True
    sys.path.insert(0, HERE)
    from check_report import contract_hashes, repo_root
    src = repo_root()
    with tempfile.TemporaryDirectory() as tmp:
        shutil.copytree(os.path.join(src, ".claude", "done"), os.path.join(tmp, ".claude", "done"))
        work = os.path.join(tmp, ".claude", "done", "work")
        first = sorted(os.listdir(work))[0]

        # Baseline built from the clean copy itself, so the control needs no committed snapshot.
        baseline = os.path.join(tmp, "baseline.json")
        with open(baseline, "w", encoding="utf-8") as f:
            json.dump({"sha256": contract_hashes(work)}, f)

        clean = run(tmp, "--baseline", baseline)
        with open(os.path.join(work, first, "contract.json"), "ab") as f:
            f.write(b" ")
        altered = run(tmp, "--baseline", baseline)
        with open(os.path.join(work, first, "state.json"), "wb") as f:
            f.write(b"{not json")
        corrupt = run(tmp)

    print("clean copy exit=%d (want 0)" % clean)
    print("altered contract exit=%d (want 1)" % altered)
    print("corrupt state exit=%d (want 1)" % corrupt)
    ok = clean == 0 and altered == 1 and corrupt == 1
    print("CONTROL: %s" % ("PASS" if ok else "FAIL"))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
