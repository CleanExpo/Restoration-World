"""L2 value drift check (L2 review round 3, note 7): the claim audit draws the zone states listed in
client/harness/l2_zone_values.json; this check fails when that file and the service's own reducer disagree, so a change
to the service's zones or outcomes cannot leave the audit passing on old values. It also fails when
client/harness/l2_decided_claim.json (the decided claim the UI audit and the reel's checks read) is not the service's
claim after dry-in-place, title included (Burst Hose R1), and when client/harness/a1_library_job.json (the library and
the largest library job card the UI audit lays out, A1) is not what the service sends.

tools/l2_values.ts replays ordinary commands through the service's scenario.ts with the service's tsx and prints the
zones on arrival and each option's drying progress; the file must equal that output exactly.

Usage: python tools/check_l2_values.py [--values FILE] [--control] [--write-decided]
  --control        also requires planted changes to be reported (UNI-3392). Each control is the normal run itself: a copy
                   of tools/ and the three files is made, one change is planted in the copy, and the copy's checker is
                   started with no arguments, as a person starts it; it must exit 1 and print the DRIFT line. Planted
                   this way: one changed drying value; the decided claim with a changed title; and the A1 library job
                   once per top-level key (a value changed, a value given another JSON type, a member removed, a null
                   member added, in turn) and once with a new top-level null member. Then every single change to the A1
                   library job is planted one at a time in the loaded file and goes through the same comparison call
                   as the normal run. Not covered: code that acts differently when the checkout sits in another folder.
  --write-decided  rewrites l2_decided_claim.json and a1_library_job.json from the service (the only way those files
                   change), then checks.
Exit 0 = match, 1 = drift (or control not caught), 2 = could not run.
"""
import itertools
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
# The three compared files, in the order their lines print, each with the words that start its lines.
PARTS = [("values", ""), ("decided", "decided claim "), ("a1", "A1 library job ")]
FILES = {"values": VALUES, "decided": DECIDED, "a1": A1}
# The kinds of single change, as the first word single_changes says for each.
KINDS = ["changed", "retyped", "removed", "added"]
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


def exact(value):
    """A value as text, for an exact comparison: Python calls 1, 1.0 and true equal, and JSON does not."""
    return "no such key" if value is ABSENT else json.dumps(value, sort_keys=True)


def problems(have, want):
    """The one comparison of the three files with the service: a line for each top-level key that differs. A key only
    one side has is a difference, whatever its value. main() calls this from one line only, for the files as they are
    and for every change planted in them."""
    out = []
    for part, name in PARTS:
        for key in sorted(set(have[part]) | set(want[part])):
            file_text, service_text = exact(have[part].get(key, ABSENT)), exact(want[part].get(key, ABSENT))
            if file_text != service_text:
                out.append(f"{name}{key}: file has {file_text}, service computes {service_text}")
    return out


def other_values(value):
    """Values to plant in place of a leaf, each with its kind: a different value ("changed"), and the same number as
    another JSON type where one exists ("retyped")."""
    if isinstance(value, bool):
        return [("changed", not value), ("retyped", int(value))]
    if isinstance(value, int):
        return [("changed", value + 1), ("retyped", float(value))] + ([("retyped", bool(value))] if value in (0, 1) else [])
    if isinstance(value, float):
        return [("changed", value + 1)]
    if isinstance(value, str):
        return [("changed", value + " (changed)")]
    return [("changed", 0)]


def single_changes(node, path=()):
    """Every single change to a JSON value, one at a time. Each change is made in place, its path and a word for it are
    yielded while it is in place, and it is undone before the next: every leaf changed (other_values), every member of
    every object and list removed, and a null member added to every object and list. A caller that stops at a change
    and closes the generator leaves that change in place."""
    if isinstance(node, dict):
        before = list(node.items())
        for key, value in before:
            yield from changes_at(node, key, value, path + (key,))
            del node[key]
            yield path + (key,), "removed"
            node.clear()
            node.update(before)
        added = "planted member"
        while added in node:
            added += " again"
        node[added] = None
        yield path + (added,), "added as null"
        del node[added]
    elif isinstance(node, list):
        for index in range(len(node)):
            value = node[index]
            yield from changes_at(node, index, value, path + (index,))
            del node[index]
            yield path + (index,), "removed"
            node.insert(index, value)
        node.append(None)
        yield path + (len(node) - 1,), "added as null"
        node.pop()


def changes_at(holder, key, value, path):
    if isinstance(value, (dict, list)):
        yield from single_changes(value, path)
        return
    for kind, other in other_values(value):
        holder[key] = other
        yield path, kind + " to " + json.dumps(other)
        holder[key] = value


