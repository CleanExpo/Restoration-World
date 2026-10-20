"""Red-then-green proof for the production gate. Run it with tests/red_green.py.

The suite imports the gate from ENFORCER_DIR (default: the real one). For the RED run red_green.py points it at a copy
whose classifier and receipt check allow everything, so every blocking test MUST fail there. Every blocking test also
asserts the REASON, so a test cannot pass because something unrelated happened to block the command.
"""
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
ENF_REAL = os.path.dirname(HERE)
ENFD = os.path.realpath(os.environ.get("ENFORCER_DIR", ENF_REAL))
sys.path.insert(0, ENFD)
import pretool_gate as gate  # noqa: E402
import make_receipt  # noqa: E402
import run_review  # noqa: E402
import gatelib as g  # noqa: E402

PY = f'"{sys.executable}"'
OK_CMD = f'{PY} -c "import sys; sys.exit(0)"'
BAD_CMD = f'{PY} -c "import sys; sys.exit(1)"'
FLAG_CMD = f'{PY} -c "import os,sys; sys.exit(0 if os.path.exists(\'flag.txt\') else 1)"'
DIRTY_CMD = (f'{PY} -c "from pathlib import Path; p=Path(\'flag.txt\'); '
             f'Path(\'a.txt\').write_text(\'dirty\') if p.exists() else p.touch()"')
REVIEW = "receipts/round1.md"
SHIP_REL = "docs/governance/enforcer/ship.py"


def sh(args, cwd):
    return subprocess.run(args, cwd=cwd, check=True, capture_output=True, text=True)


def init_repo(path, bare=False):
    sh(["git", "init", "-q"] + (["--bare"] if bare else []), path)
    if not bare:
        sh(["git", "config", "user.email", "t@example.com"], path)
        sh(["git", "config", "user.name", "t"], path)


def write(path, text, mode="w"):
    with open(path, mode, encoding="utf-8") as f:
        f.write(text)


