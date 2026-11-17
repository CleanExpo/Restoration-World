"""L2 value drift check (L2 review round 3, note 7): the claim audit draws the zone states listed in
client/harness/l2_zone_values.json; this check fails when that file and the service's own reducer disagree, so a change
to the service's zones or outcomes cannot leave the audit passing on old values. It also fails when
client/harness/l2_decided_claim.json (the decided claim the UI audit and the reel's checks read) is not the service's
claim after dry-in-place, title included (Burst Hose R1), and when client/harness/a1_library_job.json (the library and
the largest library job card the UI audit lays out, A1) is not what the service sends.

tools/l2_values.ts replays ordinary commands through the service's scenario.ts with the service's tsx and prints the
zones on arrival and each option's drying progress; the zone values file must equal that output exactly.

The decided claim and A1 files are only ever written by written() (--write-decided), so they are checked as text: the
file's text must be the text written() makes for the service's value, byte for byte (UNI-3392, review round 3). No code
of ours reads either side into values before the one comparison in text_drift, so there is no comparison to weaken.
Named limit: a checker rewritten to tidy both sides before that line. A reviewer reads the line.

Usage: python tools/check_l2_values.py [--values FILE] [--control] [--write-decided]
  --control        also runs the normal check, as a person starts it (no arguments), on copies of tools/ and the three
                   files. The copies keep the files' bytes. An unchanged copy must pass; each copy with one planted
                   change must exit 1 with the DRIFT line for that file. Planted: one changed drying value; the decided
                   claim with an old title; and in the A1 file one changed value, two list members swapped, one space
                   added, Windows line endings, the last newline removed, and one letter's case changed.
  --write-decided  rewrites l2_decided_claim.json, a1_library_job.json and investigation_jobs.json (UNI-3411) from the service (the only way those files
                   change), then checks.
Exit 0 = match, 1 = drift (or control not caught), 2 = could not run.
"""
import json
import os
import shutil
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
INVESTIGATION = os.path.join(ROOT, "client", "harness", "investigation_jobs.json")
FILES = {"values": VALUES, "decided": DECIDED, "a1": A1, "investigation": INVESTIGATION}
OLD_TITLE = "Burst washing machine hose: laundry and lounge"
ABSENT = object()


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


def load(path):
    with open(path, encoding="utf-8") as f:
        return json.load(f)


def read_text(path):
    """A file's text exactly as stored: no line-ending translation."""
    with open(path, encoding="utf-8", newline="") as f:
        return f.read()


def written(value):
    """The one text the decided claim and A1 files may hold: what --write-decided writes for the service's value."""
    return json.dumps(value, indent=1, ensure_ascii=False) + "\n"


def exact(value):
    """A value as text, for an exact comparison: Python calls 1, 1.0 and true equal, and JSON does not."""
    return "no such key" if value is ABSENT else json.dumps(value, sort_keys=True)


def value_drift(have, want):
    """The zone values file against the service: a line for each top-level key that differs. A key only one side has
    is a difference, whatever its value."""
    out = []
    for key in sorted(set(have) | set(want)):
        file_text, service_text = exact(have.get(key, ABSENT)), exact(want.get(key, ABSENT))
        if file_text != service_text:
            out.append(f"{key}: file has {file_text}, service computes {service_text}")
    return out


def text_drift(name, path, value):
    """The decided claim or A1 file against the service, as text. The one comparison is the line below."""
    have, want = read_text(path), written(value)
    if have == want:
        return []
    have_lines, want_lines = have.split("\n"), want.split("\n")
    line = next((i for i in range(min(len(have_lines), len(want_lines))) if have_lines[i] != want_lines[i]),
                min(len(have_lines), len(want_lines))) + 1
    return [f"{name}: the file's text is not the text written for the service's value (first difference on line {line})"]


def first_list_swapped(node):
    """Swaps the first two different members of the first list that has them. True when it swapped."""
    if isinstance(node, list):
        for i in range(len(node) - 1):
            if exact(node[i]) != exact(node[i + 1]):
                node[i], node[i + 1] = node[i + 1], node[i]
                return True
    items = node.values() if isinstance(node, dict) else node if isinstance(node, list) else []
    return any(first_list_swapped(v) for v in items)


def by_value(change):
    """A text plant made by changing the parsed value and writing it with written()."""
    def plant(text):
        data = json.loads(text)
        change(data)
        return written(data)
    return plant


def nudge(data):
    data["after"]["replace-flooring"][2] += 1


