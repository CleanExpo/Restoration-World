"""Run the gate tests twice: RED against a gate that allows everything (must fail), then GREEN against the real gate.

python docs/governance/enforcer/tests/red_green.py
Exit 0 only if RED fails (some tests) AND GREEN passes (all tests).
"""
import os
import re
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ENF = os.path.dirname(HERE)

NULL_GATE = '''import sys
def evaluate(command, cwd=None, now=None, enforcer_dir=None):
    return True, "null gate allows everything"
def main():
    return 0
if __name__ == "__main__":
    sys.exit(main())
'''
NULL_RECEIPT = '''import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gatelib as g
def verify(root, now=None):
    return True, "", g.head_sha(root)
'''


def run_suite(enforcer_dir):
    env = dict(os.environ, ENFORCER_DIR=enforcer_dir)
    p = subprocess.run([sys.executable, "-m", "unittest", "discover", "-s", HERE, "-p", "test_gate.py"],
                       env=env, capture_output=True, text=True)
    out = p.stderr + p.stdout
    ran = re.search(r"Ran (\d+) tests", out)
    failed = re.search(r"FAILED \((.*?)\)", out)
    f = re.search(r"failures=(\d+)", out)
    e = re.search(r"errors=(\d+)", out)
    stats = {"ran": int(ran.group(1)) if ran else 0, "failures": int(f.group(1)) if f else 0,
             "errors": int(e.group(1)) if e else 0}
    return p.returncode, stats, (failed.group(1) if failed else "none"), out


def main():
    tmp = tempfile.mkdtemp()
    try:
        red_dir = os.path.join(tmp, "red")
        shutil.copytree(ENF, red_dir, ignore=shutil.ignore_patterns("__pycache__", "tests"))
        with open(os.path.join(red_dir, "pretool_gate.py"), "w") as f:
            f.write(NULL_GATE)
        with open(os.path.join(red_dir, "receipt.py"), "w") as f:
            f.write(NULL_RECEIPT)
        rc_red, ran_red, fail_red, _ = run_suite(red_dir)
        rc_green, ran_green, fail_green, out_green = run_suite(ENF)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    print(f"RED   (gate that allows everything): {ran_red}, result: {fail_red}  -> must FAIL by assertion, not by error")
    print(f"GREEN (real gate): {ran_green}, result: {fail_green}")
    if rc_green != 0:
        print(out_green[-3000:])
    # RED must show real assertion failures (not import/setup errors), over the same number of tests as GREEN
    ok = (rc_red != 0 and rc_green == 0 and ran_red["failures"] > 0 and ran_red["errors"] == 0
          and ran_red["ran"] == ran_green["ran"] and ran_green["ran"] >= 20)
    print("PROOF:", "RED failed and GREEN passed" if ok else "NOT PROVEN")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