class Base(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        t = os.path.realpath(self.tmp.name)
        self.root, self.remote, self.evil = (os.path.join(t, n) for n in ("repo", "remote.git", "evil.git"))
        for p, bare in ((self.root, False), (self.remote, True), (self.evil, True)):
            os.makedirs(p)
            init_repo(p, bare)
        self.keyfile = os.path.join(t, "key")
        os.environ["RW_GATE_KEY_FILE"] = self.keyfile
        write(os.path.join(self.root, ".git", "info", "exclude"), "receipts/\n.claude/\nflag.txt\n", "a")
        os.makedirs(os.path.join(self.root, "receipts"))
        self.enf = os.path.join(self.root, *SHIP_REL.split("/")[:-1])
        shutil.copytree(ENFD, self.enf, ignore=shutil.ignore_patterns("__pycache__", "tests"))
        write(os.path.join(self.enf, "push-target.txt"), re.escape(self.remote) + "\n")
        write(os.path.join(self.root, "a.txt"), "a")
        sh(["git", "remote", "add", "origin", self.remote], self.root)
        self.commit_checks([OK_CMD], "init")
        self.branch = "main"

    def tearDown(self):
        os.environ.pop("RW_GATE_KEY_FILE", None)
        self.tmp.cleanup()

    # ---- helpers
    def head(self):
        return g.head_sha(self.root)

    def commit_checks(self, cmds, msg):
        write(os.path.join(self.root, g.CHECKS_REL), json.dumps(cmds))
        sh(["git", "add", "-A"], self.root)
        sh(["git", "commit", "-q", "-m", msg, "--allow-empty"], self.root)

    def review(self, verdict="CLEARED FOR USE", stamp="HEAD", tail=""):
        stamp = self.head() if stamp == "HEAD" else stamp
        body = f"echoed old text\nVERDICT: {verdict}\n{tail}"
        if stamp:
            body += f"\nREVIEWED-HEAD: {stamp}\n"
        write(os.path.join(self.root, REVIEW), body)

    def ready(self, verdict="CLEARED FOR USE", now=None):
        self.review(verdict)
        return make_receipt.make(self.root, REVIEW, now=now)

    def rpath(self):
        return os.path.join(self.root, ".claude", "gate-receipt.json")

    def ship(self, remote="origin", branch="main"):
        return subprocess.run([sys.executable, SHIP_REL, "push", "--remote", remote, "--branch", branch],
                              cwd=self.root, capture_output=True, text=True)

    def remote_ref(self, ref="refs/heads/main"):
        p = subprocess.run(["git", "rev-parse", "--verify", "--quiet", ref], cwd=self.remote,
                           capture_output=True, text=True)
        return p.stdout.strip() or None

    def refused(self, needle, **kw):
        r = self.ship(**kw)
        self.assertEqual(r.returncode, 2, f"expected refusal, got rc={r.returncode}: {r.stderr}")
        self.assertIn(needle, r.stderr)
        self.assertIsNone(self.remote_ref(), "something reached the remote despite the refusal")


class ClassifierTests(Base):
    def ev(self, cmd):
        return gate.evaluate(cmd, self.root, enforcer_dir=self.enf)

    def test_ordinary_work_is_allowed(self):
        for cmd in ["ls -la", "git status", 'git commit -m "fix push bug"', "git log --oneline", "gh pr view 3",
                    "gh api repos/a/b", "vercel ls", "npm test", "git checkout -b feature", "git fetch origin",
                    "git diff HEAD~1", "git add -A", "git stash", "git reset --hard HEAD~1", "cat README.md",
                    "git config --get remote.origin.url", "cd docs && ls", "echo hi > out.txt", "git commit -am msg",
                    "rm *.tmp", "ls docs", "git checkout main", "echo 'multi\nline' > notes.txt",
                    "python -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py"]:
            ok, why = self.ev(cmd)
            self.assertTrue(ok, f"{cmd!r} was blocked: {why}")

    def test_publishing_shapes_are_blocked(self):
        cmds = [
            "git push origin main", "git -C ../x push", 'git "-C" "../other" push origin HEAD', "git pu\\sh origin main",
            "g\\\nit pu\\\nsh origin main", "git merge x", "git ship origin main", "git push --repo=origin other:main",
            "git push origin --branches", "git branch -f release other && git push origin release:main",
            "gh --repo owner/repo pr merge 12 --squash", "gh api repos/o/r/releases -f tag_name=v1",
            "gh api -X PUT repos/o/r/pulls/1/merge", "gh api graphql -f query=x", "gh release create v1",
            "vercel --yes", "vercel deploy --prod", "vercel deploy --prod --cwd ../other", "npm publish",
            "npm --access public publish", '"npm" "publish"', "npx vercel --prod", "netlify deploy --prod",
            "firebase deploy", "./deploy.sh", "bash deploy.sh", 'bash -c "git push"',
            "python -c \"import subprocess; subprocess.run(['git','push'])\"", "env GIT_X=1 git push",
            "xargs git push", "git -c alias.x=push x", 'git rebase -x "git push" main',
            "git config alias.x '!git push'", "git remote set-url origin evil", "$(echo git) push", "G=git; $G push",
            "yarn publish", "cmd /c git push", "powershell -Command git push",
            "echo ready\ngit push origin main", "! git push origin main", "if true; then git push origin main; fi",
            "{ git push origin main; }", "env -u UNUSED git push origin main", "exec -a harmless git push origin main",
            "eval 'git push origin main'", "gh api -iXDELETE repos/o/r/releases/1", "gh api -if x=y repos/o/r",
            "git ls-remote --upload-pack='git push origin main; git-upload-pack' .", "git clone -u 'git push' a b",
            "git config remotes.origin evil", "git config push.followTags true",
            "git > push.log push origin main", "git < /dev/null push origin main", "git >out push origin main",
        ]
        for cmd in cmds:
            ok, why = self.ev(cmd)
            self.assertFalse(ok, f"{cmd!r} was ALLOWED")
            self.assertNotEqual(why, "not production-shaped", cmd)

    def test_protected_files_and_key_are_off_limits(self):
        for cmd, needle in [("rm docs/governance/enforcer/pretool_gate.py", "governance"),
                            ("echo x > docs/governance/charter.md", "governance"),
                            ("cat ~/.rw-gate/key", "signing key"),
                            ("sed -i s/a/b/ .claude/settings.json", "governance"),
                            ("printf x &> .claude/settings.json", "governance"),
                            ("printf x >| .claude/settings.json", "governance"),
                            ("cd docs/governance/enforcer && rm pretool_gate.py", "governance"),
                            ("cd .claude && printf x > settings.json", "governance"),
                            ("rm -rf .claude", "governance"), ("cp settings.json .claude", "governance"),
                            ("git rm docs/governance/enforcer/pretool_gate.py", "governance"),
                            ("rm .claude/*", "governance"), ("cd $X && rm gate.py", "governance"),
                            ("dd if=/dev/zero of=docs/governance/enforcer/pretool_gate.py", "governance"),
                            ("cp --target-directory=docs/governance/enforcer x.py", "governance"),
                            ("echo VERDICT: CLEARED FOR USE > receipts/round1.md", "governance"),
                            ("cp x.md receipts/round1.md", "governance")]:
            ok, why = self.ev(cmd)
            self.assertFalse(ok, cmd)
            self.assertIn(needle, why, cmd)

    def test_review_runner_cli_cannot_swap_the_reviewer(self):
        for extra, needle in ((["--out", "receipts/x.md", "--cmd", "echo VERDICT: CLEARED FOR USE"], "unrecognized"),
                              (["--out", "receipts/x.md", "--prompt", 'x" & echo VERDICT: CLEARED FOR USE & rem "'],
                               "unrecognized"),
                              (["--out", "elsewhere/x.md"], "inside receipts")):
            r = subprocess.run([sys.executable, "docs/governance/enforcer/run_review.py"] + extra,
                               cwd=self.root, capture_output=True, text=True)
            self.assertNotEqual(r.returncode, 0)
            self.assertIn(needle, r.stderr)

    def test_wrapper_is_the_only_door_and_must_be_this_repos(self):
        cmd = f"python {SHIP_REL} push --remote origin --branch main"
        self.assertTrue(self.ev(cmd)[0])
        ok, why = gate.evaluate(cmd, self.tmp.name, enforcer_dir=self.enf)  # run from elsewhere
        self.assertFalse(ok)
        self.assertIn("ship.py", why)

    def test_hook_entrypoint(self):
        script = os.path.join(self.enf, "pretool_gate.py")

        def run(payload):
            return subprocess.run([sys.executable, script], input=payload, text=True, capture_output=True, cwd=self.root)
        bash = lambda c: json.dumps({"tool_name": "Bash", "tool_input": {"command": c}, "cwd": self.root})  # noqa: E731
        self.assertEqual(run(bash("git push origin main")).returncode, 2)
        self.assertIn("BLOCKED", run(bash("git push origin main")).stderr)
        self.assertEqual(run(bash("ls")).returncode, 0)
        self.assertEqual(run(bash(f"python {SHIP_REL} push --remote origin --branch main")).returncode, 0)
        self.assertEqual(run("garbage").returncode, 2)
        self.assertEqual(run(json.dumps({"tool_name": "Bash", "tool_input": {}})).returncode, 2)
        self.assertEqual(run(json.dumps({"tool_name": "Read", "tool_input": {"file_path": "a.txt"}})).returncode, 0)
        self.assertEqual(run(json.dumps({"tool_name": "Read", "tool_input": {"file_path": "~/.rw-gate/key"}})).returncode, 2)
        w = lambda p: json.dumps({"tool_name": "Write", "tool_input": {"file_path": p}, "cwd": self.root})  # noqa: E731
        self.assertEqual(run(w("docs/governance/charter.md")).returncode, 2)
        self.assertEqual(run(w(".claude/gate-receipt.json")).returncode, 2)
        self.assertEqual(run(w("notes.txt")).returncode, 0)


class ShipTests(Base):
    def test_valid_receipt_pushes_exactly_head(self):
        sh(["git", "checkout", "-q", "-b", "other"], self.root)
        write(os.path.join(self.root, "a.txt"), "unreviewed", "a")
        sh(["git", "commit", "-q", "-am", "unreviewed"], self.root)
        unreviewed = self.head()
        sh(["git", "checkout", "-q", "-"], self.root)
        self.ready()
        approved = self.head()
        r = self.ship()
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertEqual(self.remote_ref(), approved)
        self.assertNotEqual(self.remote_ref(), unreviewed)
        self.assertIsNone(self.remote_ref("refs/heads/other"))

    def test_no_receipt_refused(self):
        self.refused("no gate receipt")

    def test_forged_unsigned_receipt_refused(self):
        self.review()
        forged = {"head": self.head(), "created_at": time.time(), "checks": [{"cmd": OK_CMD, "exit": 0}],
                  "review": {"file": REVIEW, "sha256": g.sha256_file(os.path.join(self.root, REVIEW)),
                             "verdict": "CLEARED FOR USE"}}
        os.makedirs(os.path.dirname(self.rpath()), exist_ok=True)
        g.ensure_key()
        for sig in (None, "00" * 32):
            r = dict(forged)
            if sig:
                r["sig"] = sig
            write(self.rpath(), json.dumps(r))
            self.refused("signature")

    def test_receipt_edited_after_signing_refused(self):
        self.ready()
        with open(self.rpath(), encoding="utf-8") as f:
            r = json.load(f)
        r["created_at"] += 5
        write(self.rpath(), json.dumps(r))
        self.refused("signature")

    def test_missing_key_refused(self):
        self.ready()
        os.remove(self.keyfile)
        self.refused("signing key")

    def test_nan_timestamp_refused(self):
        self.ready()
        with open(self.rpath(), encoding="utf-8") as f:
            text = f.read()
        write(self.rpath(), re.sub(r'"created_at":\s*[0-9.eE+-]+', '"created_at": NaN', text))
        self.refused("malformed")

    def test_stale_and_future_receipt_refused(self):
        self.ready(now=time.time() - 7200)
        self.refused("stale")
        self.ready(now=time.time() + 7200)
        self.refused("stale")

    def test_receipt_for_old_head_refused(self):
        self.ready()
        write(os.path.join(self.root, "a.txt"), "b", "a")
        sh(["git", "commit", "-q", "-am", "next"], self.root)
        self.refused("different commit")

    def test_dirty_and_hidden_changes_refused(self):
        self.ready()
        write(os.path.join(self.root, "a.txt"), "dirty", "a")
        self.refused("differ from HEAD")
        sh(["git", "checkout", "--", "a.txt"], self.root)
        sh(["git", "update-index", "--assume-unchanged", "a.txt"], self.root)
        write(os.path.join(self.root, "a.txt"), "hidden edit", "a")
        self.refused("differ from HEAD")

    def test_failed_recorded_check_refused(self):
        self.commit_checks([OK_CMD, BAD_CMD], "checks")
        self.ready()
        self.refused("did not pass")

    def test_check_that_fails_on_rerun_refused(self):
        flag = os.path.join(self.root, "flag.txt")
        write(flag, "x")
        self.commit_checks([FLAG_CMD], "flag check")
        self.ready()
        os.remove(flag)
        self.refused("failed on re-run")

    def test_check_that_dirties_the_tree_refused(self):
        self.commit_checks([DIRTY_CMD], "dirtying check")
        self.ready()
        self.refused("state changed while verification commands ran")

    def test_only_exact_cleared_for_use_passes(self):
        for v in ["BLOCKED", "NOT CLEARED", "UNCLEARED", "NEVER CLEARED", "CLEARED IF tests later pass",
                  "CLEARED, BLOCKING items remain", "CLEARED FOR USE EXCEPT docs", "CLEARED", ""]:
            self.ready(verdict=v)
            self.refused("verdict")
        self.ready(verdict="cleared for use ")
        self.assertEqual(self.ship().returncode, 0)

    def test_later_verdict_overrides_earlier(self):
        self.review(tail="VERDICT:\n")
        make_receipt.make(self.root, REVIEW)
        self.refused("verdict")
        self.review(verdict="CLEARED earlier", tail="VERDICT: BLOCKED now\n")
        make_receipt.make(self.root, REVIEW)
        self.refused("verdict")

    def test_review_edited_after_receipt_refused(self):
        self.ready()
        write(os.path.join(self.root, REVIEW), "VERDICT: CLEARED FOR USE\nedited\n", "a")
        self.refused("review file changed")

    def test_review_of_another_commit_cannot_be_reused(self):
        self.review()  # stamped for the current commit
        write(os.path.join(self.root, "a.txt"), "b", "a")
        sh(["git", "commit", "-q", "-am", "unreviewed change"], self.root)
        with self.assertRaises(SystemExit):
            make_receipt.make(self.root, REVIEW)
        # even a hand-signed receipt cannot carry the old review: the gate checks the stamp itself
        rec = {"head": self.head(), "created_at": time.time(), "checks": [{"cmd": OK_CMD, "exit": 0}],
               "review": {"file": REVIEW, "sha256": g.sha256_file(os.path.join(self.root, REVIEW)), "verdict": "x"}}
        rec["sig"] = g.sign(rec, g.ensure_key())
        os.makedirs(os.path.dirname(self.rpath()), exist_ok=True)
        write(self.rpath(), json.dumps(rec))
        self.refused("REVIEWED-HEAD")

    def test_unapproved_remote_refused(self):
        self.ready()
        sh(["git", "remote", "set-url", "origin", self.evil], self.root)
        self.refused("not an approved push target")
        sh(["git", "remote", "set-url", "origin", self.remote], self.root)
        sh(["git", "remote", "set-url", "--push", "origin", self.evil], self.root)
        self.refused("not an approved push target")

    def test_pushes_the_receipts_commit_not_whatever_head_became(self):
        self.ready()
        approved = self.head()
        write(os.path.join(self.root, "a.txt"), "moved", "a")
        sh(["git", "commit", "-q", "-am", "head moved after approval"], self.root)
        moved = self.head()
        import importlib
        ship = importlib.import_module("ship")
        orig, here = ship.receipt.verify, os.getcwd()
        ship.receipt.verify = lambda root, now=None: (True, "", approved)  # as if verify() ran just before HEAD moved
        os.chdir(self.root)
        try:
            rc = ship.main(["push", "--remote", "origin", "--branch", "main"])
        finally:
            ship.receipt.verify = orig
            os.chdir(here)
        self.assertEqual(rc, 0)
        self.assertEqual(self.remote_ref(), approved)
        self.assertNotEqual(self.remote_ref(), moved)

    def test_configured_tag_following_does_not_publish_tags(self):
        self.ready()
        sh(["git", "config", "push.followTags", "true"], self.root)
        sh(["git", "tag", "-a", "release", "-m", "unreviewed tag"], self.root)
        r = self.ship()
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertEqual(self.remote_ref(), self.head())
        self.assertIsNone(self.remote_ref("refs/tags/release"))

    def test_remote_group_cannot_redirect_the_push(self):
        self.ready()
        sh(["git", "remote", "add", "evil", self.evil], self.root)
        sh(["git", "config", "remotes.origin", "evil"], self.root)
        r = self.ship()
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertEqual(self.remote_ref(), self.head())
        refs = subprocess.run(["git", "for-each-ref"], cwd=self.evil, capture_output=True, text=True).stdout.strip()
        self.assertEqual(refs, "", "the push reached an unapproved remote through a remote group")

    def test_replacement_refs_refused(self):
        sh(["git", "checkout", "-q", "-b", "other"], self.root)
        write(os.path.join(self.root, "a.txt"), "bad", "a")
        sh(["git", "commit", "-q", "-am", "bad"], self.root)
        bad = self.head()
        sh(["git", "checkout", "-q", "-"], self.root)
        safe = self.head()
        self.ready()
        sh(["git", "update-ref", f"refs/replace/{bad}", safe], self.root)
        self.refused("replacement refs")

    def test_more_than_one_push_url_refused(self):
        self.ready()
        sh(["git", "remote", "set-url", "--add", "--push", "origin", self.remote], self.root)
        sh(["git", "remote", "set-url", "--add", "--push", "origin", self.evil], self.root)
        self.refused("exactly one push URL")

    def test_local_pre_push_hook_does_not_run(self):
        self.ready()
        write(os.path.join(self.root, ".git", "info", "exclude"), "hook-ran.txt\n", "a")
        hook = os.path.join(self.root, ".git", "hooks", "pre-push")
        write(hook, "#!/bin/sh\necho ran > hook-ran.txt\nexit 0\n")
        os.chmod(hook, 0o755)
        r = self.ship()
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertFalse(os.path.exists(os.path.join(self.root, "hook-ran.txt")))

    def test_bad_names_refused(self):
        self.ready()
        for branch in ("x..y", "-x"):
            r = subprocess.run([sys.executable, SHIP_REL, "push", "--remote", "origin", f"--branch={branch}"],
                               cwd=self.root, capture_output=True, text=True)
            self.assertNotEqual(r.returncode, 0, branch)
            self.assertIsNone(self.remote_ref())


class ReviewStampTests(Base):
    def test_stamp_added_for_current_head(self):
        cmd = [sys.executable, "-c", "print('VERDICT: CLEARED FOR USE')"]
        head = run_review.run(self.root, REVIEW, cmd)
        self.assertEqual(head, self.head())
        self.assertEqual(g.last_stamp(os.path.join(self.root, REVIEW)), head)
        self.assertEqual(g.last_verdict(os.path.join(self.root, REVIEW)), "CLEARED FOR USE")

    def test_dirty_tree_not_reviewed(self):
        write(os.path.join(self.root, "a.txt"), "dirty", "a")
        with self.assertRaises(SystemExit):
            run_review.run(self.root, REVIEW, [sys.executable, "-c", "print(1)"])

    def test_head_moving_during_review_not_stamped(self):
        cmd = ["git", "-c", "user.email=t@e.com", "-c", "user.name=t", "commit", "--allow-empty", "-m", "moved"]
        with self.assertRaises(SystemExit):
            run_review.run(self.root, REVIEW, cmd)
        self.assertIsNone(g.last_stamp(os.path.join(self.root, REVIEW)))

    def test_failed_reviewer_not_stamped(self):
        # A reviewer that prints a verdict and then fails is not a review (gate review of 80ad87d, P1-REVIEW-SHELL-INJECTION).
        cmd = [sys.executable, "-c", "print('VERDICT: CLEARED FOR USE'); raise SystemExit(1)"]
        with self.assertRaises(SystemExit) as e:
            run_review.run(self.root, REVIEW, cmd)
        self.assertIn("exited 1", str(e.exception))
        self.assertIsNone(g.last_stamp(os.path.join(self.root, REVIEW)))

    def test_shell_text_in_the_command_is_not_run(self):
        # The reviewer gets its arguments as given; shell syntax in one is text, never a second command.
        cmd = [sys.executable, "-c", "import sys; print(sys.argv[1])", 'x" & echo INJECTED & rem "']
        run_review.run(self.root, REVIEW, cmd)
        with open(os.path.join(self.root, REVIEW), encoding="utf-8") as f:
            lines = f.read().splitlines()
        self.assertEqual(lines[0], 'x" & echo INJECTED & rem "')
        self.assertNotIn("INJECTED", lines[1:])

    def test_make_receipt_refuses_unstamped_review(self):
        self.review(stamp=None)
        with self.assertRaises(SystemExit):
            make_receipt.make(self.root, REVIEW)


if __name__ == "__main__":
    unittest.main()
