"""P3-A slice S1 (economy save) criteria runner: python tools/p3a_s1_check.py ac3|ac5|ac6|ac12|ac13|ac16|k1|k2|k4
                                                 main_suites

Same method as tools/p3a_check.py, whose helpers this file imports and never changes: for one criterion it (1) runs the
clean gdUnit suites, which must exit 0 with the expected test count, then for each planted mutant (2) edits one source
file, runs the same suites and requires the run to FAIL ON AN ASSERTION, (3) restores the file byte for byte (sha256
compared) and (4) runs the suites clean again. Exit 0 only if every step held.

ac5 also scans the client source for a purchase or store callback that credits the wallet (zero found), proves the scan
can fail on a planted file, and requires its flagged mutant to be caught by the scan as well. ac13 also checks the pinned
world schema (git object of rw-physics) for schemaVersion const 6 and no economy property, with a planted control. k4 also
scans client/economy and client/physics for assert( (a release build drops asserts) with a planted-file control.
main_suites runs the S2 and S3 suites already on main, clean, with the S1 files present.

Godot needs a user data folder it can open. On Windows that folder comes from APPDATA; when the caller's environment
has none (donectl runs recipes with a stripped environment), this runner sets APPDATA to the user's Roaming folder for
the Godot child and says so. Without it the economy store's link check cannot open user:// and refuses every folder.
"""
import json
import os
import re
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p3a_check as base  # noqa: E402  the shared runner: run_gdunit, clean_run, step, sha, excerpt, uid_checks

ROOT, CLIENT, GIT, RW_PHYSICS = base.ROOT, base.CLIENT, base.GIT, base.RW_PHYSICS
STATE = "client/economy/economy_state.gd"
STORE = "client/economy/economy_store.gd"
TAX = base.TAX
PLANTED = "tools/fixtures/p3a/planted_purchase_credit.gd"
PLANTED_ASSERT = "tools/fixtures/p3a/planted_assert_guard.gd"
ASSERT_FREE_DIRS = ["client/economy", "client/physics"]
WORLD_COMMIT = "4cd3413f36da8dd8401a3a8d2210a2bbab4c25fa"  # same pin as p3a_gen_goldens.mjs
WORLD_SCHEMA = "apps/web/src/lib/restoration-world/schema/world.schema.json"
MAIN_SUITES = ["test_p3a_gear_sweep.gd", "test_p3a_gear_effect.gd", "test_p3a_gear_ranges.gd", "test_p3a_dry_step_goldens.gd",
               "test_p3a_tax_rules.gd", "test_p3a_tax_gate.gd", "test_p3a_tax_super.gd", "test_p3a_k3_start_date.gd",
               "test_p3a_tax_guards.gd"]

