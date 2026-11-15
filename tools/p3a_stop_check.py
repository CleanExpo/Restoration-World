"""Stop check for the P3-A fault runner: python tools/p3a_stop_check.py

Proves that killing a criteria run in the middle of a planted fault cannot leave that fault in the files. Two runs, each
in its own temporary copy of the client and tools folders (the real worktree is never the target):

  control  the runner as it was on origin/main at 26cc3e1, which wrote each fault into the file and put the original
           back afterwards. Killed mid-fault, it must leave at least one file changed, so this check is shown able to fail.
  subject  the runner in this worktree. Killed the same way, it must leave every file byte-identical. Then one more
           start of the runner must delete the temporary fault copy the killed run left behind.

"Mid-fault" means the runner's second Godot child is alive: the first is the clean suite, the second is the first
planted fault. The whole process tree is then killed (taskkill /T /F), as a stopped task would be.
Files compared: everything under client/ and tools/ except client/.godot, client/reports and __pycache__ (the engine
and Python write those). A file that is changed or deleted counts; a new file is printed but is not a planted fault.
The real worktree's client/ and tools/ are hashed before and after too and must be identical.

It also checks the rule that keeps copies out of the repository follows links: with TEMP set to a junction that points
into a test repository, copies_root() at HEAD must refuse, and the text-only version at 7187ae5 (the control) accepts.
Windows only.
"""
import ctypes
import hashlib
import os
import shutil
import subprocess
import sys
import threading
import time
from ctypes import wintypes

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import p3a_check as base  # noqa: E402

ROOT, GIT = base.ROOT, base.GIT
CONTROL_COMMIT = "26cc3e174bc1a8bb616c8c593df596d96d338118"
LEXICAL_COMMIT = "7187ae5f70c9ccb83a4c6c893345e9f569b5f836"  # copies_root compared path text only
RUNNER_FILES = ["tools/p3a_check.py", "tools/p3a_s1_check.py"]
CRITERION = "k1"
SKIP_DIRS = {".godot", "reports", "__pycache__"}
WAIT_LIMIT = 600


class _Entry(ctypes.Structure):
    _fields_ = [("dwSize", wintypes.DWORD), ("cntUsage", wintypes.DWORD), ("th32ProcessID", wintypes.DWORD),
                ("th32DefaultHeapID", ctypes.c_size_t), ("th32ModuleID", wintypes.DWORD), ("cntThreads", wintypes.DWORD),
                ("th32ParentProcessID", wintypes.DWORD), ("pcPriClassBase", ctypes.c_long), ("dwFlags", wintypes.DWORD),
                ("szExeFile", ctypes.c_wchar * 260)]


def children(pid):
    """(pid, exe name) of every live process whose parent is pid."""
    k = ctypes.windll.kernel32
    k.CreateToolhelp32Snapshot.restype = wintypes.HANDLE
    snap = k.CreateToolhelp32Snapshot(2, 0)  # TH32CS_SNAPPROCESS
    e = _Entry()
    e.dwSize = ctypes.sizeof(_Entry)
    out = []
    more = k.Process32FirstW(snap, ctypes.byref(e))
    while more:
        if e.th32ParentProcessID == pid:
            out.append((e.th32ProcessID, e.szExeFile))
        more = k.Process32NextW(snap, ctypes.byref(e))
    k.CloseHandle(snap)
    return out


def snapshot(top):
    """relative path -> sha256 for client/ and tools/ under top, without the folders the engine and Python write."""
    out = {}
    for part in ("client", "tools"):
        for b, dirs, files in os.walk(os.path.join(top, part)):
            dirs[:] = [d for d in dirs if d not in SKIP_DIRS]
            for f in files:
                p = os.path.join(b, f)
                out[os.path.relpath(p, top).replace("\\", "/")] = base.sha(p)
    return out


def changed(before, after):
    return sorted(p for p in before if after.get(p) != before[p])


def git_show(path, commit=CONTROL_COMMIT):
    p = subprocess.run([GIT, "-C", ROOT, "show", f"{commit}:{path}"], capture_output=True)
    if p.returncode != 0:
        raise SystemExit(f"FAIL: git show {commit[:7]}:{path}: {p.stderr.decode(errors='replace').strip()[:200]}")
    return p.stdout


def ask_copies_root(top, temp):
    """Run copies_root() of top/tools/p3a_check.py (whose repository is top) with TEMP and TMP set to temp."""
    env = dict(os.environ, TEMP=temp, TMP=temp)
    p = subprocess.run([sys.executable, "-c", "import sys; sys.path.insert(0, sys.argv[1]); import p3a_check; "
                        "print('copies at', p3a_check.copies_root())", os.path.join(top, "tools")],
                       env=env, capture_output=True, text=True, timeout=60)
    return p.returncode, (p.stdout + p.stderr).strip().splitlines()[-1:] or [""]


