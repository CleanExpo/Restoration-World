"""P3-A criteria runner: python tools/p3a_check.py ac1|ac1b|ac2|uid (slice S2, drying step and gear)
                                                  ac7|ac8|ac9|k3|k4t (slice S3, tax engine)

For one criterion it (1) runs the clean gdUnit suites, which must exit 0 with the expected test count, then for each
planted mutant (2) copies the client folder to a temporary folder, edits one source file IN THE COPY, runs the same
suites on the copy and requires the run to FAIL ON AN ASSERTION (failures >= 1, errors 0, no script error / parse error
text, no hang), (3) deletes the copy and (4) checks the real file is unchanged (sha256). The real files are only read,
never written, so a run that is stopped or killed at any moment cannot leave a planted fault behind; at worst it leaves
a temporary copy, which the next run deletes. Exit 0 only if every step held. Every step prints its exit code.

ac2 also runs `tools/p3a_gen_goldens.mjs --check` first: the checked-in golden file must equal what the TypeScript at the
pinned commit gives now (reads git objects of rw-physics, never its working tree).

uid runs no suite: it reads git's index and requires a tracked .gd.uid beside every tracked .gd in the Godot project
folders, with a planted-list control.

k4t also scans client/economy and client/physics for is_valid_int( and is_valid_float( (zero allowed: both accept a
leading sign, so a format check built on them is not a full match; text_format.gd digits() owns digit formats) and
proves the scan can fail on a planted file.

The economy save (S1) criteria, and the 1,000-year soak that needs S1, come with that slice (UNI-3393).
"""
import hashlib
import os
import re
import shutil
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLIENT = os.path.join(ROOT, "client")
GODOT = shutil.which("godot_console") or os.path.join(os.environ.get("USERPROFILE", ""), "AppData", "Local", "Microsoft",
                                                      "WinGet", "Links", "godot_console.exe")
NODE_DIR = next((d for d in ("C:/Program Files/nodejs", "C:/nvm/nodejs") if os.path.isfile(os.path.join(d, "node.exe"))),
                "C:/Program Files/nodejs")
GIT = shutil.which("git") or "C:/Program Files/Git/cmd/git.exe"
RW_PHYSICS = os.environ.get("RW_PHYSICS_REPO", "D:/Restoration World/rw-physics")
RUN_TIMEOUT = 300

RESOLVER = "client/economy/gear_resolver.gd"
PHYSICS = "client/physics/rw_physics.gd"
TAX = "client/economy/tax_engine.gd"
TAX_RULES = "client/economy/tax_rules.gd"
TAX_DATES = "client/economy/tax_dates.gd"
TAX_JSON = "client/economy/tax_rules.json"
PLANTED_VALID_INT = "tools/fixtures/p3a/planted_valid_int.gd"
FULL_MATCH_DIRS = ["client/economy", "client/physics"]
UID_DIRS = ["client/economy", "client/physics", "client/tests"]

