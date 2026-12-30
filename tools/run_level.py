"""Filmed level run (L1 onward): one scripted run against the ISOLATED TEST service, recorded with Godot's Movie Maker.

Unlike tools/run_harness.py (headless, Phase 4), the client runs in a window so the film and the checkpoint frames exist:
  <out>/run.avi                         Movie Maker recording of the whole run (record-keeping only; never a performance measure)
  <out>/checkpoints/<name>.png          the frame at each checkpoint, after the camera moved to the checkpoint's view
  <out>/<run>.record.json               the client's completion record (now with a "display" snapshot per checkpoint)
  <out>/<run>.service-evidence.json     the service's own attempt log, fetched by this tool
  <out>/level-run.json                  the verdict and every reason

ACCEPTED requires all of: check_completion accepts the record against the service attempt log (as in Phase 4); run.avi
exists and declares at least MIN_FRAMES frames; every checkpoint PNG exists at the run resolution and is not blank; and at
every checkpoint what the scene DISPLAYED equals what the SERVICE held (L1 RUL-1): the display snapshot is compared, field
for field, with the recorded state after that checkpoint's action, which check_completion has already bound to the
service's attempt log. Controls then prove each new check can fail: a display snapshot with a value the service never held,
a missing frame, a blank frame, a film with no frames. Each must be rejected for its own reason.

Usage: python tools/run_level.py client/harness/runs/l1-home-base.json [--service-dir "D:\\Restoration World\\rw-service"] [--out receipts/L1]
exit 0 = ACCEPTED and every control behaved, 1 = otherwise
"""
import argparse
import copy
import hashlib
import json
import os
import re
import shutil
import struct
import subprocess
import sys

import urllib.error
import urllib.request
import zlib

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))
import check_completion  # noqa: E402
import run_harness as rh  # noqa: E402

WIDTH, HEIGHT, FPS = 1920, 1080, 30
# A filmed L1 run takes about 20 s (55 s inside the done gate). Three runs stalled on 11-12 Oct without a cause found;
# a short cap turns a stall into a fast failure, and the client's RUN STEP lines show where it stopped.
CLIENT_TIMEOUT_S = 180
MIN_FRAMES = 60           # two seconds of film at FPS
MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
NONE = "-"
NAV = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
STATS = {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
# Which record each stat is read from (DR-004), a copy of STAT_SOURCES in client/ui/hud.gd; a control binds the two.
STAT_SOURCES = {"reputation": "business", "businessCredits": "business", "capability": "person", "industryContribution": "person"}
AREAS = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]
ZONES = ["laundry-floor", "lounge-carpet", "lounge-wall"]  # client/levels/l2_claim_site/claim_site.gd ZONE_ANCHORS
# SP-02: the plain words for a stage id, copies of WORDS and PRACTICE in client/ui/plain_status.gd; a control binds them.
STATUS_WORDS = {"on-site": "On site", "decided": "Plan chosen", "complete": "Finished"}
PRACTICE_WORDS = {"simulated": "Practice job"}
BOUNDARY = "SIMULATION BOUNDARY: unsafe shortcut"  # client/ui/claim_panel.gd BOUNDARY


def run_client_filmed(run_file, record, service_url, out):
    cp_dir = os.path.join(out, "checkpoints")
    shutil.rmtree(cp_dir, ignore_errors=True)
    os.makedirs(cp_dir)
    avi = os.path.join(out, "run.avi")
    if os.path.exists(avi):
        os.remove(avi)
    args = [rh.GODOT, "--path", rh.CLIENT, "--write-movie", avi, "--fixed-fps", str(FPS), "--resolution", f"{WIDTH}x{HEIGHT}", "--",
            f"--rw-run={run_file}", f"--rw-record={record}", f"--rw-test-service={service_url}", f"--rw-service={service_url}",
            f"--rw-checkpoints={cp_dir}"]
    proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    try:
        out, _ = proc.communicate(timeout=CLIENT_TIMEOUT_S)
    except subprocess.TimeoutExpired:
        # The WinGet shim starts the engine as a child; killing only the shim leaves the engine filming (11 Oct).
        subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
        out, _ = proc.communicate()
        out = (out or "") + f"\nclient timed out after {CLIENT_TIMEOUT_S} s; process tree stopped"
    return subprocess.CompletedProcess(args, proc.returncode, out, ""), avi, cp_dir


def avi_frames(path):
    """(declared, present): dwTotalFrames from the AVI main header and the video frame chunks actually present in the
    movi list. None if the file is not an AVI with a main header. A header alone proves nothing: a film cut after its
    header still declares every frame, so the chunks are counted. Whether each chunk is a picture is film_decode's job."""
    try:
        with open(path, "rb") as f:
            data = f.read()
    except OSError:
        return None
    if len(data) < 12 or data[:4] != b"RIFF" or data[8:12] != b"AVI ":
        return None
    declared, present, pos = None, 0, 12
    while pos + 8 <= len(data):
        tag, size = data[pos:pos + 4], struct.unpack("<I", data[pos + 4:pos + 8])[0]
        if tag == b"LIST":
            kind = data[pos + 8:pos + 12]
            if kind == b"hdrl" and data[pos + 12:pos + 16] == b"avih":
                declared = struct.unpack("<I", data[pos + 36:pos + 40])[0]
            if kind == b"movi":
                inner = pos + 12
                end = min(pos + 8 + size, len(data))
                while inner + 8 <= end:
                    sub, sub_size = data[inner:inner + 4], struct.unpack("<I", data[inner + 4:inner + 8])[0]
                    if sub[2:4] in (b"dc", b"db") and inner + 8 + sub_size <= len(data):
                        present += 1
                    inner += 8 + sub_size + (sub_size & 1)
        pos += 8 + size + (size & 1)
    return None if declared is None else (declared, present)


def film_decode(path):
    """(decoded, first_bad): how many video frame chunks of the AVI Godot's own JPEG decoder opens as a WIDTH x HEIGHT
    picture, and the first failure. client/harness/film_decode.gd does the decoding (review L1 round 4, finding 1: a
    structure walk accepted frames no decoder can open; the gate's Python has no image library, Godot is already the
    toolchain). Fails closed: if Godot cannot run, nothing counts as decoded."""
    try:
        r = subprocess.run([rh.GODOT, "--headless", "--path", rh.CLIENT, "--script", "res://harness/film_decode.gd", "--",
                            os.path.abspath(path), str(WIDTH), str(HEIGHT)], capture_output=True, text=True, timeout=300)
    except (OSError, subprocess.TimeoutExpired) as e:
        return 0, f"film decoder did not run: {type(e).__name__}"
    for line in r.stdout.splitlines():
        if line.startswith("{"):
            out = json.loads(line)
            bad = out.get("first_bad")
            return int(out.get("decoded", 0)), (f"frame {bad['index']} {bad['reason']}" if bad else None)
    return 0, f"film decoder printed no result (exit {r.returncode})"


