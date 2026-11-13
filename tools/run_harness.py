"""Run scripted harness runs end to end and check each completion record.

For each run file: start the ISOLATED TEST service (loopback), run the debug client headless with the
run file, then accept or reject the completion record with check_completion.py.
Also runs one control: the same client pointed at a LIVE service must refuse to run (privileged controls
target the isolated test service only).

Usage: python tools/run_harness.py [--service-dir "D:\\Restoration World\\rw-service"] [--out receipts/phase4] run1.json ...
"""
import argparse
import json
import os
import shutil
import subprocess
import sys
import time
import urllib.error
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLIENT = os.path.join(ROOT, "client")
# The done gate runs recipes with a System32-only PATH and no APPDATA, so PATH lookups fall back to where WinGet and the
# Node installer put things (USERPROFILE survives the gate's environment filter).
GODOT = shutil.which("godot_console") or os.path.join(os.environ.get("USERPROFILE", ""),
                                                        "AppData", "Local", "Microsoft", "WinGet", "Links", "godot_console.exe")
# The Node installer's folder, or the link nvm-windows keeps pointing at its active version.
NODE_DIR = next((d for d in ("C:/Program Files/nodejs", "C:/nvm/nodejs") if os.path.isfile(os.path.join(d, "node.exe"))),
                "C:/Program Files/nodejs")
GIT = shutil.which("git") or "C:/Program Files/Git/cmd/git.exe"


def tool_env():
    """The environment for node-based tools (tsx.cmd, vitest.cmd, tsc.cmd call `node` by name): PATH gains the Node install
    directory when `node` is not already on it."""
    env = dict(os.environ)
    if shutil.which("node") is None and os.path.isfile(os.path.join(NODE_DIR, "node.exe")):
        env["PATH"] = env.get("PATH", "") + os.pathsep + NODE_DIR
    return env
sys.path.insert(0, os.path.join(ROOT, "tools"))
import check_completion  # noqa: E402


def start_service(service_dir, mode, port):
    web = os.path.join(service_dir, "apps", "web")
    tsx = os.path.join(web, "node_modules", ".bin", "tsx.cmd")
    proc = subprocess.Popen([tsx, "src/lib/restoration-world/service/serve.ts", "--mode", mode, "--port", str(port)],
                            cwd=web, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, shell=False, env=tool_env())
    url = f"http://127.0.0.1:{port}"
    for _ in range(100):
        try:
            with urllib.request.urlopen(url + "/health", timeout=1) as r:
                health = json.load(r)
                if health.get("mode") == mode:
                    return proc, url
        except OSError:
            time.sleep(0.3)
    proc.kill()
    raise SystemExit(f"{mode} service did not start")


def stop(proc):
    subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)


def fetch_evidence(url, tries=5):
    # A read-only GET of a log that no longer changes once the client has exited, so asking again cannot change what is
    # checked. On 21/10/2026 the answer (131 KB) stalled on this machine's loopback: the service had sent it and closed
    # (its socket CLOSING), yet no bytes reached the reader for 20 s or more, and a fresh request then answered in
    # 0.00 s. Each stall is logged, not hidden; the last one is raised.
    for attempt in range(1, tries + 1):
        try:
            with urllib.request.urlopen(url + "/test/evidence", timeout=10) as resp:
                return resp.read()
        except (TimeoutError, urllib.error.URLError) as e:
            print(f"evidence fetch stalled (try {attempt} of {tries}): {e}", file=sys.stderr)
            if attempt == tries:
                raise


def run_client(run_file, record, service_url):
    args = [GODOT, "--headless", "--path", CLIENT, "--", f"--rw-run={run_file}", f"--rw-record={record}",
            f"--rw-test-service={service_url}"]
    return subprocess.run(args, capture_output=True, text=True, timeout=180)


def tree_clean(path):
    """True when nothing tracked or untracked differs from HEAD, receipts and the done-gate state aside. Recorded beside the
    commit hash so evidence names the code it was made from (review L1 round 1, finding 6)."""
    r = subprocess.run([GIT, "-C", path, "status", "--porcelain", "--untracked-files=all", "--", ".",
                        ":(exclude)receipts", ":(exclude).claude/done"], capture_output=True, text=True)
    return r.returncode == 0 and r.stdout.strip() == ""


def git_head(path):
    r = subprocess.run([GIT, "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True)
    return r.stdout.strip()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--service-dir", default=r"D:\Restoration World\rw-service")
    ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
    ap.add_argument("runs", nargs="+")
    a = ap.parse_args()
    a.out = os.path.abspath(a.out)  # Godot resolves relative paths differently; always pass absolute ones.
    os.makedirs(a.out, exist_ok=True)
    summary = {"client_commit": git_head(ROOT), "service_commit": git_head(a.service_dir), "runs": {}}
    ok_all = True

    proc, url = start_service(a.service_dir, "test", 8788)
    try:
        for run_file in a.runs:
            run_file = os.path.abspath(run_file)
            name = os.path.splitext(os.path.basename(run_file))[0]
            record = os.path.join(a.out, f"{name}.record.json")
            if os.path.exists(record):
                os.remove(record)
            # The service is shared across runs, so note how many attempts it has logged BEFORE this client launches:
            # every attempt after that point belongs to this run and must be accounted for by the checker.
            attempts_before = len(json.loads(fetch_evidence(url))["attempts"])
            # Fresh service state per run comes from the run's own setup (goto), via ordinary commands.
            r = run_client(run_file, record, url)
            # Independent evidence, fetched by the harness (not the client) straight from the service.
            evidence = os.path.join(a.out, f"{name}.service-evidence.json")
            with open(evidence, "wb") as f:
                f.write(fetch_evidence(url))
            problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
                        if os.path.exists(record) else ["no record written"])
            accepted = not problems
            ok_all &= accepted
            summary["runs"][name] = {"client_exit": r.returncode, "accepted": accepted, "attempts_before": attempts_before,
                                     "problems": problems}
            print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
    finally:
        stop(proc)

    # Control: a live service must be refused by the debug client (exit 2, error recorded).
    proc, url = start_service(a.service_dir, "live", 8789)
    try:
        record = os.path.join(a.out, "control-live-service.record.json")
        r = run_client(os.path.abspath(a.runs[0]), record, url)
        rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
        refused = r.returncode == 2 and "not the isolated test service" in str(rec.get("error", ""))
        ok_all &= refused
        summary["control_live_service_refused"] = refused
        print(("PASS " if refused else "FAIL ") + "control: debug client refuses to run against a live service")
    finally:
        stop(proc)

    summary["verdict"] = "PASS" if ok_all else "FAIL"
    with open(os.path.join(a.out, "run-harness.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=2)
    print("RUN HARNESS:", summary["verdict"])
    return 0 if ok_all else 1


if __name__ == "__main__":
    sys.exit(main())
