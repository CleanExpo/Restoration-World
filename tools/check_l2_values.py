"""L2 value drift check (L2 review round 3, note 7): the claim audit draws the zone states listed in
client/harness/l2_zone_values.json; this check fails when that file and the service's own reducer disagree, so a change
to the service's zones or outcomes cannot leave the audit passing on old values. It also fails when
client/harness/l2_decided_claim.json (the decided claim the UI audit and the reel's checks read) is not the service's
claim after dry-in-place, title included (Burst Hose R1), and when client/harness/a1_library_job.json (the library and
the largest library job card the UI audit lays out, A1) is not what the service sends.

tools/l2_values.ts replays ordinary commands through the service's scenario.ts with the service's tsx and prints the
zones on arrival and each option's drying progress; the file must equal that output exactly.

Usage: python tools/check_l2_values.py [--values FILE] [--control] [--write-decided]
  --control        also checks that a copy of the values file with one changed value, and a copy of the decided claim
                   with a changed title, are each rejected.
  --write-decided  rewrites l2_decided_claim.json and a1_library_job.json from the service (the only way those files
                   change), then checks.
Exit 0 = match, 1 = drift (or control not caught), 2 = could not run.
"""
import json
import os
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))
from run_harness import tool_env  # noqa: E402

SERVICE = r"D:\Restoration World\rw-service"
SCENARIO = os.path.join(SERVICE, "apps", "web", "src", "lib", "restoration-world", "scenario.ts")
TSX = os.path.join(SERVICE, "apps", "web", "node_modules", "tsx", "dist", "cli.mjs")
VALUES = os.path.join(ROOT, "client", "harness", "l2_zone_values.json")
DECIDED = os.path.join(ROOT, "client", "harness", "l2_decided_claim.json")
A1 = os.path.join(ROOT, "client", "harness", "a1_library_job.json")


def service_values():
    env = tool_env()
    node = None
    for d in env.get("PATH", "").split(os.pathsep):
        if os.path.isfile(os.path.join(d, "node.exe")):
            node = os.path.join(d, "node.exe")
            break
    if node is None or not os.path.isfile(TSX) or not os.path.isfile(SCENARIO):
        print("cannot run: node, the service's tsx or scenario.ts not found", node, TSX, SCENARIO)
        sys.exit(2)
    r = subprocess.run([node, TSX, os.path.join(ROOT, "tools", "l2_values.ts"), SCENARIO], capture_output=True,
                       text=True, encoding="utf-8", env=env, timeout=120)
    if r.returncode != 0:
        print("cannot run: l2_values.ts exited", r.returncode, (r.stderr or "")[-800:])
        sys.exit(2)
    return json.loads(r.stdout)


def drift(path, want):
    with open(path, encoding="utf-8") as f:
        have = json.load(f)
    if have == want:
        return []
    out = []
    for key in sorted(set(have) | set(want)):
        if have.get(key) != want.get(key):
            out.append(f"{key}: file has {json.dumps(have.get(key))}, service computes {json.dumps(want.get(key))}")
    return out


def decided_drift(path, want):
    with open(path, encoding="utf-8") as f:
        have = json.load(f)
    if have == want:
        return []
    return [f"decided claim {key}: file has {json.dumps(have.get(key))}, service computes {json.dumps(want.get(key))}"
            for key in sorted(set(have) | set(want)) if have.get(key) != want.get(key)]


def main():
    values = sys.argv[sys.argv.index("--values") + 1] if "--values" in sys.argv else VALUES
    want = service_values()
    decided = want.pop("decided")
    a1 = want.pop("a1")
    if "--write-decided" in sys.argv:
        for path, value in [(DECIDED, decided), (A1, a1)]:
            with open(path, "w", encoding="utf-8", newline="\n") as f:
                f.write(json.dumps(value, indent=1, ensure_ascii=False) + "\n")
            print("wrote", path, "from the service")
    problems = drift(values, want) + decided_drift(DECIDED, decided) + [p.replace("decided claim", "A1 library job", 1)
                                                                        for p in decided_drift(A1, a1)]
    for p in problems:
        print("DRIFT", p)
    ok = not problems
    if "--control" in sys.argv:
        with open(values, encoding="utf-8") as f:
            forged = json.load(f)
        forged["after"]["replace-flooring"][2] += 1
        fd, tmp = tempfile.mkstemp(suffix=".json", prefix="rw-l2-values-")
        with os.fdopen(fd, "w", encoding="utf-8") as f:
            json.dump(forged, f)
        try:
            caught = any(p.startswith("after:") for p in drift(tmp, want))
        finally:
            os.remove(tmp)
        print("control one changed drying value:", "caught" if caught else "NOT CAUGHT")
        with open(DECIDED, encoding="utf-8") as f:
            forged = json.load(f)
        forged["title"] = "Burst washing machine hose: laundry and lounge"
        fd, tmp = tempfile.mkstemp(suffix=".json", prefix="rw-l2-decided-")
        with os.fdopen(fd, "w", encoding="utf-8") as f:
            json.dump(forged, f)
        try:
            title_caught = any(p.startswith("decided claim title:") for p in decided_drift(tmp, decided))
        finally:
            os.remove(tmp)
        print("control decided claim with the old title:", "caught" if title_caught else "NOT CAUGHT")
        ok = ok and caught and title_caught
    print("L2 VALUES:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