# name, file, exact text to replace (must occur once), replacement[, True when the static scan must flag it too]
CRITERIA = {
    "ac3": {
        "suites": ["test_p3a_economy_inventory.gd"],
        "min_tests": 7,
        "mutants": [
            ("cash_value_field_added", STATE, '"grant_reason": reason, "source_id": source_id}',
             '"grant_reason": reason, "source_id": source_id, "cash_value": 0}'),
            ("acquired_via_unchecked", STATE, 'if not (e["acquired_via"] in ACQUIRED_VIA):', "if false:"),
            ("uniform_edit_mints_entry", STATE, '\t\t\te["attributes"] = cur\n',
             '\t\t\te["attributes"] = cur\n\t\t\tvar dup: Dictionary = e.duplicate(true)\n\t\t\tdup["entry_id"] = new_uuid()\n'
             '\t\t\tout["inventory"].append(dup)\n'),
        ],
    },
    "ac5": {
        "suites": ["test_p3a_economy_purchase.gd"],
        "min_tests": 6,
        "static": True,
        "mutants": [
            ("purchase_credits_wallet", STATE, 'out["transactions"].append(_tx(KIND_DEBIT, price, pid, at, str(ids.get("tx_id", ""))))',
             'out["transactions"].append(_tx(KIND_CREDIT, price, pid, at, str(ids.get("tx_id", ""))))', True),
            ("purchase_overdraws", STATE, "\tif after < 0:\n", "\tif false:\n"),
        ],
    },
    "ac6": {
        "suites": ["test_p3a_economy_deletion.gd"],
        "min_tests": 3,
        "mutants": [
            ("delete_keeps_invoices", STORE,
             '\tfor n in [DOC_FILE, PENDING_FILE, REJECTED_FILE, DOC_FILE + ".tmp", PENDING_FILE + ".tmp", REJECTED_FILE + ".tmp"]:',
             '\tif FileAccess.file_exists(_path(DOC_FILE)):\n\t\tvar keep: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(_path(DOC_FILE)))\n'
             '\t\tvar only := _State.new_document()\n\t\tonly["invoices"] = keep["invoices"]\n\t\t_write(DOC_FILE, JSON.stringify(only))\n'
             '\tfor n in [PENDING_FILE, REJECTED_FILE, DOC_FILE + ".tmp", PENDING_FILE + ".tmp", REJECTED_FILE + ".tmp"]:'),
            ("inventory_misses_a_store", STORE, '"tablet_rows", "pending_file", "rejected_file"]', '"pending_file", "rejected_file"]'),
            ("delete_keeps_rejected_file", STORE, 'PENDING_FILE, REJECTED_FILE, DOC_FILE + ".tmp"', 'PENDING_FILE, DOC_FILE + ".tmp"'),
        ],
    },
    "ac12": {
        "suites": ["test_p3a_economy_settlement.gd"],
        "min_tests": 9,
        "mutants": [
            ("replay_credits_twice", STATE, 'if (doc["settlements"] as Dictionary).has(sid):', "if false:"),
            ("purchase_debit_without_item", STATE, '\tout["inventory"].append(e)\n\tvar res := {"purchase_id"',
             '\tpass\n\tvar res := {"purchase_id"'),
            ("pending_cleared_before_commit", STORE, '\tif fault == "after_pending":\n',
             '\t_save_pending([])\n\tif fault == "after_pending":\n'),
        ],
    },
    "ac13": {
        "suites": ["test_p3a_economy_contract.gd"],
        "min_tests": 8,
        "world": True,
        "mutants": [
            ("newer_version_accepted", STATE, "if ver > VERSION:", "if ver > VERSION + 100:"),
            ("the_one_balance_check_removed", STATE, "\tif after < 0:\n", "\tif false:\n"),
            ("world_key_in_economy_document", STATE, 'var d := {"economy_schema_version": VERSION}',
             'var d := {"economy_schema_version": VERSION, "schemaVersion": 6}'),
            ("load_repairs_unknown_field", STATE,
             'return _fail("refused", "unknown field in the economy save: %s" % str(k))', "d.erase(k)"),
        ],
    },
    "ac16": {
        "suites": ["test_p3a_tax_soak.gd"],
        "min_tests": 2,
        "mutants": [
            ("T5_never_fails", TAX, "return _bad(_ds(fail_due), why)", 'return _ok(_ds(next_due), "")'),
            ("T6_never_fails", TAX, 'return _bad(_ds(v["until"]), "vehicle %s is not registered" % v["id"])', "return _ok()"),
            ("gate_blocks_without_codes", TAX, '"action": action, "failing": failing, "message": msg, "blocked_by": by}',
             '"action": action, "failing": [], "message": msg, "blocked_by": by}'),
            ("purchase_overdraws", STATE, "\tif after < 0:\n", "\tif false:\n"),
        ],
    },
    "k1": {
        "suites": ["test_p3a_k1_save_validation.gd"],
        "min_tests": 10,
        "mutants": [
            ("comparison_skipped", STATE, 'if canonical(rebuilt["doc"]) != canonical(d):', "if false:"),
            ("rebuilt_inventory_not_compared", STATE, 'return JSON.stringify(doc, "", true)',
             'return JSON.stringify(doc.merged({"inventory": []}, true), "", true)'),
            ("records_copied_from_the_save", STATE, '\treturn {"ok": true, "doc": out}\n',
             '\tout["settlements"] = d["settlements"]\n\tout["purchases"] = d["purchases"]\n\treturn {"ok": true, "doc": out}\n'),
            # Codex S1 round 1: an int had no bound, so an accepted amount could not survive the JSON round trip
            ("whole_limit_not_applied_to_int", STATE, "return v > -WHOLE_LIMIT and v < WHOLE_LIMIT", "return true"),
            ("a_used_id_with_another_request_replays", STATE,
             'return _fail("refused", "settlement %s was already applied with a different amount or gear" % sid)', "pass"),
            # Codex S1 round 2: each amount was bounded but the wallet total was not, so 1,025 credits overflowed it
            ("wallet_upper_limit_removed", STATE, "\tif after >= WHOLE_LIMIT:\n", "\tif false:\n"),
            ("settle_skips_the_wallet_rule", STATE, "\tvar limit := _wallet_problem(doc, int(req[\"invoice_cents\"]))\n",
             "\tvar limit := {}\n"),
        ],
    },
    "k2": {
        "suites": ["test_p3a_k2_damage.gd"],
        "min_tests": 10,
        "mutants": [
            ("replay_drops_refused_requests", STORE, 'moved.append({"request": r, "reason": s["message"]})', "pass"),
            ("replay_skips_the_request_check", STORE, "\t\tvar s := _State.settle(doc, r)\n",
             '\t\tvar s := {"ok": true, "doc": doc, "result": {"replayed": true}}\n'),
            ("earned_gear_type_unchecked", STATE, 'if typeof(r["earned_gear"]) != TYPE_ARRAY:', "if false:"),
            ("failed_queue_clear_reported_ok", STORE, "if not _save_pending([]):", "_save_pending([])\n\tif false:"),
            ("damaged_pending_reads_as_empty", STORE, "\tif typeof(raw) != TYPE_ARRAY:\n",
             '\tif typeof(raw) != TYPE_ARRAY:\n\t\treturn {"ok": true, "list": []}\n\tif false:\n'),
            # Codex S1 round 1: a new settlement replaced the queue without finishing the request already on it
            ("settle_does_not_finish_the_queue_first", STORE, 'if not (q["list"] as Array).is_empty():', "if false:"),
        ],
    },
    "k4": {
        "suites": ["test_p3a_k4_store_folder.gd"],
        "min_tests": 6,
        "asserts": True,
        "mutants": [
            # the round 1 and round 2 design: a deny-list of spellings of user://save
            ("allow_list_back_to_deny_list", STORE,
             "if folder != ECONOMY_DIR and RegEx.create_from_string(TEST_DIR_PATTERN).search(folder) == null:",
             'if folder.to_lower().simplify_path().trim_suffix("/") == "user://save" or folder.to_lower().begins_with("user://save/"):'),
            ("link_check_removed", STORE, 'if root.is_link(folder.trim_prefix("user://")):', "if false:"),
            ("link_checked_only_at_open", STORE, "\treturn link_problem(dir)\n", '\treturn ""\n'),
            ("write_ignores_the_refusal", STORE,
             'func _write(name: String, text: String) -> bool:\n\tif _usable() != "":\n\t\treturn false\n',
             "func _write(name: String, text: String) -> bool:\n"),
        ],
    },
}