PNG_SIG = b"\x89PNG\r\n\x1a\n"
PNG_CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}  # colour type -> samples per pixel


def png_read(path):
    """(width, height, distinct colour count capped at MIN_COLOURS + 1) of an 8-bit non-interlaced PNG, read with the
    standard library only (the done gate runs this file without the user's site-packages, so no Pillow). Raises ValueError
    on anything that is not such a PNG. Counting stops as soon as more than MIN_COLOURS colours are seen."""
    with open(path, "rb") as f:
        data = f.read()
    if data[:8] != PNG_SIG:
        raise ValueError("not a PNG")
    pos, width, height, depth, ctype, interlace, idat = 8, 0, 0, 0, 0, 0, []
    while pos + 8 <= len(data):
        length, kind = struct.unpack(">I4s", data[pos:pos + 8])
        body = data[pos + 8:pos + 8 + length]
        if kind == b"IHDR":
            width, height, depth, ctype, _, _, interlace = struct.unpack(">IIBBBBB", body)
        elif kind == b"IDAT":
            idat.append(body)
        elif kind == b"IEND":
            break
        pos += 12 + length
    if depth != 8 or ctype not in PNG_CHANNELS or interlace != 0:
        raise ValueError(f"unsupported PNG (bit depth {depth}, colour type {ctype}, interlace {interlace})")
    bpp = PNG_CHANNELS[ctype]
    stride = width * bpp
    raw = zlib.decompress(b"".join(idat))
    if len(raw) != (stride + 1) * height:
        raise ValueError("PNG image data is truncated")
    prev = bytearray(stride)
    colours = set()
    for y in range(height):
        start = y * (stride + 1)
        ftype = raw[start]
        cur = bytearray(raw[start + 1:start + 1 + stride])
        if ftype == 1:
            for i in range(bpp, stride):
                cur[i] = (cur[i] + cur[i - bpp]) & 0xFF
        elif ftype == 2:
            for i in range(stride):
                cur[i] = (cur[i] + prev[i]) & 0xFF
        elif ftype == 3:
            for i in range(stride):
                cur[i] = (cur[i] + ((cur[i - bpp] if i >= bpp else 0) + prev[i]) // 2) & 0xFF
        elif ftype == 4:
            for i in range(stride):
                a = cur[i - bpp] if i >= bpp else 0
                b = prev[i]
                c = prev[i - bpp] if i >= bpp else 0
                pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
                pred = a if pa <= pb and pa <= pc else (b if pb <= pc else c)
                cur[i] = (cur[i] + pred) & 0xFF
        elif ftype != 0:
            raise ValueError(f"PNG row {y} has unknown filter type {ftype}")
        if len(colours) <= MIN_COLOURS:
            colours.update(bytes(cur[i:i + bpp]) for i in range(0, stride, bpp))
        prev = cur
    return width, height, len(colours)


def png_write_solid(path, width, height, rgb):
    """Writes a single-colour 8-bit RGB PNG (used by the controls; replaces Pillow's Image.new)."""
    def chunk(kind, body):
        return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body) & 0xFFFFFFFF)
    row = b"\x00" + bytes(rgb) * width
    png = PNG_SIG + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
    png += chunk(b"IDAT", zlib.compress(row * height)) + chunk(b"IEND", b"")
    with open(path, "wb") as f:
        f.write(png)


def png_check(path):
    """None if the frame is a real rendered frame at the run resolution; otherwise the reason."""
    if not os.path.isfile(path):
        return f"frame missing: {os.path.basename(path)}"
    try:
        width, height, colours = png_read(path)
    except (OSError, ValueError, zlib.error, struct.error) as e:
        return f"frame unreadable: {os.path.basename(path)} ({e})"
    if (width, height) != (WIDTH, HEIGHT):
        return f"frame {os.path.basename(path)} is {width}x{height}, expected {WIDTH}x{HEIGHT}"
    if colours <= MIN_COLOURS:
        return f"frame {os.path.basename(path)} is blank: {colours} distinct colours, a rendered frame has more than {MIN_COLOURS}"
    return None


def level_for(state):
    """L2: the level the service state names. A claim that is present and not complete means the claim site; a library
    job on site whose house the library holds a model for means the job site (A2c, levels/job_site/job_site.gd)."""
    claim = state.get("claim")
    if isinstance(claim, dict) and claim.get("stage") != "complete":
        return "claim-site"
    return "job-site" if job_house(state) else "home-base"


def job_house(state):
    """The library house the on-site job names, or None (RWJobSite.job_house)."""
    job, home = state.get("job"), state.get("homeBase")
    if not (isinstance(job, dict) and job.get("stage") == "on-site" and isinstance(home, dict)
            and isinstance(home.get("library"), dict)):
        return None
    return next((h for h in home["library"].get("houses", [])
                 if isinstance(h, dict) and h.get("id") == job.get("houseType") and isinstance(h.get("model"), dict)), None)


def expected_house(state):
    """A2c: the house the job site must show, as it reads it back from the built pieces (RWJobSite.read_house)."""
    h = job_house(state)
    m = h["model"]
    return {"houseType": h["id"], "widthM": m["widthM"], "depthM": m["depthM"], "floorHeightM": m["floorHeightM"],
            "storeys": m["storeys"], "roofForm": m["roofForm"], "wallFinish": m["wallFinish"]}


def aud(n):
    return f"AUD {n:,}"


def job_status(state):
    """SP-02: the HUD's one job status (RWPlainStatus.of): an open claim, then a library job on site, then a finished one."""
    records = [r for r in (state.get("claim"), state.get("job")) if isinstance(r, dict)]
    for r in records:
        if r.get("stage") != "complete":
            return STATUS_WORDS.get(r.get("stage"), NONE)
    return STATUS_WORDS["complete"] if records else "No job yet"


def signed(n):
    return f"+{n}" if n > 0 else str(n)