# name, file, exact text to replace (must occur once), replacement
CRITERIA = {
    "ac1": {
        "suites": ["test_p3a_gear_sweep.gd"],
        "min_tests": 7,
        "mutants": [
            ("delete_G3", RESOLVER,
             "var guarded := _guard(air_tc, air_rh, h0, h_max, materials)",
             'var guarded := {"ok": true, "heat": h0, "steps": 0}'),
            ("invert_G3_comparison", RESOLVER, "if rh_s > r[1]:", "if rh_s < r[1]:"),
            # the 08ea9c5 shape (Codex review 1, P1): an input refusal made outside _result() drops two G8 keys
            ("input_refusal_skips_the_result_builder", RESOLVER,
             '\treturn _result("guard_refused", null, null, 0, {"refused": {"input": input, "reason": reason, "value": value}})',
             '\treturn {"ok": false, "outcome": "guard_refused", "refused": {"input": input, "reason": reason, "value": value},'
             ' "guard_steps": 0}'),
        ],
    },
    "ac1b": {
        "suites": ["test_p3a_gear_effect.gd"],
        "min_tests": 7,
        "mutants": [
            ("constant_resolver", RESOLVER,
             '"conditions": {"airTC": air_tc, "airRh": air_rh, "surfaceTC": air_tc + h0, "airflow": airflow}}',
             '"conditions": {"airTC": air_tc, "airRh": 0.5, "surfaceTC": air_tc + h0, "airflow": 1.0}}'),
            ("mover_adds_summed_as_max", RESOLVER,
             "sum += float(int(movers[kind])) * add",
             "sum = maxf(sum, float(int(movers[kind])) * add)"),
            ("G2_first_placed_not_lowest", RESOLVER,
             "lowest = minf(lowest, DEHUMIDIFIER_AIR_RH[tier])",
             "lowest = DEHUMIDIFIER_AIR_RH[tier] if lowest == INF else lowest"),
            ("G2_weather_cap_removed", RESOLVER,
             "air_rh = minf(weather, lowest)",
             "air_rh = lowest if tiers.size() > 0 else weather"),
        ],
    },
    "ac2": {
        "suites": ["test_p3a_gear_ranges.gd", "test_p3a_dry_step_goldens.gd"],
        "min_tests": 7,
        "mutants": [
            ("gear_value_out_of_range", RESOLVER, '"desiccant": 0.25', '"desiccant": 1.25'),
            ("drifted_rhS_bound", PHYSICS, "const RHS_TIMBER_MAX := TIMBER_MAX_RH", "const RHS_TIMBER_MAX := 0.985"),
            ("changed_drying_constant", PHYSICS, "const TIMBER_KC := 9e-5", "const TIMBER_KC := 9.9e-5"),
        ],
    },
    "ac7": {
        "suites": ["test_p3a_tax_rules.gd"],
        "min_tests": 15,
        "mutants": [
            ("stale_check_disabled", TAX_RULES, '> int(rules["stale_after_days"])', "> 99999"),
            ("T2_threshold_off_by_one", TAX, 'if sum >= int(p["gst_threshold_cents"]):', 'if sum > int(p["gst_threshold_cents"]):'),
            ("T3_unlodged_bas_ignored", TAX,
             'var met: bool = b != null and b["lodged"] != NONE and (b["paid"] != NONE or owing <= 0)', "var met: bool = true"),
            ("T4_unpaid_withholding_ignored", TAX, 'if r["wh"] <= 0 or r["wp"] != NONE:', "if true:"),
            ("T6_lapsed_registration_ignored", TAX,
             'return v["until"] != NONE and v["until"] >= today and v["ctp"] and', 'return v["until"] != NONE and v["ctp"] and'),
            ("T1_abn_not_required", TAX, 'return _bad(null, "no ABN recorded")', "pass"),
            ("T8_figure_mismatch_ignored", TAX, 'if int(b["fig"][k]) != f[k]:', "if false:"),
            ("rule_file_T7_marked_law", TAX_JSON,
             '"kind": "game_rule",\n\t\t\t"source_url": null,\n\t\t\t"fetched_on": "2026-10-23",\n\t\t\t"source_text": "Game rule, not law.',
             '"kind": "law",\n\t\t\t"source_url": "https://www.nsw.gov.au/driving-boating-and-transport/vehicle-registration",\n'
             '\t\t\t"fetched_on": "2026-10-23",\n\t\t\t"source_text": "Game rule, not law.'),
            ("rule_file_T1_source_blank", TAX_JSON,
             '"source_url": "https://www.ato.gov.au/businesses-and-organisations/gst-excise-and-indirect-taxes/gst/registering-for-gst",\n'
             '\t\t\t"fetched_on": "2026-10-23",\n\t\t\t"source_text": "you need',
             '"source_url": "",\n\t\t\t"fetched_on": "2026-10-23",\n\t\t\t"source_text": "you need'),
            ("rule_file_T3_fetched_on_old", TAX_JSON,
             '"fetched_on": "2026-10-23",\n\t\t\t"source_text": "quarterly if GST',
             '"fetched_on": "2026-02-01",\n\t\t\t"source_text": "quarterly if GST'),
        ],
    },
    "ac8": {
        "suites": ["test_p3a_tax_gate.gd"],
        "min_tests": 9,
        "mutants": [
            ("gate_names_no_codes", TAX, 'msg = "Blocked by %s. %s" % [", ".join(failing), rs["label"]]',
             'msg = "Blocked. %s" % rs["label"]'),
            ("gate_ignores_T3_for_hire", TAX, 'if not (action in rec["blocks"]):',
             'if not (action in rec["blocks"]) or (c == "T3" and action == "hire"):'),
            ("vehicle_purchase_not_gated", TAX, 'if not (action in rec["blocks"]):',
             'if not (action in rec["blocks"]) or action == "buy_vehicle":'),
            ("engine_error_fails_open", TAX, 'return {"ok": false, "allowed": false, "outcome": "engine_error", "failing": [], "message": err["message"],',
             'return {"ok": false, "allowed": true, "outcome": "engine_error", "failing": [], "message": err["message"],'),
        ],
    },
    "ac9": {
        "suites": ["test_p3a_tax_super.gd"],
        "min_tests": 12,
        "mutants": [
            ("super_deadline_off_by_one", TAX_JSON, '"super_business_days": 7,', '"super_business_days": 8,'),
            ("weekend_counted_as_business_day", TAX_DATES, "return weekday(days) < 5", "return true"),
            ("late_paid_super_passes", TAX,
             'var late: bool = (r["sr"] == NONE and today > deadline) or (r["sr"] != NONE and r["sr"] > deadline)',
             'var late: bool = (r["sr"] == NONE and today > deadline)'),
            ("super_rate_wrong", TAX_JSON, '{"from": "2025-07-01", "to": "2026-06-30", "rate_bp": 1200,',
             '{"from": "2025-07-01", "to": "2026-06-30", "rate_bp": 1150,'),
            ("super_rate_1150_row_changed", TAX_JSON, '{"from": "2024-07-01", "to": "2025-06-30", "rate_bp": 1150,',
             '{"from": "2024-07-01", "to": "2025-06-30", "rate_bp": 1200,'),
            ("super_rate_boundary_shifted_a_day", TAX, 'if day >= _Dates.parse(row["from"]) and', 'if day > _Dates.parse(row["from"]) and'),
            ("super_rate_before_first_row_guessed", TAX,
             'return {"ok": false, "code": SUPER_NO_ROW, "message": "no super guarantee rate row covers %s" % _Dates.format(day)}',
             'return {"ok": true, "bp": int(table[table.size() - 1]["rate_bp"])}'),
        ],
    },
    "k3": {
        "suites": ["test_p3a_k3_start_date.gd"],
        "min_tests": 8,
        "mutants": [
            ("payday_start_check_removed", TAX, 'if payday_from != _Dates.BAD and r["d"] < payday_from:', "if false:"),
            ("payday_start_boundary_shifted_a_day", TAX, 'if payday_from != _Dates.BAD and r["d"] < payday_from:',
             'if payday_from != _Dates.BAD and r["d"] <= payday_from:'),
            ("applies_from_not_required", TAX_RULES, 'if not r.has("applies_from"):', "if false:"),
            ("rule_file_T5_applies_from_null", TAX_JSON, '"applies_from": "2026-07-01",', '"applies_from": null,'),
        ],
    },
    "k4t": {
        "suites": ["test_p3a_tax_guards.gd"],
        "min_tests": 4,
        "full_match": True,
        "mutants": [
            # the round 1 behaviour: the vehicle check only runs when some rule blocks the action
            ("vehicle_check_behind_the_blocks_list", TAX,
             'if action == "assign_vehicle" and not (ev["per_vehicle"] as Dictionary).has(vid):',
             'if action == "assign_vehicle" and not (ev["per_vehicle"] as Dictionary).has(vid) '
             'and (rs["rules"] as Array).any(func(x): return action in x["blocks"]):'),
            # the round 2 shape: a sign passes an is_valid_int check
            ("abn_check_uses_is_valid_int", TAX, 'if not _Text.digits(abn, int(p["abn_digits"])) or w["abn_on"] == NONE:',
             'if typeof(abn) != TYPE_STRING or (abn as String).length() != int(p["abn_digits"]) '
             'or not (abn as String).is_valid_int() or w["abn_on"] == NONE:'),
            ("date_parts_use_is_valid_int", TAX_DATES,
             "if not (_Text.digits(ys, 4) and _Text.digits(ms, 2) and _Text.digits(ds, 2)):",
             "if not (ys.is_valid_int() and ms.is_valid_int() and ds.is_valid_int()):"),
        ],
    },
    "uid": {"suites": [], "min_tests": 0, "mutants": []},
}