def old_title(data):
    data["title"] = OLD_TITLE


def label_changed(data):
    data["library"]["families"][0]["label"] += " (changed)"


def score_nudged(data):
    data["shape"][1]["investigation"]["score"] += 1


def label_case(data):
    label = data["library"]["families"][0]["label"]
    data["library"]["families"][0]["label"] = label[0].swapcase() + label[1:]


# (control line, file, plant as text in -> text out, the DRIFT line it must cause). The first is the unchanged copy.
PLANTS = [
    ("unchanged copy", "a1", lambda text: text, None),
    ("one changed drying value", "values", by_value(nudge), "DRIFT after:"),
    ("decided claim with the old title", "decided", by_value(old_title), "DRIFT decided claim:"),
    ("A1 library job, one value changed", "a1", by_value(label_changed), "DRIFT A1 library job:"),
    ("A1 library job, two list members swapped", "a1", by_value(first_list_swapped), "DRIFT A1 library job:"),
    ("A1 library job, one space added", "a1", lambda text: text.replace("\n", " \n", 1), "DRIFT A1 library job:"),
    ("A1 library job, Windows line endings", "a1", lambda text: text.replace("\n", "\r\n"), "DRIFT A1 library job:"),
    ("A1 library job, last newline removed", "a1", lambda text: text[:-1], "DRIFT A1 library job:"),
    ("A1 library job, one letter's case changed", "a1", by_value(label_case), "DRIFT A1 library job:"),
    ("investigation jobs, one score changed", "investigation", by_value(score_nudged), "DRIFT investigation jobs:"),
    ("investigation jobs, Windows line endings", "investigation", lambda text: text.replace("\n", "\r\n"), "DRIFT investigation jobs:"),
]


def planted_run(name, plant):
    """The normal check as a person runs it, on a copy of tools/ and the three files with `plant` applied to the copy's
    `name` file. Returns its exit code, output lines, and whether the plant changed the file's text."""
    root = tempfile.mkdtemp(prefix="rw-l2-control-")
    try:
        shutil.copytree(os.path.join(ROOT, "tools"), os.path.join(root, "tools"), ignore=shutil.ignore_patterns("__pycache__"))
        os.makedirs(os.path.join(root, "client", "harness"))
        for path in FILES.values():
            shutil.copyfile(path, os.path.join(root, "client", "harness", os.path.basename(path)))
        target = os.path.join(root, "client", "harness", os.path.basename(FILES[name]))
        text = read_text(target)
        with open(target, "w", encoding="utf-8", newline="") as f:
            f.write(plant(text))
        changed = read_text(target) != text
        r = subprocess.run([sys.executable, os.path.join(root, "tools", "check_l2_values.py")], capture_output=True,
                           text=True, encoding="utf-8", errors="replace", timeout=300)
        return r.returncode, (r.stdout or "").splitlines(), changed
    finally:
        shutil.rmtree(root, ignore_errors=True)


def control_line(label, name, plant, drift):
    code, lines, changed = planted_run(name, plant)
    if drift is None:
        ok = code == 0 and lines[-1:] == ["L2 VALUES: PASS"] and not any(line.startswith("DRIFT") for line in lines)
        return f"control {label}: " + ("passes" if ok else "DOES NOT PASS"), ok
    ok = changed and code == 1 and lines[-1:] == ["L2 VALUES: FAIL"] and any(line.startswith(drift) for line in lines)
    return f"control {label}: " + ("caught" if ok else "NOT CAUGHT"), ok


def main():
    values = sys.argv[sys.argv.index("--values") + 1] if "--values" in sys.argv else VALUES
    want = service_values()
    decided, a1, investigation = want.pop("decided"), want.pop("a1"), want.pop("investigation")
    if "--write-decided" in sys.argv:
        for path, value in [(DECIDED, decided), (A1, a1), (INVESTIGATION, investigation)]:
            with open(path, "w", encoding="utf-8", newline="") as f:
                f.write(written(value))
            print("wrote", path, "from the service")
    drift = value_drift(load(values), want) + text_drift("decided claim", DECIDED, decided) + text_drift("A1 library job", A1, a1) + \
        text_drift("investigation jobs", INVESTIGATION, investigation)
    for line in drift:
        print("DRIFT", line)
    ok = not drift
    if "--control" in sys.argv:
        for label, name, plant, expect in PLANTS:
            line, caught = control_line(label, name, plant, expect)
            print(line)
            ok = ok and caught
    print("L2 VALUES:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