def expected_claim(claim):
    """What the claim panel and decision card must show for the service's claim (client/ui/claim_panel.gd)."""
    options = []
    chosen = NONE
    for o in claim.get("options", []):
        e = o.get("effects", {})
        options.append({
            "label": str(o.get("label", NONE)),
            "drying_time": f"Est. drying: {int(e['dryingTimeHours'])} h" if "dryingTimeHours" in e else f"Est. drying: {NONE}",
            "cost": f"Cost: {aud(int(e['costAud']))}" if "costAud" in e else f"Cost: {NONE}",
            "client_satisfaction": f"Client satisfaction: {signed(int(e['clientSatisfaction']))}" if "clientSatisfaction" in e else f"Client satisfaction: {NONE}",
            "reputation": f"Reputation: {signed(int(e['reputation']))}" if "reputation" in e else f"Reputation: {NONE}",
            "boundary": BOUNDARY if o.get("simulationBoundary") is True else "",
            "shown_consequence": o["shownConsequence"] if isinstance(o.get("shownConsequence"), str) else "",
        })
        if o.get("id") == claim.get("chosenOptionId"):
            chosen = str(o.get("label", NONE))
    consequence = claim.get("consequence")
    notes = claim.get("siteNotes") if isinstance(claim.get("siteNotes"), list) else []
    judged = claim.get("categoryCall")
    return {
        "title": str(claim.get("title", NONE)),
        "site": f"Site: {claim.get('site', NONE)}",
        "technician": f"Technician: {claim.get('technician', NONE)}",
        "fee": f"Claim fee: {aud(int(claim['feeAud']))}" if "feeAud" in claim else f"Claim fee: {NONE}",
        "stage": f"Job status: {STATUS_WORDS.get(claim.get('stage'), NONE)}",
        "evidence": PRACTICE_WORDS.get(claim.get("evidenceLevel"), NONE),
        # B1 (claim_panel.gd NOTES_PREFIX, CALL_PREFIX): the notes while the call is due, the verdict until a plan is
        # chosen; both empty on today's claim, which has no notes and no call.
        "notes": ("On arrival: " + " ".join(str(n) for n in notes))
                 if notes and claim.get("stage") == "on-site" and not isinstance(judged, dict) else "",
        "call": f"Your Category call: {judged.get('why', NONE)}" if isinstance(judged, dict) and claim.get("stage") == "on-site" else "",
        "options": options,
        "chosen": f"Chosen: {chosen}",
        "consequence": f"Consequence: {consequence if isinstance(consequence, str) else NONE}",
        "learning_outcome": f"Learning outcome: {claim.get('learningOutcome', NONE)}",
    }


def present(state, record):
    """The stats of a source record, or None: a record counts only when it and its stats are dicts (hud.gd show_state)."""
    r = state.get(record)
    return r["stats"] if isinstance(r, dict) and isinstance(r.get("stats"), dict) else None


def missing_sources(state, table=STAT_SOURCES):
    """A stat the HUD cannot read from its source record: the record is present but lacks the key, or the record is the
    person and is not present (the v2 schema requires person and person.stats, so that is a producer fault). A missing
    business is the state before create-business (D43) and is shown as NONE, not reported."""
    out = []
    for key, label in STATS.items():
        record = table[key]
        src = present(state, record)
        if (src is not None and key not in src) or (src is None and record == "person"):
            out.append(f"HUD source missing: {label} not in {record}")
    return out


JOB_BOARD_KEYS = ["card_title", "briefing", "stops_verdict", "water_verdict", "debrief", "house_rule", "house_info", "decisions"]
# A3c: besides the texts, the layout: the board's panel holds all its content and lies on the screen, in every state.


def expected_job_board(state):
    """A1: the job board's texts for a service state, "" for each one not on screen. The board shows with a business and a
    library and no L2 claim in play; the card shows while a library job exists (runs never close a finished card), the
    list otherwise, on the first family's first scenario and that scenario's first house."""
    out = {k: "" for k in JOB_BOARD_KEYS}
    out["holds_content"] = True
    home = state.get("homeBase") if isinstance(state.get("homeBase"), dict) else {}
    library = home.get("library")
    claim = state.get("claim")
    if state.get("business") is None or not isinstance(library, dict) or (isinstance(claim, dict) and claim.get("stage") != "complete"):
        return out
    job = state.get("job")
    if isinstance(job, dict):
        on_site = job.get("stage") == "on-site"
        stops, water = job.get("stopsCall"), job.get("waterCall")
        decisions = job.get("decisions", [])
        # A3: the decisions show once the stops and any water call are made, and take the briefing's place.
        shown = bool(decisions) and stops is not None and (not job.get("needsWaterCall") or water is not None)
        out["card_title"] = f"Job: {job['title']} ({job['scenarioId']} on {job['houseType']})"
        out["briefing"] = "\n".join(job.get("briefing", [])) if on_site and not shown else ""
        out["stops_verdict"] = "Safety stops: " + stops["why"] if stops else ""
        out["water_verdict"] = "Water call: " + water["why"] if water else ""
        if shown:
            lines = []
            for x in decisions:
                lines.append(x["prompt"])
                if x.get("call"):
                    lines.append(f"{x['call']['why']} Source: {x['call']['source']}")
            out["decisions"] = "\n".join(lines)
        if not on_site:
            right = int(bool(stops and stops.get("correct"))) + int(bool(water and water.get("correct")))
            right += sum(1 for x in decisions if x.get("call") and x["call"].get("correct"))
            out["debrief"] = (f"Debrief: {right} of {(2 if job.get('needsWaterCall') else 1) + len(decisions)} calls right. "
                              f"What the full job decides: {job.get('keyDecisions', '-')}.")
        return out
    family = library["families"][0]["id"]
    scenario = next(x for x in library["scenarios"] if x["family"] == family)
    out["house_rule"] = scenario["houseRule"] if scenario.get("houseRule") is not None else "Every house style suits this job."
    house = next(h for h in library["houses"] if h["id"] == scenario["houses"][0])
    out["house_info"] = (f"Built {house['era']}. Storeys: {house['storeys']}. Floor: {house['floor']}. Walls: {house['walls']}. "
                         f"Roof: {house['roof']}.")
    return out


def expected_display(state, table=STAT_SOURCES):
    """What the level on screen must show for a service state: every value from the state, NONE where the state holds none.
    Home base: the HUD and the area labels. Claim site (L2): the HUD, the claim panel and the zone labels. Each stat comes
    from its table record whether or not a business exists (D43)."""
    business = state.get("business") if isinstance(state.get("business"), dict) else None
    stats = {}
    for key, label in STATS.items():
        src = present(state, table[key])
        stats[label] = str(int(src[key])) if src is not None and key in src else NONE
    a =business.get("address") if business and isinstance(business.get("address"), dict) else None
    shown = {
        "level": level_for(state),
        "nav": NAV,
        "stats": stats,
        "business_name": str(business["name"]) if business else NONE,
        "address": f"{a['line1']}, {a['suburb']} {a['region']} {a['postcode']}, {a['country']}" if a else NONE,
        "currency": str(business["currency"]) if business else NONE,
        "time_zone": str(business["timeZone"]) if business else NONE,
        "job_status": job_status(state),
        "revision": str(int(state["revision"])) if "revision" in state else NONE,
        "job_board": expected_job_board(state),
    }
    if shown["level"] == "claim-site":
        claim = state["claim"]
        zones = {z.get("id"): z for z in claim.get("zones", []) if isinstance(z, dict)}
        shown["claim"] = expected_claim(claim)
        shown["zone_labels"] = {zid: (f"{zones[zid]['label']}\nwet area {int(zones[zid]['wetAreaPercent'])}% | dried {int(zones[zid]['dryingProgressPercent'])}%"
                                      if zid in zones else "") for zid in ZONES}
        return shown
    if shown["level"] == "job-site":
        shown["house"] = expected_house(state)
        return shown
    labels = {}
    areas = state.get("homeBase", {}).get("areas", []) if isinstance(state.get("homeBase"), dict) else []
    for area_id in AREAS:
        labels[area_id] = next((str(x.get("label", "")) for x in areas if isinstance(x, dict) and x.get("id") == area_id), "")
    shown["area_labels"] = labels
    return shown