ANSI = re.compile(r"\x1b\[[0-9;?]*[A-Za-z]")
SCRIPT_ERROR = re.compile(r"SCRIPT ERROR|Parse Error|Invalid call|Invalid access|Invalid get|Invalid set|Cannot call|"
                          r"Stack overflow|Identifier .* not declared|Cannot infer|Parser Error|ERROR: ")
SUMMARY = re.compile(r"Overall Summary:\s*(\d+) test cases \| (\d+) errors \| (\d+) failures")


def kill_tree(proc):
    subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)


def run_gdunit(suites, project=CLIENT):
    """Run the suites in the Godot project folder `project`; returns dict(code, text, timed_out, tests, errors, failures)."""
    cmd = [GODOT, "--headless", "--path", project, "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd", "--ignoreHeadlessMode"]
    for s in suites:
        cmd += ["-a", "res://tests/" + s]
    env = dict(os.environ)
    env.pop("P3A_WRITE_ADJUSTED", None)  # a clean run compares the committed list, it never rewrites it
    proc = subprocess.Popen(cmd, cwd=ROOT, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True,
                            encoding="utf-8", errors="replace")
    timed_out = False
    try:
        out, _ = proc.communicate(timeout=RUN_TIMEOUT)
    except subprocess.TimeoutExpired:
        timed_out = True
        kill_tree(proc)
        out, _ = proc.communicate()
    text = ANSI.sub("", out or "")
    m = SUMMARY.search(text)
    tests, errors, failures = (int(m.group(1)), int(m.group(2)), int(m.group(3))) if m else (0, -1, -1)
    return {"code": proc.returncode, "text": text, "timed_out": timed_out, "tests": tests, "errors": errors, "failures": failures}