def godot_env():
    """Give the Godot child a user data folder it can open (see the module text)."""
    if os.name == "nt" and not os.environ.get("APPDATA"):
        home = os.environ.get("USERPROFILE") or os.path.expanduser("~")
        os.environ["APPDATA"] = os.path.join(home, "AppData", "Roaming")
        print(f"[note] APPDATA was not set; set to {os.environ['APPDATA']} for the Godot child", flush=True)


def mutant_run(name, rel, old, new, spec, static_flag):
    """base.mutant_run, plus: when static_flag, the purchase-credit scan must flag the mutated file too."""
    if not static_flag:
        return base.mutant_run(name, rel, old, new, spec)
    path = os.path.join(ROOT, rel)
    with open(path, "rb") as f:
        original = f.read()
    src = original.decode("utf-8")
    if src.count(old) != 1:
        return base.step(f"mutant {name}", False, f"target text occurs {src.count(old)} times in {rel}, need exactly 1")
    try:
        with open(path, "wb") as f:
            f.write(src.replace(old, new).encode("utf-8"))
        found = scan_purchase_credit([path])
        ok = base.step(f"mutant {name}: static scan flags it", len(found) >= 1, f"{len(found)} violation(s)")
        for ln in found[:3]:
            print("    " + ln)
    finally:
        with open(path, "wb") as f:
            f.write(original)
    return base.mutant_run(name, rel, old, new, spec) and ok