# L3 Business tab (client/ui/business_panel.gd): the words it puts around what the service returns. No permission rule
# lives here: what an identity may do is asked of the service itself (service_permissions).
ROLE_LABELS = {"owner": "Owner", "senior-technician": "Senior technician", "administrator": "Administrator"}
ACTION_LABELS = {"add-person": "Add a person", "change-roles": "Change roles", "post-vacancy": "Post a vacancy",
                 "hire-candidate": "Hire", "read-people": "See the people list", "read-record-any": "Read any employment record",
                 "read-record-own": "Read your own employment record"}
STAFF_ROLES = ["senior-technician", "administrator"]  # world.schema.json StaffRole, in schema order


def role_text(roles):
    return ", ".join(ROLE_LABELS.get(str(r), str(r)) for r in roles) if isinstance(roles, list) else ""


def reply_notice(response):
    """What the Business tab shows for a command reply (RWBusinessPanel.show_reply)."""
    status, code, reason = int(response.get("status", 0)), str(response.get("code", "")), str(response.get("reason", ""))
    if code:
        return f"Refused: {code}" + (f" ({reason})" if reason else "")
    if 200 <= status < 300:
        return ""
    return "Not sent: no answer from the service" if status == 0 else f"Not done: HTTP {status}"


def expected_business(state, perms, notice):
    """L3 ACC-3a, ACC-3c, ACC-3d: what the Business tab must show for a service state and the service's GET /permissions
    answer for the acting identity. Every name, role, candidate and action comes from one of the two."""
    business = state.get("business") if isinstance(state.get("business"), dict) else {}
    people = [p for p in business.get("people", []) if isinstance(p, dict)] if isinstance(business.get("people"), list) else []
    actions = [str(a) for a in perms.get("actions", [])]
    name = next((str(p.get("name", "")) for p in people if p.get("id") == perms.get("personId")), "")
    vacancy = business.get("vacancy") if isinstance(business.get("vacancy"), dict) else None
    is_open = vacancy is not None and vacancy.get("status") == "open"
    return {
        "acting_as": f"Acting as: {name or perms.get('actor', NONE)} ({role_text(perms.get('roles'))})",
        "actions": [ACTION_LABELS.get(a, a) for a in actions],
        "people": [{"name": str(p.get("name", "")), "roles": role_text(p.get("roles"))} for p in people],
        "vacancy": f"Vacancy: {ROLE_LABELS.get(str(vacancy.get('role', '')), str(vacancy.get('role', '')))} ({vacancy.get('status', '')})" if vacancy else "",
        "candidates": [{"name": str(c.get("name", "")), "summary": str(c.get("summary", "")), "hire": "hire-candidate" in actions}
                       for c in vacancy.get("candidates", []) if isinstance(c, dict)] if is_open else [],
        "post": [f"Post a vacancy: {ROLE_LABELS[r]}" for r in STAFF_ROLES] if "post-vacancy" in actions and not is_open else [],
        "notice": notice,
    }


def check_business(name, cp, rec, got):
    """L3: a checkpoint that opens the Business tab must name the identity it acts as, and the tab must equal
    expected_business for the service state and the service's own permissions answer (replayed by service_permissions)."""
    if cp.get("open") != "Business":
        return []
    if "act_as" not in cp:
        return [f"checkpoint {name}: opens the Business tab without naming the identity it acts as"]
    perms = rec.get("service_permissions", {}).get(name)
    if not isinstance(perms, dict) or "problem" in perms or perms.get("actor") != cp["act_as"]:
        return [f"checkpoint {name}: no service permissions answer for {cp['act_as']} ({json.dumps(perms)})"]
    after = int(cp.get("after_action", 0))
    notice = reply_notice(rec["responses"][after - 1]) if cp.get("show_reply") is True and after >= 1 else ""
    want = expected_business(rec["states"][after], perms, notice)
    if check_completion._norm(got) != check_completion._norm(want):
        return [f"checkpoint {name}: display business = {json.dumps(got)}, service holds {json.dumps(want)}"]
    return []


def _http(url, body=None, headers=None):
    """(status, parsed JSON body) of one small request to the test service; a refusal status is returned, not raised."""
    req = urllib.request.Request(url, data=None if body is None else json.dumps(body).encode(), method="GET" if body is None else "POST",
                                 headers={"content-type": "application/json", **(headers or {})})
    try:
        with urllib.request.urlopen(req, timeout=10) as r:
            return r.status, json.loads(r.read() or b"null")
    except urllib.error.HTTPError as e:
        return e.code, json.loads(e.read() or b"null")


def service_permissions(url, spec, rec):
    """L3: for each checkpoint that acts as an identity, the service's own GET /permissions answer for that identity in the
    state of that checkpoint. The service is put in that state by replaying, as a fixture, the commands the run sent that
    the service accepted up to the checkpoint; the replayed state must equal the recorded state, or the answer is marked
    as a problem. Run after the film, on the same test service."""
    out = {}
    if not isinstance(rec.get("commands_sent"), list) or not isinstance(rec.get("responses"), list):
        return out  # a failed run's record holds no commands; check_completion rejects it
    for cp in spec.get("checkpoints", []):
        if "act_as" not in cp:
            continue
        after = int(cp.get("after_action", 0))
        accepted = [c for c, r in zip(rec["commands_sent"][:after], rec["responses"][:after])
                    if 200 <= int(r.get("status", 0)) < 300 and not r.get("replayed")]
        name = str(cp["name"])
        try:
            _http(url + "/test/reset", {})
            status, _ = _http(url + "/test/fixture", {"commands": accepted})
            _, world = _http(url + "/world")
            if status != 200 or check_completion._norm(world.get("state")) != check_completion._norm(rec["states"][after]):
                out[name] = {"problem": f"the replayed state (fixture HTTP {status}) differs from the recorded state"}
                continue
            status, body = _http(url + "/permissions", headers={"x-rw-actor": str(cp["act_as"])})
            out[name] = body if status == 200 and isinstance(body, dict) else {"problem": f"GET /permissions HTTP {status}"}
        except Exception as e:  # recorded as a problem for this checkpoint, never passed
            out[name] = {"problem": f"{type(e).__name__}: {e}"}
    return out