def excerpt(text, limit=7):
    lines = [ln.strip() for ln in text.splitlines()]
    out = []
    for i, ln in enumerate(lines):
        if ln.endswith("FAILED") or " FAILED " in ln + " ":
            if "Statistics" in ln or "Overall" in ln:
                continue
            out.append(ln[:200])
            for nxt in lines[i + 1:i + 6]:
                if nxt and nxt != "Report:":
                    out.append("  " + nxt[:200])
            break
    return out[:limit]


def sha(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def step(label, ok, detail):
    print(f"[{'ok' if ok else 'FAIL'}] {label}: {detail}", flush=True)
    return ok


def clean_run(label, spec):
    r = run_gdunit(spec["suites"])
    ok = (r["code"] == 0 and not r["timed_out"] and r["errors"] == 0 and r["failures"] == 0 and r["tests"] >= spec["min_tests"]
          and not SCRIPT_ERROR.search(r["text"]))
    step(label, ok, f"exit {r['code']}, {r['tests']} tests, {r['errors']} errors, {r['failures']} failures"
         + (", TIMED OUT" if r["timed_out"] else ""))
    if not ok:
        for ln in excerpt(r["text"]) or r["text"].splitlines()[-12:]:
            print("    " + ln)
    return ok


COPIES = "p3a-mutant-copies"


def copies_root():
    """The folder that holds the fault copies: under the user's temp folder, never inside the repository. donectl runs
    recipes with a stripped environment, so TEMP may be missing; tempfile would then fall back to the current folder,
    which is the repository, so the fallbacks here are named instead."""
    local = os.environ.get("LOCALAPPDATA") or os.path.join(os.path.expanduser("~"), "AppData", "Local")
    base = next((d for d in (os.environ.get("TEMP"), os.environ.get("TMP"), os.path.join(local, "Temp")) if d and os.path.isdir(d)),
                os.path.join(local, "Temp"))
    root = outside_repo(os.path.join(os.path.abspath(base), COPIES))
    os.makedirs(root, exist_ok=True)
    return outside_repo(root)  # again, now that every part of the path exists and its links can be followed


def _real(path):
    return os.path.normcase(os.path.realpath(path))


def _within(path, top):
    """True when the real location of path (links and junctions followed) is top or inside it."""
    p, t = _real(path), _real(top)
    try:
        return os.path.commonpath([p, t]) == t
    except ValueError:  # different drives
        return False


def outside_repo(path):
    """The one rule for where the fault runner may create, write or delete: the REAL location of the path, with links
    and junctions followed, must not be the repository or inside it. A text comparison is not enough: a temp folder
    that is a link into the repository passes one (Codex review of 7187ae5). Every copy operation calls this."""
    if _within(path, ROOT):
        raise SystemExit(f"refusing to write inside the repository: {path} is really {os.path.realpath(path)}")
    return path


def pid_alive(pid):
    if os.name != "nt":
        try:
            os.kill(pid, 0)
            return True
        except OSError:
            return False
    import ctypes
    k = ctypes.windll.kernel32
    h = k.OpenProcess(0x1000, False, pid)  # PROCESS_QUERY_LIMITED_INFORMATION
    if not h:
        return False
    code = ctypes.c_ulong()
    k.GetExitCodeProcess(h, ctypes.byref(code))
    k.CloseHandle(h)
    return code.value == 259  # STILL_ACTIVE


def sweep_copies():
    """Delete fault copies left by runs that are no longer alive (a stopped run cannot delete its own copy). A copy is
    named <runner pid>-<random>; the copy of a run that is still going is kept."""
    root = copies_root()
    for name in os.listdir(root):
        pid = name.split("-", 1)[0]
        full = os.path.join(root, name)
        if not (pid.isdigit() and int(pid) != os.getpid() and not pid_alive(int(pid))):
            continue
        # delete only a real folder that sits directly in the copies folder: never a link or junction, which could
        # point anywhere, and never anything whose real location is in the repository
        if os.path.dirname(_real(full)) != _real(root) or _within(full, ROOT):
            print(f"[note] left {full} alone: it is a link or resolves elsewhere ({os.path.realpath(full)})", flush=True)
            continue
        shutil.rmtree(full, ignore_errors=True)


def make_copy():
    """A fresh copy of the client folder as <copy>/client, laid out like ROOT so a file keeps its relative path."""
    copy = outside_repo(os.path.join(copies_root(), f"{os.getpid()}-{os.urandom(4).hex()}"))
    shutil.copytree(CLIENT, os.path.join(copy, "client"), ignore=shutil.ignore_patterns("reports"))
    outside_repo(os.path.join(copy, "client"))
    return copy


def mutant_run(name, rel, old, new, spec, check_copy=None):
    """Plant one fault in a temporary copy and require the suites, run on the copy, to fail on an assertion. The real
    file is read, never written. check_copy(path of the planted file in the copy) -> bool is an extra check that must
    hold too (p3a_s1_check.py ac5 uses it to require its scan to flag the fault)."""
    path = os.path.join(ROOT, rel)
    if not rel.startswith("client/"):
        return step(f"mutant {name}", False, f"{rel} is outside client/, the folder that is copied")
    with open(path, "rb") as f:
        original = f.read()
    before = hashlib.sha256(original).hexdigest()
    src = original.decode("utf-8")
    if src.count(old) != 1:
        return step(f"mutant {name}", False, f"target text occurs {src.count(old)} times in {rel}, need exactly 1")
    ok = False
    copy = make_copy()
    try:
        planted = outside_repo(os.path.join(copy, rel))
        if not _within(planted, copy):
            raise SystemExit(f"refusing to plant outside the copy: {planted} is really {os.path.realpath(planted)}")
        with open(planted, "wb") as f:
            f.write(src.replace(old, new).encode("utf-8"))
        extra = check_copy(planted) if check_copy else True
        r = run_gdunit(spec["suites"], os.path.join(copy, "client"))
        script_err = SCRIPT_ERROR.search(r["text"])
        on_assertion = (r["code"] != 0 and not r["timed_out"] and r["failures"] >= 1 and r["errors"] == 0 and not script_err)
        why = "FAILED ON AN ASSERTION" if on_assertion else (
            "TIMED OUT (hang)" if r["timed_out"] else
            "script/parse error text in output" if script_err else
            "did not fail" if r["code"] == 0 else "failed, but not on an assertion (errors=%s)" % r["errors"])
        ok = step(f"mutant {name} ({rel})", on_assertion,
                  f"exit {r['code']}, {r['tests']} tests, {r['errors']} errors, {r['failures']} failures: {why}")
        for ln in excerpt(r["text"]):
            print("    " + ln)
        ok = ok and extra
    finally:
        shutil.rmtree(copy, ignore_errors=True)
    untouched = sha(path) == before
    return step(f"real {rel} unchanged", untouched, f"sha256 {'identical' if untouched else 'DIFFERS'} ({before[:12]})") and ok


VALID_NUMBER_CALL = re.compile(r"\.is_valid_(int|float)\s*\(")


def gd_sources(rel_dirs):
    out = []
    for rel in rel_dirs:
        for base, _dirs, files in os.walk(os.path.join(ROOT, rel)):
            out += [os.path.join(base, f) for f in sorted(files) if f.endswith(".gd")]
    return out


def scan_valid_number(paths):
    """Lines that call is_valid_int( or is_valid_float( outside a comment. Both accept a leading sign (and the float one
    more forms), so a format check built on them is not a full match. Formats go through text_format.gd digits()."""
    found = []
    for path in paths:
        with open(path, encoding="utf-8", errors="replace") as f:
            for n, line in enumerate(f.read().split("\n"), 1):
                if VALID_NUMBER_CALL.search(line.split("#", 1)[0]):
                    found.append(f"{os.path.relpath(path, ROOT).replace(os.sep, '/')}:{n}: {line.strip()[:120]}")
    return found


def full_match_checks():
    paths = gd_sources(FULL_MATCH_DIRS)
    real = scan_valid_number(paths)
    ok = step("scan of client/economy and client/physics finds no is_valid_int( or is_valid_float(", bool(paths) and not real,
              f"{len(paths)} files scanned, {len(real)} call(s)")
    for ln in real:
        print("    " + ln)
    control = scan_valid_number([os.path.join(ROOT, PLANTED_VALID_INT)])
    ok = step("planted file control: the scan flags both calls", len(control) >= 2,
              f"{len(control)} call(s) in {PLANTED_VALID_INT}") and ok
    for ln in control[:2]:
        print("    " + ln)
    return ok


def uid_problems(tracked):
    """Tracked .gd files with no tracked .gd.uid beside them."""
    have = set(tracked)
    return [p for p in tracked if p.endswith(".gd") and p + ".uid" not in have]


def uid_checks():
    p = subprocess.run([GIT, "-C", ROOT, "ls-files", "--"] + UID_DIRS, capture_output=True, text=True, encoding="utf-8")
    if p.returncode != 0:
        return step("tracked files read from git's index", False, f"git exit {p.returncode}: {p.stderr.strip()[:120]}")
    tracked = [ln for ln in p.stdout.split("\n") if ln]
    scripts = [t for t in tracked if t.endswith(".gd")]
    missing = uid_problems(tracked)
    ok = step("every tracked .gd in the Godot project folders has a tracked .gd.uid", bool(scripts) and not missing,
              f"{len(scripts)} scripts in {', '.join(UID_DIRS)}, {len(missing)} without a uid")
    for ln in missing:
        print("    " + ln)
    uids = [t for t in tracked if t.endswith(".gd.uid")]
    if not uids:
        return step("planted control: a list with one uid taken out is flagged", False, "no uid file is tracked, nothing to take out")
    planted = [t for t in tracked if t != uids[0]]
    control = uid_problems(planted)
    return step("planted control: a list with one uid taken out is flagged", control == [uids[0][:-4]],
                f"took out {uids[0]}, flagged {control}") and ok


def generator_check():
    tsx = os.path.join(RW_PHYSICS, "apps", "web", "node_modules", "tsx", "dist", "cli.mjs")
    node = shutil.which("node") or os.path.join(NODE_DIR, "node.exe")
    env = dict(os.environ)
    env["PATH"] = env.get("PATH", "") + os.pathsep + NODE_DIR + os.pathsep + os.path.dirname(GIT)
    env["RW_PHYSICS_REPO"] = RW_PHYSICS
    tmp = tempfile.mkdtemp(prefix="p3a-")
    env["TEMP"] = env["TMP"] = tmp
    try:
        p = subprocess.run([node, tsx, os.path.join(ROOT, "tools", "p3a_gen_goldens.mjs"), "--check"], cwd=ROOT, env=env,
                           capture_output=True, text=True, timeout=RUN_TIMEOUT)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    tail = (p.stdout + p.stderr).strip().splitlines()[-1:] or [""]
    return step("golden file equals the TypeScript at the pinned commit", p.returncode == 0, f"exit {p.returncode}: {tail[0]}")


def main():
    if len(sys.argv) != 2 or sys.argv[1] not in CRITERIA:
        print(__doc__)
        return 2
    crit = sys.argv[1]
    spec = CRITERIA[crit]
    print(f"p3a_check {crit}: suites {spec['suites']}, godot {GODOT}", flush=True)
    sweep_copies()
    if crit == "uid":
        ok = uid_checks()
        print(f"p3a_check {crit}: {'PASS' if ok else 'FAIL'}")
        return 0 if ok else 1
    ok = clean_run("clean suite", spec)
    if not ok:
        return 1
    if crit == "ac2":
        ok = generator_check() and ok
    if spec.get("full_match"):
        ok = full_match_checks() and ok
    for name, rel, old, new in spec["mutants"]:
        ok = mutant_run(name, rel, old, new, spec) and ok
    print(f"p3a_check {crit}: {'PASS' if ok else 'FAIL'}")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