PURCHASE_NAME = re.compile(r"purchase|store_?kit|in_?app|\biap\b|transaction_?updated|receipt", re.I)
CREDIT = re.compile(r"KIND_CREDIT|credit_paid_invoice|\bsettle\(|credit_wallet|_credit\(|add_game_money|grant_money")
SINGLETON = re.compile(r"get_singleton\(\s*[\"'][^\"']*(purchase|store|iap|apple)[^\"']*[\"']", re.I)


def client_sources():
    out = []
    for b, dirs, files in os.walk(CLIENT):
        rel = os.path.relpath(b, CLIENT).replace("\\", "/")
        dirs[:] = [d for d in dirs if not (rel == "." and d in ("addons", "tests", "tests_control", ".godot", "reports"))]
        out += [os.path.join(b, f) for f in files if f.endswith(".gd")]
    return out


def scan_purchase_credit(paths):
    """A function that is a purchase or store callback and also credits the wallet, or a file that reaches a store plugin
    singleton and also credits. Functions are indent-delimited blocks."""
    found = []
    for path in paths:
        with open(path, encoding="utf-8", errors="replace") as f:
            lines = f.read().split("\n")
        rel = os.path.relpath(path, ROOT).replace("\\", "/")
        if SINGLETON.search("\n".join(lines)) and CREDIT.search("\n".join(lines)):
            found.append(f"{rel}: reaches a store plugin singleton and credits the wallet")
        i = 0
        while i < len(lines):
            m = re.match(r"^(\s*)(?:static\s+)?func\s+(\w+)", lines[i])
            if not m:
                i += 1
                continue
            indent, fname = len(m.group(1)), m.group(2)
            j = i + 1
            while j < len(lines) and (not lines[j].strip() or len(lines[j]) - len(lines[j].lstrip()) > indent):
                j += 1
            if PURCHASE_NAME.search(fname) and CREDIT.search("\n".join(lines[i + 1:j])):
                found.append(f"{rel}:{i + 1}: {fname}() is a purchase path and credits the wallet")
            i = j
    return found


def purchase_scan_checks():
    paths = client_sources()
    real = scan_purchase_credit(paths)
    ok = base.step("static scan of client source finds no purchase path that credits the wallet", bool(paths) and not real,
                   f"{len(paths)} files scanned, {len(real)} violation(s)")
    for ln in real:
        print("    " + ln)
    control = scan_purchase_credit([os.path.join(ROOT, PLANTED)])
    return base.step("planted file control: the scan flags a purchase callback that credits", len(control) >= 1,
                     f"{len(control)} violation(s) in {PLANTED}") and ok