def planted_run(name, plant):
    """A control as a person runs the check: a copy of tools/ and the three files, one change planted in the copy's
    `name` file, then the copy's checker started with no arguments. Returns its exit code and output lines."""
    root = tempfile.mkdtemp(prefix="rw-l2-control-")
    try:
        shutil.copytree(os.path.join(ROOT, "tools"), os.path.join(root, "tools"), ignore=shutil.ignore_patterns("__pycache__"))
        os.makedirs(os.path.join(root, "client", "harness"))
        for path in FILES.values():
            shutil.copyfile(path, os.path.join(root, "client", "harness", os.path.basename(path)))
        target = os.path.join(root, "client", "harness", os.path.basename(FILES[name]))
        data = load(target)
        plant(data)
        with open(target, "w", encoding="utf-8", newline="\n") as f:
            json.dump(data, f)
        r = subprocess.run([sys.executable, os.path.join(root, "tools", "check_l2_values.py")], capture_output=True,
                           text=True, encoding="utf-8", errors="replace", timeout=300)
        return r.returncode, (r.stdout or "").splitlines()
    finally:
        shutil.rmtree(root, ignore_errors=True)


def run_catches(name, plant, start):
    """True when the normal run on a copy with `plant` made in its `name` file exits 1, ends FAIL and prints a DRIFT
    line that starts with `start`."""
    code, lines = planted_run(name, plant)
    return code == 1 and lines[-1:] == ["L2 VALUES: FAIL"] and any(line.startswith("DRIFT " + start) for line in lines)


def plant_step(data, index):
    """Leaves the single change number `index` of `data` (in single_changes order) in place."""
    changes = single_changes(data)
    for _ in range(index + 1):
        next(changes)
    changes.close()


def a1_file_plants(a1):
    """The changes planted in copies of the A1 file: for each top-level key one single change under it, the kinds
    taken in turn (KINDS), then a new top-level null member. Each is (key the DRIFT line names, words, plant)."""
    steps = [(path[0], what.split(" ")[0]) for path, what in single_changes(json.loads(json.dumps(a1)))]
    picked = []
    for turn, key in enumerate(sorted(a1)):
        kinds = [kind for top, kind in steps if top == key]
        wanted = KINDS[turn % len(KINDS)]
        picked.append((key, wanted if wanted in kinds else kinds[0]))
    picked.append(steps[-1])
    return [(key, f"{key}: {kind}", lambda data, index=steps.index((key, kind)): plant_step(data, index))
            for key, kind in picked]


def main():
    values = sys.argv[sys.argv.index("--values") + 1] if "--values" in sys.argv else VALUES
    control = "--control" in sys.argv
    want = {"values": service_values()}
    want["decided"] = want["values"].pop("decided")
    want["a1"] = want["values"].pop("a1")
    if "--write-decided" in sys.argv:
        for path, value in [(DECIDED, want["decided"]), (A1, want["a1"])]:
            with open(path, "w", encoding="utf-8", newline="\n") as f:
                f.write(json.dumps(value, indent=1, ensure_ascii=False) + "\n")
            print("wrote", path, "from the service")
    have = {"values": load(values), "decided": load(DECIDED), "a1": load(A1)}
    a1_before = exact(have["a1"])
    found, planted, missed = None, 0, []
    # The files as they are first, then (--control) each single change to the A1 library job while it is in place.
    for path, what in itertools.chain([((), "")], single_changes(have["a1"]) if control else ()):
        lines = problems(have, want)
        if found is None:
            found = lines
            for p in found:
                print("DRIFT", p)
            continue
        planted += 1
        if not any(line.startswith(f"A1 library job {path[0]}:") for line in lines if line not in found):
            missed.append("/".join(str(step) for step in path) + " " + what)
    ok = not found
    if control:
        def nudge(data):
            data["after"]["replace-flooring"][2] += 1

        def old_title(data):
            data["title"] = "Burst washing machine hose: laundry and lounge"

        value_caught = run_catches("values", nudge, "after:")
        print("control one changed drying value:", "caught" if value_caught else "NOT CAUGHT")
        title_caught = run_catches("decided", old_title, "decided claim title:")
        print("control decided claim with the old title:", "caught" if title_caught else "NOT CAUGHT")
        copies = a1_file_plants(have["a1"])
        escaped = [words for key, words, plant in copies if not run_catches("a1", plant, f"A1 library job {key}:")]
        files_caught = len(copies) == len(have["a1"]) + 1 and not escaped
        print(f"control A1 library job, {len(copies)} changed copies of the file, each run as the normal check:",
              "all caught" if files_caught else f"NOT CAUGHT: {len(escaped)} of {len(copies)}: {'; '.join(escaped)}")
        a1_caught = planted > 0 and not missed
        print(f"control A1 library job, {planted} single changes planted one at a time:",
              "all caught" if a1_caught else f"NOT CAUGHT: {len(missed)} of {planted}, first: {(missed or ['none planted'])[0]}")
        undone = exact(have["a1"]) == a1_before
        if not undone:
            print("control left a planted change in place: NOT CAUGHT")
        ok = ok and value_caught and title_caught and files_caught and a1_caught and undone
    print("L2 VALUES:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
