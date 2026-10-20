"""Runs the service worktree's check.cmd (vitest + strict tsc) with node reachable.

The done gate runs recipes with a System32-only PATH, where check.cmd's vitest.cmd and tsc.cmd cannot find `node`;
this wrapper adds the Node directory (tools/run_harness.tool_env) and forwards the exit code unchanged.

Usage: python tools/service_check.py [--service-dir "D:/Restoration World/rw-service"]
"""
import argparse
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import run_harness  # noqa: E402

CHECK = os.path.join("apps", "web", "src", "lib", "restoration-world", "service", "check.cmd")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--service-dir", default=r"D:\Restoration World\rw-service")
    a = ap.parse_args()
    cmd = os.path.join(a.service_dir, CHECK)
    if not os.path.isfile(cmd):
        print("service check script not found:", cmd)
        return 2
    r = subprocess.run(["cmd", "/c", cmd], env=run_harness.tool_env(), timeout=900)
    return r.returncode


if __name__ == "__main__":
    sys.exit(main())