def l3_controls(spec, rec):
    """L3 (docs/checks/L3-exact-checks.md, controls that must go red): only for runs with Business tab checkpoints. Each
    forges one display snapshot and must be reported."""
    cps = {str(c["name"]): c for c in spec.get("checkpoints", []) if c.get("open") == "Business"}
    if not cps:
        return []
    out = []
    perms = rec.get("service_permissions", {})

    def caught(label, cp_name, edit):
        forged = copy.deepcopy(rec)
        ok = cp_name is not None and edit(forged["display"][cp_name]["business"]) is not False
        out.append((label, ok and any(f"checkpoint {cp_name}: display business" in p for p in check_display(spec, forged))))

    senior = next((n for n, c in cps.items() if "hire-candidate" not in perms.get(n, {}).get("actions", ["hire-candidate"])
                   and rec["display"][n]["business"]["candidates"]), None)

    def show_hire(b):
        for c in b["candidates"]:
            c["hire"] = True
    caught("Hire shown to the senior technician", senior, show_hire)
    first = next(iter(cps))
    caught("a person the service does not hold shown", first, lambda b: b["people"].append({"name": "Pat Nobody", "roles": "Owner"}))
    caught("a role the service does not hold shown", first,
           lambda b: False if len(b["people"]) < 2 else b["people"][1].update(roles="Owner"))
    limited = next((n for n in cps if "hire-candidate" not in perms.get(n, {}).get("actions", ["hire-candidate"])), None)
    caught("an action the service does not permit shown", limited, lambda b: b["actions"].append("Hire"))
    refused = next((n for n, c in cps.items() if c.get("show_reply") is True and rec["display"][n]["business"]["notice"]), None)
    caught("the refusal notice missing after NEG-3a", refused, lambda b: b.update(notice=""))
    return out


def check_display(spec, rec, table=STAT_SOURCES):
    """RUL-1: at every checkpoint the display equals the service state after that checkpoint's action, and every HUD stat's
    source record holds it. A HUD source missing problem while the HUD shows NONE for the same stat is intended."""
    problems = []
    display = rec.get("display")
    if not isinstance(display, dict):
        return ["record has no display snapshots"]
    for cp in spec.get("checkpoints", []):
        name = str(cp.get("name", ""))
        after = int(cp.get("after_action", 0))
        if name not in display:
            problems.append(f"checkpoint {name}: no display snapshot")
            continue
        state = rec["states"][after]
        want = expected_display(state, table)
        got = display[name]
        if cp.get("open") == "Business":
            problems += check_business(name, cp, rec, got.get("business"))
            want["business"] = got.get("business")  # compared by check_business; a missing tab is reported there
            if "business" not in got:
                problems.append(f"checkpoint {name}: display business is missing, the run opened the Business tab")
        for key in want:
            if key in SCOPED_LABELS:
                problems += check_scoped_labels(name, cp, got.get(key), want[key], key)
            elif check_completion._norm(got.get(key)) != check_completion._norm(want[key]):
                problems.append(f"checkpoint {name}: display {key} = {json.dumps(got.get(key))}, service holds {json.dumps(want[key])}")
        for key in got:
            if key not in want:
                problems.append(f"checkpoint {name}: display shows {key}, which the service does not hold")
        problems += [f"checkpoint {name}: " + m for m in missing_sources(state, table)]
    return problems


# The labels drawn in the 3D scene, which a camera view can leave out of its frame: display key -> (the checkpoint key
# that lists the labels the view frames, the noun used in problems, the ids). One rule serves both (check_scoped_labels).
SCOPED_LABELS = {
    "area_labels": ("labels_in_view", "area label", AREAS),  # L1 home base areas
    "zone_labels": ("zones_in_view", "zone label", ZONES),  # L2 claim site wet zones
}


def check_scoped_labels(name, cp, got, want, key):
    """Scene labels (L1 areas, L2 zones). RUL-1: a label on screen must read exactly what the service holds for it.
    ACC-1b: a checkpoint shows every label unless the run lists the labels its camera frames (labels_in_view for areas,
    zones_in_view for zones), as a close-up or a view with the roof on does; those must then be on screen. A label off
    screen reads as "" (RWScreenRead), which is not a value the service never held."""
    scope, noun, _ids = SCOPED_LABELS[key]
    if not isinstance(got, dict) or sorted(got) != sorted(want):
        return [f"checkpoint {name}: display {key} = {json.dumps(got)}, service holds {json.dumps(want)}"]
    problems = []
    for lid in want:
        if got[lid] != "" and got[lid] != want[lid]:
            problems.append(f"checkpoint {name}: {noun} {lid} shows {json.dumps(got[lid])}, service holds {json.dumps(want[lid])}")
    for lid in cp.get(scope, list(want)):
        if lid not in want or got.get(lid) != want[lid]:
            problems.append(f"checkpoint {name}: {noun} {lid} is not shown, service holds {json.dumps(want.get(lid))}")
    return problems


def check_film(spec, avi, cp_dir):
    problems = []
    frames = avi_frames(avi) if os.path.isfile(avi) else None
    if frames is None:
        problems.append("run.avi missing or not an AVI with a main header")
    elif frames[0] < MIN_FRAMES:
        problems.append(f"run.avi declares {frames[0]} frames, fewer than {MIN_FRAMES}")
    elif frames[1] != frames[0]:
        problems.append(f"run.avi declares {frames[0]} frames but holds {frames[1]} frame chunks")
    else:
        decoded, bad = film_decode(avi)
        if decoded != frames[1]:
            problems.append(f"run.avi holds {frames[1]} frame chunks but only {decoded} decode as a {WIDTH}x{HEIGHT} JPEG picture"
                            f" ({bad})")
    for cp in spec.get("checkpoints", []):
        problem = png_check(os.path.join(cp_dir, f"{cp.get('name', '')}.png"))
        if problem:
            problems.append(problem)
    return problems


