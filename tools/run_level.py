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

Usage: python tools/run_level.py client/harness/runs/l1-home-base.json [--service-dir D:\\ug-wt-rw-service] [--out receipts/L1]
exit 0 = ACCEPTED and every control behaved, 1 = otherwise
"""
import argparse
import copy
import hashlib
import json
import os
import shutil
import struct
import subprocess
import sys

import zlib

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))
import check_completion  # noqa: E402
import run_harness as rh  # noqa: E402

WIDTH, HEIGHT, FPS = 1920, 1080, 30
MIN_FRAMES = 60           # two seconds of film at FPS
MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
NONE = "-"
NAV = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
STATS = {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
AREAS = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]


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
    return subprocess.run(args, capture_output=True, text=True, timeout=600), avi, cp_dir


def avi_frames(path):
    """(declared, present, jpeg): dwTotalFrames from the AVI main header, the video frame chunks actually present in the
    movi list, and how many of those carry a JPEG image of the run resolution (jpeg_image; Movie Maker writes MJPEG, so an
    empty payload, bare markers, markers around padding or a frame of another size is not a frame of this film).
    None if the file is not an AVI with a main header. A header alone proves nothing: a film cut after its
    header still declares every frame, so the chunks are counted."""
    try:
        with open(path, "rb") as f:
            data = f.read()
    except OSError:
        return None
    if len(data) < 12 or data[:4] != b"RIFF" or data[8:12] != b"AVI ":
        return None
    declared, present, jpeg, pos = None, 0, 0, 12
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
                        payload = data[inner + 8:inner + 8 + sub_size]
                        if jpeg_image(payload, WIDTH, HEIGHT):
                            jpeg += 1
                    inner += 8 + sub_size + (sub_size & 1)
        pos += 8 + size + (size & 1)
    return None if declared is None else (declared, present, jpeg)


def jpeg_image(payload, width, height):
    """True if payload has the structure of a JPEG image width x height: the start marker, then marker segments whose
    declared lengths chain exactly (among them a quantisation table, a Huffman table and a frame header SOF0/1/2 carrying
    that size), at least one scan (SOS) followed by at least 1 KiB of entropy-coded data in total, and the end marker.
    Nothing is decoded; this is the structure a JPEG writer cannot leave out, so markers with padding between them fail
    (review L1 round 3, note 12). Bytes after the end marker (chunk padding) are ignored."""
    if len(payload) < 1024 or payload[:2] != b"\xff\xd8":
        return False
    pos, seen, size, entropy = 2, set(), None, 0
    while pos + 2 <= len(payload):
        if payload[pos] != 0xFF:
            return False
        marker = payload[pos + 1]
        if marker == 0xD9:
            return {"DQT", "DHT", "SOF", "SOS"} <= seen and size == (width, height) and entropy >= 1024
        if marker == 0xFF:  # fill byte before a marker
            pos += 1
            continue
        if marker in (0x01, 0xD8) or 0xD0 <= marker <= 0xD7:  # standalone markers carry no length
            pos += 2
            continue
        if pos + 4 > len(payload):
            return False
        length = struct.unpack(">H", payload[pos + 2:pos + 4])[0]
        if length < 2 or pos + 2 + length > len(payload):
            return False
        seg = payload[pos + 4:pos + 2 + length]
        if marker == 0xDB:
            seen.add("DQT")
        elif marker == 0xC4:
            seen.add("DHT")
        elif marker in (0xC0, 0xC1, 0xC2):
            if len(seg) < 5:
                return False
            size = (struct.unpack(">H", seg[3:5])[0], struct.unpack(">H", seg[1:3])[0])
            seen.add("SOF")
        pos += 2 + length
        if marker == 0xDA:
            seen.add("SOS")
            start = pos
            while pos + 1 < len(payload) and not (payload[pos] == 0xFF and payload[pos + 1] != 0 and not 0xD0 <= payload[pos + 1] <= 0xD7):
                pos += 1
            entropy += pos - start
    return False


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


def expected_display(state):
    """What the HUD and area labels must show for a service state: every value from the state, NONE where the state holds none."""
    business = state.get("business") if isinstance(state.get("business"), dict) else None
    stats = {label: (str(int(business["stats"][key])) if business and isinstance(business.get("stats"), dict) and key in business["stats"] else NONE)
             for key, label in STATS.items()}
    a = business.get("address") if business and isinstance(business.get("address"), dict) else None
    labels = {}
    areas = state.get("homeBase", {}).get("areas", []) if isinstance(state.get("homeBase"), dict) else []
    for area_id in AREAS:
        labels[area_id] = next((str(x.get("label", "")) for x in areas if isinstance(x, dict) and x.get("id") == area_id), "")
    return {
        "nav": NAV,
        "stats": stats,
        "business_name": str(business["name"]) if business else NONE,
        "address": f"{a['line1']}, {a['suburb']} {a['region']} {a['postcode']}, {a['country']}" if a else NONE,
        "currency": str(business["currency"]) if business else NONE,
        "time_zone": str(business["timeZone"]) if business else NONE,
        "stage": str(state.get("stage", NONE)),
        "revision": str(int(state["revision"])) if "revision" in state else NONE,
        "area_labels": labels,
    }


def check_display(spec, rec):
    """RUL-1: at every checkpoint the display equals the service state after that checkpoint's action."""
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
        want = expected_display(rec["states"][after])
        got = display[name]
        for key in want:
            if check_completion._norm(got.get(key)) != check_completion._norm(want[key]):
                problems.append(f"checkpoint {name}: display {key} = {json.dumps(got.get(key))}, service holds {json.dumps(want[key])}")
        for key in got:
            if key not in want:
                problems.append(f"checkpoint {name}: display shows {key}, which the service does not hold")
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
    elif frames[2] != frames[1]:
        problems.append(f"run.avi holds {frames[1]} frame chunks but only {frames[2]} carry a JPEG image at {WIDTH}x{HEIGHT} "
                        "(marker segments that chain, tables, frame header, a scan with data, end marker)")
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
    out.append(("display shows a stat value the service never held", any("stats" in p for p in check_display(spec, forged))))
    forged = copy.deepcopy(rec)
    forged["display"][first]["bonus"] = "99"
    out.append(("display shows a field the service does not hold", any("does not hold" in p for p in check_display(spec, forged))))
    forged = copy.deepcopy(rec)
    del forged["display"][first]
    out.append(("checkpoint without a display snapshot", any("no display snapshot" in p for p in check_display(spec, forged))))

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
    # A well-formed JPEG structure at half the run resolution.
    small = fake_jpeg(WIDTH // 2, HEIGHT // 2)
    assert jpeg_image(fake_jpeg(WIDTH, HEIGHT), WIDTH, HEIGHT), "the synthetic JPEG at the run resolution must pass jpeg_image"
    movi = b"".join(b"00dc" + struct.pack("<I", len(small)) + small + bytes(len(small) & 1) for _ in range(MIN_FRAMES))  # RIFF pads odd chunks
    body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
    with open(truncated, "wb") as dst:
        dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
    out.append(("film whose frames are JPEGs at half the run resolution", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
    return out


def fake_jpeg(width, height):
    """A structurally complete baseline JPEG (tables, frame header, one scan of 1,100 entropy bytes) that decodes to nothing
    useful; it exists so the structure check can be shown to fail on size alone."""
    dqt = b"\xff\xdb" + struct.pack(">H", 67) + b"\x00" + bytes([16] * 64)
    dht = b"\xff\xc4" + struct.pack(">H", 19) + b"\x00" + bytes(16)
    sof = b"\xff\xc0" + struct.pack(">HBHHB", 11, 8, height, width, 1) + b"\x01\x11\x00"
    sos = b"\xff\xda" + struct.pack(">HB", 8, 1) + b"\x01\x00\x00\x3f\x00"
    return b"\xff\xd8" + dqt + dht + sof + sos + bytes([0x55] * 1100) + b"\xff\xd9"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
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
    finally:
        rh.stop(proc)

    problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
                if os.path.exists(record) else ["no record written"])
    rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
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
    if r.returncode != 0:
        print("client output (tail):", (r.stdout + r.stderr)[-1500:])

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