def link_guard(work):
    """A temp folder that is a junction into the repository must be refused (Codex review of 7187ae5, P1).
    Control: the text-only guard at 7187ae5 accepts it. Subject: the HEAD guard refuses it, and accepts a plain folder."""
    ok = True
    plain = os.path.join(work, "plain-temp")
    os.makedirs(plain)
    for label, commit in (("link control (text-only guard at 7187ae5)", LEXICAL_COMMIT), ("link subject (guard at HEAD)", None)):
        top = os.path.join(work, "link-control" if commit else "link-subject")
        os.makedirs(os.path.join(top, "tools"))
        os.makedirs(os.path.join(top, "client"))
        # made in advance: on this machine a new folder cannot be created THROUGH a junction (WinError 183), which would
        # make the control crash instead of showing the old guard accepting the path
        os.makedirs(os.path.join(top, base.COPIES))
        src = git_show("tools/p3a_check.py", commit) if commit else open(os.path.join(ROOT, "tools", "p3a_check.py"), "rb").read()
        with open(os.path.join(top, "tools", "p3a_check.py"), "wb") as f:
            f.write(src)
        link = top + "-junction"
        subprocess.run(["cmd", "/c", "mklink", "/J", link, top], capture_output=True)
        if not os.path.isdir(link):
            ok = base.step(f"{label}: junction made", False, link)
            continue
        try:
            code, tail = ask_copies_root(top, link)
        finally:
            os.rmdir(link)  # removes the junction itself, never what it points to
        refused = code != 0 and "refusing" in tail[0]
        if commit:
            accepted = code == 0 and tail[0].startswith("copies at") and tail[0].endswith(os.path.join("junction", base.COPIES))
            ok = base.step(f"{label}: accepts a junction into the repository (control flagged)", accepted,
                           f"exit {code}: {tail[0][:160]}") and ok
        else:
            ok = base.step(f"{label}: refuses a junction into the repository", refused, f"exit {code}: {tail[0][:160]}") and ok
            code, tail = ask_copies_root(top, plain)
            ok = base.step(f"{label}: accepts a plain temp folder", code == 0, f"exit {code}: {tail[0][:160]}") and ok
    return ok


def make_export(top, control):
    shutil.copytree(os.path.join(ROOT, "client"), os.path.join(top, "client"), ignore=shutil.ignore_patterns("reports"))
    shutil.copytree(os.path.join(ROOT, "tools"), os.path.join(top, "tools"), ignore=shutil.ignore_patterns("__pycache__"))
    if control:
        for rel in RUNNER_FILES:
            with open(os.path.join(top, rel), "wb") as f:
                f.write(git_show(rel))


def kill_mid_fault(top, label):
    """Start the runner in top, kill its tree while its second Godot child is alive. Returns (runner pid, output, ok)."""
    proc = subprocess.Popen([sys.executable, os.path.join(top, "tools", "p3a_s1_check.py"), CRITERION], cwd=top,
                            stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, encoding="utf-8", errors="replace")
    lines = []
    reader = threading.Thread(target=lambda: lines.extend(proc.stdout), daemon=True)
    reader.start()
    seen = []
    start = time.time()
    hit = False
    while time.time() - start < WAIT_LIMIT and proc.poll() is None:
        for pid, exe in children(proc.pid):
            if "godot" in exe.lower() and pid not in seen:
                seen.append(pid)
        if len(seen) >= 2 and any(pid == seen[1] for pid, _ in children(proc.pid)):
            hit = True
            break
        time.sleep(0.2)
    if hit:
        time.sleep(1.0)  # let the planted-fault run get under way
    subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
    proc.wait(timeout=60)
    reader.join(timeout=10)
    time.sleep(2.0)  # let Windows release file handles of the killed tree
    base.step(f"{label}: killed while a planted fault was running", hit,
              f"Godot children seen {len(seen)}, runner exit {proc.returncode}, waited {time.time() - start:.0f}s")
    if not hit:
        for ln in lines[-15:]:
            print("    " + ln.rstrip())
    return proc.pid, lines, hit


def main():
    if os.name != "nt":
        print("p3a_stop_check: Windows only (taskkill, Toolhelp snapshot)")
        return 2
    work = os.path.join(os.path.dirname(base.copies_root()), f"p3a-stop-check-{os.getpid()}")
    real_before = snapshot(ROOT)
    ok = True
    try:
        for label, control in (("control (runner at origin/main 26cc3e1)", True), ("subject (runner at HEAD)", False)):
            top = os.path.join(work, "control" if control else "subject")
            make_export(top, control)
            before = snapshot(top)
            pid, _lines, hit = kill_mid_fault(top, label)
            after = snapshot(top)
            diff = changed(before, after)
            new = sorted(set(after) - set(before))
            if control:
                ok = base.step(f"{label}: a file is left changed (control flagged)", hit and bool(diff),
                               f"{len(diff)} changed: {diff[:3]}") and ok
            else:
                ok = base.step(f"{label}: every file byte-identical", hit and not diff,
                               f"{len(diff)} changed of {len(before)} files{': ' + str(diff[:3]) if diff else ''}") and ok
                left = [n for n in os.listdir(base.copies_root()) if n.startswith(f"{pid}-")]
                ok = base.step(f"{label}: the killed run left its fault copy", bool(left), f"{left[:2]}") and ok
                subprocess.run([sys.executable, "-c", "import sys; sys.path.insert(0, sys.argv[1]); import p3a_check; "
                                "p3a_check.sweep_copies()", os.path.join(top, "tools")], capture_output=True, timeout=120)
                gone = [n for n in left if os.path.exists(os.path.join(base.copies_root(), n))]
                ok = base.step(f"{label}: the next run deletes that copy", bool(left) and not gone,
                               f"{len(gone)} of {len(left)} still there") and ok
            if new:
                print(f"    note, new files (not counted): {new[:5]}")
        ok = link_guard(work) and ok
    finally:
        shutil.rmtree(work, ignore_errors=True)
    real_diff = changed(real_before, snapshot(ROOT))
    ok = base.step("real worktree client/ and tools/ unchanged", not real_diff, f"{len(real_diff)} changed {real_diff[:3]}") and ok
    print(f"p3a_stop_check: {'PASS' if ok else 'FAIL'}")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