def world_schema_problems(text):
    """schemaVersion must be const 6 and no property may name the economy."""
    try:
        schema = json.loads(text)
    except ValueError as e:
        return [f"schema is not JSON: {e}"]
    versions, bad = [], []
    econ = re.compile(r"economy|wallet|inventory|game_?money|transactions|settlement", re.I)

    def walk(node):
        if isinstance(node, dict):
            props = node.get("properties")
            if isinstance(props, dict):
                if "schemaVersion" in props:
                    versions.append(props["schemaVersion"].get("const") if isinstance(props["schemaVersion"], dict) else None)
                bad.extend(k for k in props if econ.search(k))
            for v in node.values():
                walk(v)
        elif isinstance(node, list):
            for v in node:
                walk(v)
    walk(schema)
    out = [] if versions else ["no schemaVersion property found"]
    out += [f"schemaVersion const is {v!r}, not 6" for v in versions if v != 6]
    return out + [f"economy property in the world schema: {k}" for k in bad]


def world_schema_checks():
    p = subprocess.run([GIT, "-C", RW_PHYSICS, "show", f"{WORLD_COMMIT}:{WORLD_SCHEMA}"], capture_output=True, text=True,
                       encoding="utf-8")
    if p.returncode != 0:
        return base.step("world schema read from the pinned commit (git object)", False,
                         f"git exit {p.returncode}: {p.stderr.strip()[:120]}")
    problems = world_schema_problems(p.stdout)
    ok = base.step("pinned world schema: schemaVersion const 6 and no economy property", not problems,
                   f"commit {WORLD_COMMIT[:8]}, {len(problems)} problem(s)")
    planted = json.loads(p.stdout)
    planted.setdefault("$defs", {})["WorldState"] = {"properties": {"schemaVersion": {"const": 7}, "economy": {"type": "object"}}}
    control = world_schema_problems(json.dumps(planted))
    return base.step("planted control: a schema with version 7 and an economy property is flagged", len(control) >= 2,
                     f"{len(control)} problem(s)") and ok


ASSERT_CALL = re.compile(r"\bassert\s*\(")


def scan_asserts(paths):
    found = []
    for path in paths:
        with open(path, encoding="utf-8", errors="replace") as f:
            for n, line in enumerate(f.read().split("\n"), 1):
                if ASSERT_CALL.search(line.split("#", 1)[0]):
                    found.append(f"{os.path.relpath(path, ROOT).replace(os.sep, '/')}:{n}: {line.strip()[:120]}")
    return found


def assert_scan_checks():
    paths = base.gd_sources(ASSERT_FREE_DIRS)
    real = scan_asserts(paths)
    ok = base.step("scan of client/economy and client/physics finds no assert(", bool(paths) and not real,
                   f"{len(paths)} files scanned, {len(real)} assert call(s)")
    for ln in real:
        print("    " + ln)
    control = scan_asserts([os.path.join(ROOT, PLANTED_ASSERT)])
    return base.step("planted file control: the scan flags an assert guard", len(control) >= 1,
                     f"{len(control)} assert call(s) in {PLANTED_ASSERT}") and ok


def main():
    names = list(CRITERIA) + ["main_suites"]
    if len(sys.argv) != 2 or sys.argv[1] not in names:
        print(__doc__)
        return 2
    crit = sys.argv[1]
    godot_env()
    if crit == "main_suites":
        ok = base.clean_run("S2 and S3 suites on main, with S1 present", {"suites": MAIN_SUITES, "min_tests": 40})
        print(f"p3a_s1_check {crit}: {'PASS' if ok else 'FAIL'}")
        return 0 if ok else 1
    spec = CRITERIA[crit]
    print(f"p3a_s1_check {crit}: suites {spec['suites']}, godot {base.GODOT}", flush=True)
    ok = base.clean_run("clean suite", spec)
    if not ok:
        return 1
    if spec.get("asserts"):
        ok = assert_scan_checks() and ok
    if spec.get("static"):
        ok = purchase_scan_checks() and ok
    if spec.get("world"):
        ok = world_schema_checks() and ok
    for name, rel, old, new, *flag in spec["mutants"]:
        ok = mutant_run(name, rel, old, new, spec, bool(flag and flag[0])) and ok
    print(f"p3a_s1_check {crit}: {'PASS' if ok else 'FAIL'}")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