def controls(spec, rec, avi, cp_dir, tmp):
    """Each control plants one defect and must be rejected for that reason. Returns [(label, behaved)]."""
    out = []
    forged = copy.deepcopy(rec)
    first = str(spec["checkpoints"][0]["name"])
    forged["display"][first]["business_name"] = "A Name The Service Never Held"
    out.append(("display shows a business name the service never held", any("business_name" in p for p in check_display(spec, forged))))
    forged = copy.deepcopy(rec)
    forged["display"][first]["stats"]["Reputation"] = "50"
    out.append(("display shows a stat value the service never held", any("display stats" in p for p in check_display(spec, forged))))
    forged = copy.deepcopy(rec)
    forged["display"][first]["bonus"] = "99"
    out.append(("display shows a field the service does not hold", any("does not hold" in p for p in check_display(spec, forged))))
    forged = copy.deepcopy(rec)
    del forged["display"][first]
    out.append(("checkpoint without a display snapshot", any("no display snapshot" in p for p in check_display(spec, forged))))
    # A1: only for runs with a library job card on screen.
    job_cp = next((str(c["name"]) for c in spec.get("checkpoints", [])
                   if rec["display"].get(str(c["name"]), {}).get("job_board", {}).get("card_title")), None)
    if job_cp:
        forged = copy.deepcopy(rec)
        forged["display"][job_cp]["job_board"]["stops_verdict"] = "Safety stops: Right."
        out.append(("job board shows a verdict the service never sent", any("display job_board" in p for p in check_display(spec, forged))))
        forged = copy.deepcopy(rec)
        forged["display"][job_cp]["job_board"]["holds_content"] = False
        out.append(("job board content outside its panel", any("display job_board" in p for p in check_display(spec, forged))))
    # A3: only for runs with a called decision on screen.
    decided_cp = next((str(c["name"]) for c in spec.get("checkpoints", [])
                       if "Source: " in rec["display"].get(str(c["name"]), {}).get("job_board", {}).get("decisions", "")), None)
    if decided_cp:
        forged = copy.deepcopy(rec)
        board = forged["display"][decided_cp]["job_board"]
        board["decisions"] = board["decisions"].replace("Not this one.", "Right.", 1) if "Not this one." in board["decisions"] \
            else board["decisions"].replace("Right.", "Not this one.", 1)
        out.append(("job board shows a decision verdict the service never sent",
                    any("display job_board" in p for p in check_display(spec, forged))))
    # A2c: only for runs with the job site on screen.
    house_cp = next((str(c["name"]) for c in spec.get("checkpoints", []) if rec["display"].get(str(c["name"]), {}).get("house")), None)
    if house_cp:
        forged = copy.deepcopy(rec)
        forged["display"][house_cp]["house"]["storeys"] += 1
        out.append(("job site shows a house the service's model does not describe", any("display house" in p for p in check_display(spec, forged))))
    out += scoped_label_controls(spec, rec, "area")
    out += scoped_label_controls(spec, rec, "zone")
    out += claim_controls(spec, rec)
    out += stat_source_controls(spec, rec)
    out += l3_controls(spec, rec)

    ctl = os.path.join(tmp, "checkpoints")
    shutil.copytree(cp_dir, ctl)
    os.remove(os.path.join(ctl, f"{first}.png"))
    out.append(("missing checkpoint frame", any("frame missing" in p for p in check_film(spec, avi, ctl))))
    png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH, HEIGHT, (40, 40, 40))
    out.append(("blank checkpoint frame", any("is blank" in p for p in check_film(spec, avi, ctl))))
    png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH // 2, HEIGHT // 2, (40, 40, 40))
    out.append(("checkpoint frame at the wrong resolution", any("expected 1920x1080" in p for p in check_film(spec, avi, ctl))))
    truncated = os.path.join(tmp, "run.avi")
    with open(avi, "rb") as src, open(truncated, "wb") as dst:
        dst.write(src.read(8192))
    out.append(("film truncated to its header", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
    with open(truncated, "wb") as dst:
        dst.write(b"not a film")
    out.append(("film that is not an AVI", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
    # Declared frames with empty payloads (review L1 round 1, note 11): a complete-looking AVI that holds no images.
    movi = b"".join(b"00dc" + struct.pack("<I", 0) for _ in range(MIN_FRAMES))
    hdrl = b"avih" + struct.pack("<I", 56) + struct.pack("<IIIIII", 33333, 0, 0, 0, MIN_FRAMES, 0) + bytes(32)
    body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
    with open(truncated, "wb") as dst:
        dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
    out.append(("film whose frame chunks hold no images", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
    # Bare JPEG markers with nothing between them (review L1 round 2, note 9).
    bare = b"\xff\xd8\xff\xd9"
    movi = b"".join(b"00dc" + struct.pack("<I", len(bare)) + bare for _ in range(MIN_FRAMES))
    body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
    with open(truncated, "wb") as dst:
        dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
    out.append(("film whose frame chunks hold bare JPEG markers", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
    # The markers the old check looked for, with padding between them and no segment structure (round 3, note 12).
    padded = b"\xff\xd8\xff\xc0" + bytes(600) + b"\xff\xda" + bytes(600) + b"\xff\xd9"
    movi = b"".join(b"00dc" + struct.pack("<I", len(padded)) + padded for _ in range(MIN_FRAMES))
    body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
    with open(truncated, "wb") as dst:
        dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
    out.append(("film whose frames hold JPEG markers around padding", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
    # Segments that chain but hold nothing: empty tables, a size-only frame header, padding for a scan (round 4, finding 1).
    hollow = (b"\xff\xd8\xff\xdb\x00\x02\xff\xc4\x00\x02\xff\xc0\x00\x07\x08" + struct.pack(">HH", HEIGHT, WIDTH)
              + b"\xff\xda\x00\x02" + bytes([0x55] * 1100) + b"\xff\xd9")
    write_film(truncated, hdrl, hollow)
    out.append(("film whose frames are hollow JPEG segments", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
    # A JPEG that decodes, at half the run resolution.
    write_film(truncated, hdrl, fake_jpeg(WIDTH // 2, HEIGHT // 2))
    out.append(("film whose frames are JPEGs at half the run resolution", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
    # A JPEG that decodes at the run resolution but whose scan is padding: no picture.
    write_film(truncated, hdrl, fake_jpeg(WIDTH, HEIGHT))
    out.append(("film whose frames decode but show no picture", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
    return out


# Control names per label kind. The area names are the ones L1 receipts already record.
SCOPED_LABEL_CONTROLS = {
    "area": ("area_labels", "full view missing an area label", "close-up showing a wrong label off its frame",
             "close-up missing a label in its frame"),
    "zone": ("zone_labels", "full view missing a zone label", "close-up showing a wrong zone label off its frame",
             "close-up missing a zone label in its frame"),
}


def scoped_label_controls(spec, rec, kind):
    """Scene labels (kind "area" for L1, "zone" for L2): a missing label in a full view, a wrong label off a scoped view's
    frame, and a missing label in a scoped view's frame must each be rejected. Only for checkpoints whose display holds
    those labels. Each control forges a label the service holds as non-empty, so blanking it is a real change (a view
    taken before any label exists, such as the start form, cannot test anything)."""
    key, full_name, off_name, in_name = SCOPED_LABEL_CONTROLS[kind]
    scope, noun, ids = SCOPED_LABELS[key]
    out = []
    held = [cp for cp in spec.get("checkpoints", []) if key in rec["display"].get(str(cp.get("name", "")), {})]

    def held_value(cp, lid):
        return expected_display(rec["states"][int(cp.get("after_action", 0))]).get(key, {}).get(lid, "")

    full = [(cp, lid) for cp in held if scope not in cp for lid in ids if held_value(cp, lid)]
    if full:
        cp, lid = full[0]
        forged = copy.deepcopy(rec)
        forged["display"][str(cp["name"])][key][lid] = ""
        out.append((full_name, any(f"{noun} {lid} is not shown" in p for p in check_display(spec, forged))))
    scoped = [cp for cp in held if scope in cp]
    off = [(cp, lid) for cp in scoped for lid in ids if lid not in cp[scope]]
    if off:
        cp, lid = off[0]
        forged = copy.deepcopy(rec)
        forged["display"][str(cp["name"])][key][lid] = "A Label The Service Never Held"
        out.append((off_name, any(f"{noun} {lid} shows" in p for p in check_display(spec, forged))))
    inside = [(cp, lid) for cp in scoped for lid in cp[scope] if held_value(cp, lid)]
    if inside:
        cp, lid = inside[0]
        forged = copy.deepcopy(rec)
        forged["display"][str(cp["name"])][key][lid] = ""
        out.append((in_name, any(f"{noun} {lid} is not shown" in p for p in check_display(spec, forged))))
    return out


def claim_controls(spec, rec):
    """L2 (docs/checks/L2-exact-checks.md, controls that must go red): only for runs with a claim-site checkpoint holding
    the decision card, and a home-base checkpoint after a completed claim. Each forges one display snapshot."""
    states = rec.get("states", [])
    card = next((c for c in spec.get("checkpoints", []) if level_for(states[int(c["after_action"])]) == "claim-site"
                 and states[int(c["after_action"])]["claim"].get("options")), None)
    after = next((c for c in spec.get("checkpoints", []) if level_for(states[int(c["after_action"])]) == "home-base"
                  and isinstance(states[int(c["after_action"])].get("claim"), dict)), None)
    if card is None or after is None:
        return []
    out = []
    name = str(card["name"])

    def caught(label, edit, needle):
        forged = copy.deepcopy(rec)
        edit(forged["display"][name], forged)
        out.append((label, any(needle in p for p in check_display(spec, forged))))

    caught("decision card showing five options", lambda d, f: d["claim"]["options"].append(dict(d["claim"]["options"][0])), "claim")
    caught("decision card showing three options", lambda d, f: d["claim"]["options"].pop(), "claim")
    caught("an effect value the service never sent", lambda d, f: d["claim"]["options"][0].update(cost="Cost: AUD 1"), "claim")
    boundary = next(i for i, o in enumerate(rec["display"][name]["claim"]["options"]) if o["boundary"])
    caught("the unsafe option's simulation-boundary mark hidden", lambda d, f: d["claim"]["options"][boundary].update(boundary=""), "claim")
    caught("the unsafe option shown with no consequence (NEG-2b)", lambda d, f: d["claim"]["options"][boundary].update(shown_consequence=""), "claim")
    caught("the home base shown at the claim checkpoint", lambda d, f: d.update(level="home-base"), "display level")
    before = next(int(c["after_action"]) for c in spec.get("checkpoints", []) if level_for(states[int(c["after_action"])]) == "home-base")
    old = expected_display(states[before])["stats"]
    forged = copy.deepcopy(rec)
    forged["display"][str(after["name"])]["stats"] = dict(old)
    # Vacuous if the claim left the stats unchanged: then the forgery equals the truth and the control proves nothing.
    changed = old != expected_display(states[int(after["after_action"])])["stats"]
    out.append(("home base after completion showing the pre-claim stats", changed and any("stats" in p for p in check_display(spec, forged))))
    return out


def single(state, name="synthetic"):
    """A one-checkpoint spec and record for a state the run never filmed, displaying what expected_display gives."""
    return {"checkpoints": [{"name": name, "after_action": 0}]}, {"states": [state], "display": {name: copy.deepcopy(expected_display(state))}}


def hud_table(text, name="STAT_SOURCES"):
    """The `name` literal of a client script's text, or None when the text holds no single one that parses as JSON."""
    found = re.findall(rf"^const {name} := (\{{.*\}})$", text, re.M)
    try:
        return json.loads(found[0]) if len(found) == 1 else None
    except ValueError:
        return None


def stat_source_controls(spec, rec):
    """SP-50a-2a-2a-2 (DR-004): the business holds Reputation and Business Credits, the person holds Capability and Industry
    Contribution. Each control first proves its unforged record passes with the real table, then forges one thing. None
    reassigns STAT_SOURCES: a reassigned table would let a later control pass on the wrong string."""
    out = []

    def state(business, person_stats):
        return {"schemaVersion": 2, "stage": "briefing", "revision": 4, "business": business, "person": {"stats": person_stats}}

    business = {"name": "Fictional Restorers Pty Ltd", "currency": "AUD", "timeZone": "Australia/Brisbane",
                "stats": {"reputation": 6, "businessCredits": 1650}}
    a6 = state(business, {"capability": 3, "industryContribution": 5, "reputation": 10})
    s, r = single(a6)
    base = check_display(s, r) == []
    want = expected_display(a6)["stats"] == {"Reputation": "6", "Business Credits": "1650", "Capability": "3", "Industry Contribution": "5"}
    r["display"]["synthetic"]["stats"]["Reputation"] = "10"
    out.append(("display shows the person's Reputation where the business holds it",
                base and want and any("display stats" in p for p in check_display(s, r))))

    s, r = single(a6)
    wrong = dict(STAT_SOURCES, capability="business")
    out.append(("a stat read from a record that does not hold it", check_display(s, r) == []
                and any("HUD source missing: Capability not in business" in p for p in check_display(s, r, wrong))))

    d43 = state(None, {"capability": 0, "industryContribution": 0, "reputation": 0})
    s, r = single(d43)
    base = check_display(s, r) == []
    want = expected_display(d43)["stats"] == {"Reputation": NONE, "Business Credits": NONE, "Capability": "0", "Industry Contribution": "0"}
    r["display"]["synthetic"]["stats"]["Capability"] = NONE
    out.append(("Capability hidden before a business exists (D43)", base and want and any("display stats" in p for p in check_display(s, r))))

    # A real filmed state and the HUD's real snapshot of it, then the person record nulled with the HUD showing NONE.
    cp = spec["checkpoints"][0]
    name = str(cp["name"])
    # The HUD stats only: an L3 checkpoint's Business tab needs the run's replies and permissions, which this one-state
    # record does not carry, so the tab and the keys that open it are left out.
    s = {"checkpoints": [{k: v for k, v in dict(cp, after_action=0).items() if k not in ("open", "act_as", "show_reply")}]}
    shown = {k: v for k, v in rec["display"][name].items() if k != "business"}
    filmed = {"states": [copy.deepcopy(rec["states"][int(cp["after_action"])])], "display": {name: copy.deepcopy(shown)}}
    ok = check_display(s, filmed) == []
    expected = {f"checkpoint {name}: HUD source missing: Capability not in person",
                f"checkpoint {name}: HUD source missing: Industry Contribution not in person"}
    for person in (None, {"stats": None}):
        forged = copy.deepcopy(filmed)
        forged["states"][0]["person"] = person
        forged["display"][name]["stats"].update({"Capability": NONE, "Industry Contribution": NONE})
        ok = ok and set(check_display(s, forged)) == expected
    out.append(("a null person record passed without a HUD source missing report", ok))

    with open(os.path.join(ROOT, "client", "ui", "hud.gd"), encoding="utf-8") as f:
        text = f.read()
    edited = text.replace('"capability": "person"', '"capability": "business"', 1)
    self_test = edited != text and hud_table(edited) is not None and hud_table(edited) != STAT_SOURCES
    out.append(("the HUD source table differs from STAT_SOURCES in client/ui/hud.gd", self_test and hud_table(text) == STAT_SOURCES))

    with open(os.path.join(ROOT, "client", "ui", "plain_status.gd"), encoding="utf-8") as f:
        text = f.read()
    edited = text.replace('"On site"', '"Briefing"', 1)
    self_test = hud_table(edited, "WORDS") not in (None, STATUS_WORDS)
    out.append(("the plain status words differ from client/ui/plain_status.gd",
                self_test and hud_table(text, "WORDS") == STATUS_WORDS and hud_table(text, "PRACTICE") == PRACTICE_WORDS))
    return out


def write_film(path, hdrl, payload):
    """An AVI of MIN_FRAMES copies of one frame payload; odd chunks are padded (RIFF rule)."""
    movi = b"".join(b"00dc" + struct.pack("<I", len(payload)) + payload + bytes(len(payload) & 1) for _ in range(MIN_FRAMES))
    body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
    with open(path, "wb") as dst:
        dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)


def fake_jpeg(width, height):
    """A baseline JPEG (tables, frame header, one scan of 1,100 padding bytes) that Godot decodes to a near-flat image; it
    shows the decoder check fails on size, and on content when the size is right."""
    dqt = b"\xff\xdb" + struct.pack(">H", 67) + b"\x00" + bytes([16] * 64)
    dht = b"\xff\xc4" + struct.pack(">H", 19) + b"\x00" + bytes(16)
    sof = b"\xff\xc0" + struct.pack(">HBHHB", 11, 8, height, width, 1) + b"\x01\x11\x00"
    sos = b"\xff\xda" + struct.pack(">HB", 8, 1) + b"\x01\x00\x00\x3f\x00"
    return b"\xff\xd8" + dqt + dht + sof + sos + bytes([0x55] * 1100) + b"\xff\xd9"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--service-dir", default=r"D:\Restoration World\rw-service")
    ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "L1"))
    ap.add_argument("run")
    a = ap.parse_args()
    a.out = os.path.abspath(os.path.expandvars(a.out))
    os.makedirs(a.out, exist_ok=True)
    run_file = os.path.abspath(a.run)
    name = os.path.splitext(os.path.basename(run_file))[0]
    with open(run_file, encoding="utf-8") as f:
        spec = json.load(f)
    summary = {"client_commit": rh.git_head(ROOT), "client_tree_clean": rh.tree_clean(ROOT),
               "service_commit": rh.git_head(a.service_dir), "service_tree_clean": rh.tree_clean(a.service_dir), "run": name,
               "film": {"fps": FPS, "resolution": f"{WIDTH}x{HEIGHT}", "note": "Movie Maker recording; record-keeping only, never a performance measure"}}

    perms = {}
    proc, url = rh.start_service(a.service_dir, "test", 8788)
    try:
        record = os.path.join(a.out, f"{name}.record.json")
        if os.path.exists(record):
            os.remove(record)
        attempts_before = len(json.loads(rh.fetch_evidence(url))["attempts"])
        r, avi, cp_dir = run_client_filmed(run_file, record, url, a.out)
        evidence = os.path.join(a.out, f"{name}.service-evidence.json")
        with open(evidence, "wb") as f:
            f.write(rh.fetch_evidence(url))
        # L3: what the service itself says each acting identity may do, asked after the evidence is saved (the replay adds
        # control attempts the completion check must not see).
        perms = (service_permissions(url, spec, json.load(open(record, encoding="utf-8")))
                 if os.path.exists(record) and any("act_as" in c for c in spec.get("checkpoints", [])) else {})
        with open(os.path.join(a.out, f"{name}.service-permissions.json"), "w", encoding="utf-8") as f:
            json.dump(perms, f, indent=2)
    finally:
        rh.stop(proc)

    problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
                if os.path.exists(record) else ["no record written"])
    rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
    if rec:
        rec["service_permissions"] = perms
    if not problems:
        problems += check_display(spec, rec)
    problems += check_film(spec, avi, cp_dir)
    # The film is kept on disk beside this summary, not in git (tens of MB); its hash and size bind it to this run.
    summary.update({"client_exit": r.returncode, "attempts_before": attempts_before, "problems": problems,
                    "avi_frames": avi_frames(avi) if os.path.isfile(avi) else None,
                    "avi_sha256": hashlib.sha256(open(avi, "rb").read()).hexdigest() if os.path.isfile(avi) else None,
                    "avi_bytes": os.path.getsize(avi) if os.path.isfile(avi) else None,
                    "checkpoints": {str(c.get("name")): os.path.join("checkpoints", f"{c.get('name')}.png") for c in spec.get("checkpoints", [])}})
    accepted = not problems
    print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
    # The whole client output is kept beside the summary, so a stalled run's RUN STEP, RUN BEAT and RUN WINDOW lines survive.
    with open(os.path.join(a.out, "client-output.txt"), "w", encoding="utf-8") as f:
        f.write(r.stdout + r.stderr)
    if r.returncode != 0:
        print("client output (tail):", (r.stdout + r.stderr)[-1500:])
        print("full client output:", os.path.join(a.out, "client-output.txt"))

    ok_controls = True
    if accepted:
        tmp = os.path.join(a.out, "control")
        shutil.rmtree(tmp, ignore_errors=True)
        os.makedirs(tmp)
        results = controls(spec, rec, avi, cp_dir, tmp)
        summary["controls"] = {label: behaved for label, behaved in results}
        for label, behaved in results:
            print(("PASS control: " if behaved else "FAIL control: ") + label)
            ok_controls &= behaved
        shutil.rmtree(tmp, ignore_errors=True)
    summary["verdict"] = "PASS" if accepted and ok_controls else "FAIL"
    with open(os.path.join(a.out, "level-run.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=2)
    print("LEVEL RUN:", summary["verdict"])
    return 0 if summary["verdict"] == "PASS" else 1


if __name__ == "__main__":
    sys.exit(main())
