"""L2 value drift check (L2 review round 3, note 7): the claim audit draws the zone states listed in
client/harness/l2_zone_values.json; this check fails when that file and the service's own reducer disagree, so a change
to the service's zones or outcomes cannot leave the audit passing on old values. It also fails when
client/harness/l2_decided_claim.json (the decided claim the UI audit and the reel's checks read) is not the service's
claim after dry-in-place, title included (Burst Hose R1), and when client/harness/a1_library_job.json (the library and
the largest library job card the UI audit lays out, A1) is not what the service sends.

tools/l2_values.ts replays ordinary commands through the service's scenario.ts with the service's tsx and prints the
zones on arrival and each option's drying progress; the file must equal that output exactly.

Usage: python tools/check_l2_values.py [--values FILE] [--control] [--write-decided]
  --control        also plants changes in the loaded files and requires the same comparison the normal run makes to
                   report each one: one changed drying value, the decided claim with a changed title, and every single
                   change to the A1 library job (each value changed, each value given another JSON type, each member
                   removed, a null member added to each object and list), one at a time (UNI-3392).
  --write-decided  rewrites l2_decided_claim.json and a1_library_job.json from the service (the only way those files
                   change), then checks.
Exit 0 = match, 1 = drift (or control not caught), 2 = could not run.
"""
import json
import os
import subprocess
import sys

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
    one side has is a difference, whatever its value. The normal run and every control call this with the same two
    arguments, so a control cannot pass on a comparison the normal run does not make."""
    out = []
    for part, name in PARTS:
        for key in sorted(set(have[part]) | set(want[part])):
            file_text, service_text = exact(have[part].get(key, ABSENT)), exact(want[part].get(key, ABSENT))
            if file_text != service_text:
                out.append(f"{name}{key}: file has {file_text}, service computes {service_text}")
    return out


def other_values(value):
    """Values to plant in place of a leaf: a different value, and the same number as another JSON type where one exists."""
    if isinstance(value, bool):
        return [not value, int(value)]
    if isinstance(value, int):
        return [value + 1, float(value)] + ([bool(value)] if value in (0, 1) else [])
    if isinstance(value, float):
        return [value + 1]
    if isinstance(value, str):
        return [value + " (changed)"]
    return [0]


def single_changes(node, path=()):
    """Every single change to a JSON value, one at a time. Each change is made in place, its path and a word for it are
    yielded while it is in place, and it is undone before the next: every leaf changed (other_values), every member of
    every object and list removed, and a null member added to every object and list."""
    if isinstance(node, dict):
        before = list(node.items())
        for key, value in before:
            yield from changes_at(node, key, value, path + (key,))
            del node[key]
            yield path + (key,), "removed"
            node.clear()
            node.update(before)
        added = "planted member"
        assert added not in node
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
    for other in other_values(value):
        holder[key] = other
        yield path, "changed to " + json.dumps(other)
        holder[key] = value


def main():
    values = sys.argv[sys.argv.index("--values") + 1] if "--values" in sys.argv else VALUES
    want = {"values": service_values()}
    want["decided"] = want["values"].pop("decided")
    want["a1"] = want["values"].pop("a1")
    if "--write-decided" in sys.argv:
        for path, value in [(DECIDED, want["decided"]), (A1, want["a1"])]:
            with open(path, "w", encoding="utf-8", newline="\n") as f:
                f.write(json.dumps(value, indent=1, ensure_ascii=False) + "\n")
            print("wrote", path, "from the service")
    have = {"values": load(values), "decided": load(DECIDED), "a1": load(A1)}
    found = problems(have, want)
    for p in found:
        print("DRIFT", p)
    ok = not found
    if "--control" in sys.argv:
        def caught(start):
            """True when the comparison, run again with a change planted in `have`, reports a new line that starts so."""
            return any(line.startswith(start) for line in problems(have, want) if line not in found)

        row = have["values"]["after"]["replace-flooring"]
        row[2] += 1
        value_caught = caught("after:")
        row[2] -= 1
        print("control one changed drying value:", "caught" if value_caught else "NOT CAUGHT")
        title = have["decided"]["title"]
        have["decided"]["title"] = "Burst washing machine hose: laundry and lounge"
        title_caught = caught("decided claim title:")
        have["decided"]["title"] = title
        print("control decided claim with the old title:", "caught" if title_caught else "NOT CAUGHT")
        planted, missed = 0, []
        for path, what in single_changes(have["a1"]):
            planted += 1
            if not caught(f"A1 library job {path[0]}:"):
                missed.append("/".join(str(step) for step in path) + " " + what)
        a1_caught = planted > 0 and not missed
        print(f"control A1 library job, {planted} single changes planted one at a time:",
              "all caught" if a1_caught else f"NOT CAUGHT: {len(missed)} of {planted}, first: {(missed or ['none planted'])[0]}")
        undone = problems(have, want) == found
        if not undone:
            print("control left a planted change in place: NOT CAUGHT")
        ok = ok and value_caught and title_caught and a1_caught and undone
    print("L2 VALUES:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
