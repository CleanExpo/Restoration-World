#!/usr/bin/env python3
"""PreToolUse hook: default-deny for publishing, with ONE gated door.

Agents may push only through `python docs/governance/enforcer/ship.py push --remote R --branch B`, which verifies the
signed receipt itself and pushes exactly the approved commit. Any other publishing-shaped command (git push/merge, gh
writes, vercel/netlify/firebase deploys, package publishes, deploy scripts) is blocked. Writes to governance files, the
receipt, hook settings and the signing key are blocked too. Exit 0 = allow, 2 = block (reason on stderr).

Scope, stated plainly: this classifies commands the agent types. A script the agent writes and runs can still call tools
internally. The hard boundary is credentials, branch protection and founder-only merges. See THREAT-MODEL.md.
"""
import fnmatch
import glob
import json
import os
import re
import shlex
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gatelib as g  # noqa: E402

ENF = os.path.dirname(os.path.abspath(__file__))

WRAPPER_RE = re.compile(
    r"(?:python3?|py)(?:\.exe)? (?P<path>(?:\.[/\\])?docs[/\\]governance[/\\]enforcer[/\\]ship\.py) "
    r"push --remote [A-Za-z0-9][A-Za-z0-9._-]* --branch [A-Za-z0-9][A-Za-z0-9._/-]*")
TOOL_WORD = re.compile(
    r"(?<![A-Za-z0-9_.-])(?:git|gh|vercel|netlify|firebase|wrangler|flyctl|fly|railway|npm|yarn|pnpm|npx)(?![A-Za-z0-9_-])",
    re.IGNORECASE)
SUBST = re.compile(r"\$\(|`|<\(|\$\{|\$[A-Za-z_]|%[A-Za-z_]+%")
PUNCT = re.compile(r"[();<>|&]+")

INTERPRETERS = {"bash", "sh", "zsh", "dash", "ksh", "cmd", "powershell", "pwsh", "python", "python3", "py", "node",
                "ruby", "perl", "php", "deno", "bun", "wsl", "busybox", "eval", "source"}
WRAPPER_PROGS = {"env", "command", "nohup", "time", "sudo", "exec", "xargs", "nice", "timeout", "stdbuf", "builtin",
                 "call", "start", "doas", "setsid", "ionice", "chroot", "unbuffer"}
KEYWORDS = {"!", "if", "then", "else", "elif", "fi", "do", "done", "while", "until", "for", "in", "case", "esac", "{",
            "}", "function", "select", "coproc"}
ALWAYS_BLOCK = {"netlify", "firebase", "wrangler", "flyctl", "fly", "railway"}
PKG = {"npm", "yarn", "pnpm", "npx"}
PKG_BLOCK_VERBS = {"publish", "unpublish", "deprecate", "dist-tag", "owner", "access", "token", "login", "adduser",
                   "logout", "team", "hook"}
RUNNER_TARGETS = {"vercel", "netlify", "firebase", "wrangler", "flyctl", "fly", "railway", "gh", "git"}
MUTATORS = {"rm", "mv", "cp", "sed", "tee", "truncate", "chmod", "chown", "del", "erase", "ren", "rename", "move",
            "copy", "remove-item", "set-content", "add-content", "out-file", "clear-content", "install", "ln",
            "rmdir", "rd", "xcopy", "robocopy", "attrib", "icacls", "takeown", "touch", "dd", "unlink", "shred",
            "rsync", "patch", "mkdir", "md"}
CD_PROGS = {"cd", "pushd", "chdir", "set-location", "sl"}
GATED_PROGS = {"git", "gh", "vercel"} | ALWAYS_BLOCK | PKG | INTERPRETERS
PROTECTED = ["docs/governance", ".claude/settings.json", ".claude/settings.local.json", ".claude/gate-receipt.json",
             ".claude/hooks", "receipts"]
WRITE_TOOLS = {"Write", "Edit", "MultiEdit", "NotebookEdit"}

GIT_ALLOWED = {
    "status", "log", "diff", "show", "rev-parse", "rev-list", "ls-files", "ls-tree", "cat-file", "blame", "grep",
    "branch", "tag", "add", "rm", "mv", "commit", "checkout", "switch", "restore", "reset", "stash", "init", "clone",
    "fetch", "pull", "remote", "config", "worktree", "describe", "show-ref", "for-each-ref", "merge-base", "diff-tree",
    "diff-index", "shortlog", "apply", "am", "cherry-pick", "rebase", "clean", "gc", "count-objects", "update-index",
    "symbolic-ref", "check-ignore", "name-rev", "version", "help", "archive", "notes", "reflog", "revert", "range-diff",
    "whatchanged", "format-patch", "ls-remote", "hash-object", "write-tree", "commit-tree", "update-ref", "var", "fsck",
    "prune", "pack-refs", "sparse-checkout"}
GIT_PATH_MUTATORS = {"rm", "mv", "checkout", "restore", "clean", "update-index", "apply"}
GIT_VALUE_OPTS = {"-C", "-c", "--git-dir", "--work-tree", "--namespace", "--super-prefix", "--config-env"}
GIT_EXEC_OPTS = ("--upload-pack", "--receive-pack", "--exec", "--open-files-in-pager", "--ext-diff")
RISKY_GIT_CONFIG = re.compile(
    r"(?i)^(alias\.|remotes?\.|url\.|core\.(sshcommand|hookspath|pager|editor|fsmonitor|gitproxy)|credential\.|include|"
    r"push\.|uploadpack\.|receive\.|protocol\.|http\.|gpg\.|diff\..*\.(command|textconv)|filter\.|merge\..*\.driver|"
    r"sequence\.editor|browser\.|gui\.)")
CONFIG_READ_FLAGS = {"--get", "--get-all", "--get-regexp", "--list", "-l", "--show-origin", "--show-scope"}
GH_READONLY = {("pr", "view"), ("pr", "list"), ("pr", "status"), ("pr", "checks"), ("pr", "diff"), ("issue", "view"),
               ("issue", "list"), ("issue", "status"), ("run", "view"), ("run", "list"), ("repo", "view"),
               ("repo", "list"), ("release", "view"), ("release", "list"), ("workflow", "view"),
               ("workflow", "list"), ("auth", "status"), ("label", "list"), ("search", "repos"),
               ("search", "issues"), ("search", "prs"), ("search", "code")}
VERCEL_READONLY = {"ls", "list", "inspect", "logs", "whoami", "help"}

HELP = ("Pushes go through: python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>. "
        "Merges, deploys and publishes are founder-only.")


def _base(token):
    b = os.path.basename(token.replace("\\", "/")).lower()
    return re.sub(r"\.(exe|cmd|bat|ps1)$", "", b)


def _tokens(command, posix):
    lex = shlex.shlex(command, posix=posix, punctuation_chars=True)
    lex.whitespace_split = True
    lex.commenters = ""
    toks = list(lex)
    return toks if posix else [t.strip("\"'") for t in toks]


def _events(toks):
    """Ordered ('seg', tokens) and ('redir', target) events. Redirect operators are any punctuation run containing '>'."""
    out, seg, pending = [], [], None
    for t in toks:
        if PUNCT.fullmatch(t):
            if "<" in t or ">" in t:
                # A redirect does NOT end the command: `git > f push` still runs `git push`.
                pending = "out" if ">" in t else "in"
                continue
            if seg:
                out.append(("seg", seg))
                seg = []
            pending = None
            continue
        if pending:
            if pending == "out":
                out.append(("redir", t))
            pending = None
            continue
        seg.append(t)
    if seg:
        out.append(("seg", seg))
    return out


def _candidates(seg):
    """Programs this segment may run. Behind a wrapper (env, exec, sudo...) every later gated name counts too,
    because wrapper option operands cannot be told apart from the program without knowing each wrapper."""
    i, wrapped = 0, False
    while i < len(seg):
        t = seg[i]
        if re.match(r"^[A-Za-z_][A-Za-z0-9_]*=", t) or t in KEYWORDS:
            i += 1
            continue
        if _base(t) in WRAPPER_PROGS:
            wrapped = True
            i += 1
            continue
        break
    if i >= len(seg):
        return []
    cands = [(_base(seg[i]), seg[i + 1:])]
    if wrapped:
        for j in range(i, len(seg)):
            b = _base(seg[j])
            if b in GATED_PROGS or b in MUTATORS or b in CD_PROGS:
                cands.append((b, seg[j + 1:]))
    return cands


def _prot_real(p, root):
    for rel in PROTECTED:
        full = os.path.realpath(os.path.join(root, rel))
        if p == full or p.startswith(full + os.sep) or full.startswith(p + os.sep):
            return True
    return False


def _is_protected(path, cur, root):
    """True if `path` is, is inside, or CONTAINS (ancestor of) something protected. cur=None means unknown directory."""
    if not isinstance(path, str) or not path:
        return False
    if ".rw-gate" in path:
        return True
    path = path.strip("\"'")
    if cur is None and not os.path.isabs(path):
        return True
    base = cur or root
    if re.search(r"[*?\[]", path):
        if any(_prot_real(os.path.realpath(h), root) for h in glob.glob(os.path.join(base, path))):
            return True
        pat = path.replace("\\", "/")
        for rel in PROTECTED:
            try:
                relp = os.path.relpath(os.path.realpath(os.path.join(root, rel)), base).replace("\\", "/")
            except ValueError:
                continue
            parts = relp.split("/")
            if any(fnmatch.fnmatch("/".join(parts[:k]), pat) for k in range(1, len(parts) + 1)):
                return True
        return False
    return _prot_real(os.path.realpath(os.path.join(base, path)), root)


def _git_reason(args, cur, root):
    for a in args:
        al = a.lower()
        if al.startswith(GIT_EXEC_OPTS) or "ext::" in al:
            return "git option that runs another command (service, pager or transport helper)"
    i = 0
    while i < len(args):
        t = args[i]
        if t in GIT_VALUE_OPTS:
            val = args[i + 1] if i + 1 < len(args) else ""
            if t == "-c" and (TOOL_WORD.search(val) or RISKY_GIT_CONFIG.match(val)):
                return "git -c sets a gated configuration"
            i += 2
            continue
        if t.startswith("-"):
            if t.startswith("-c") and len(t) > 2 and (TOOL_WORD.search(t[2:]) or RISKY_GIT_CONFIG.match(t[2:])):
                return "git -c sets a gated configuration"
            i += 1
            continue
        break
    else:
        return None
    sub, rest = args[i], args[i + 1:]
    if sub not in GIT_ALLOWED:
        return f"'git {sub}' is not an allowed subcommand (push, merge, aliases and unknown commands are blocked)"
    if sub == "rebase" and any(a in ("-x", "--exec") or a.startswith("--exec=") for a in rest):
        return "git rebase --exec can run any command"
    if sub == "clone" and "-u" in rest:
        return "git clone -u runs another command"
    if sub == "config" and not any(a in CONFIG_READ_FLAGS for a in rest) and any(RISKY_GIT_CONFIG.match(a) for a in rest):
        return "changing aliases, remotes, push settings, hooks or credentials is founder-only"
    if sub == "remote" and rest and rest[0] in ("add", "set-url", "remove", "rm", "rename", "set-head", "set-branches"):
        return "changing remotes is founder-only"
    if sub in GIT_PATH_MUTATORS and any(_is_protected(a, cur, root) for a in rest if not a.startswith("-")):
        return "git changing a governance file, hook setting, receipt or the signing key"
    return None


def _gh_reason(args):
    nonflags, i = [], 0
    while i < len(args):
        t = args[i]
        if t in ("-R", "--repo", "--hostname"):
            i += 2
            continue
        if not t.startswith("-"):
            nonflags.append(t)
        i += 1
    if not nonflags:
        return None
    if nonflags[0] == "api":
        for j, t in enumerate(args):
            if t.startswith("--"):
                tl = t.lower()
                if tl == "--method":
                    if (args[j + 1].upper() if j + 1 < len(args) else "") != "GET":
                        return "gh api with a non-GET method"
                elif tl.startswith("--method=") and tl.split("=", 1)[1].upper() != "GET":
                    return "gh api with a non-GET method"
                elif tl.startswith(("--field", "--raw-field", "--input")):
                    return "gh api sends data (implicit POST)"
            elif t.startswith("-") and len(t) > 1:  # short-flag clusters such as -iXDELETE or -if
                m = re.match(r"^-[A-Za-z]*?[Xx](.*)$", t)
                if m:
                    val = m.group(1) or (args[j + 1] if j + 1 < len(args) else "")
                    if val.upper() != "GET":
                        return "gh api with a non-GET method"
                if re.match(r"^-[A-Za-z]*[fF]", t):
                    return "gh api sends data (implicit POST)"
        if any(a.lower().startswith("graphql") for a in nonflags[1:]):
            return "gh api graphql is always a POST"
        return None
    verb = nonflags[1] if len(nonflags) > 1 else None
    if (nonflags[0], verb) in GH_READONLY:
        return None
    return f"'gh {' '.join(nonflags[:2])}' is not on the read-only list"


def _vercel_reason(args):
    nonflags = [a for a in args if not a.startswith("-")]
    if not nonflags:
        return None if any(a in ("--version", "-v", "--help", "-h") for a in args) else \
            "bare 'vercel' deploys (production for a new project)"
    if nonflags[0] == "env":
        return None if len(nonflags) > 1 and nonflags[1] in ("ls", "list") else "vercel env changes are founder-only"
    return None if nonflags[0] in VERCEL_READONLY else f"'vercel {nonflags[0]}' is not read-only"


def _segment_reason(prog, args, cur, root):
    joined = " ".join(args)
    if prog == "deploy.sh" or any(_base(a) == "deploy.sh" for a in args):
        return "deploy script"
    if prog in INTERPRETERS:
        return "interpreter invoking a gated tool" if TOOL_WORD.search(joined) else None
    if prog == "git":
        return _git_reason(args, cur, root)
    if prog == "gh":
        return _gh_reason(args)
    if prog == "vercel":
        return _vercel_reason(args)
    if prog in ALWAYS_BLOCK:
        return f"{prog} is founder-only"
    if prog in PKG:
        if any(a.lower() in PKG_BLOCK_VERBS for a in args):
            return "package publishing is founder-only"
        if any(_base(a) in RUNNER_TARGETS for a in args):
            return "package runner invoking a gated tool"
        return None
    if prog in MUTATORS and any(
            _is_protected(a, cur, root) or ("=" in a and _is_protected(a.split("=", 1)[1], cur, root))
            for a in args if not a.startswith("-") or "=" in a):
        return "mutating a governance file, hook setting, receipt or the signing key"
    return None


def _classify_tokens(toks, cwd, root):
    cur = cwd
    for kind, val in _events(toks):
        if kind == "redir":
            if _is_protected(val, cur, root):
                return "redirecting output into a governance file, hook setting, receipt or the signing key"
            continue
        for prog, args in _candidates(val):
            if prog in CD_PROGS:
                tgt = next((a for a in args if not a.startswith("-")), None)
                if cur is None or tgt is None or tgt == "-" or tgt.startswith(("$", "~", "%")):
                    cur = None
                else:
                    cur = os.path.realpath(os.path.join(cur, tgt.strip("\"'")))
                continue
            why = _segment_reason(prog, args, cur, root)
            if why:
                return why
    return None


def evaluate(command, cwd=None, now=None, enforcer_dir=None):
    """Return (allowed, reason). `now` is accepted for interface stability."""
    cwd = os.path.realpath(cwd or os.getcwd())
    c = command.replace("\\\r\n", "").replace("\\\n", "")
    m = WRAPPER_RE.fullmatch(c.strip())
    if m:
        mine = os.path.realpath(os.path.join(enforcer_dir or ENF, "ship.py"))
        if os.path.realpath(os.path.join(cwd, m.group("path"))) == mine:
            return True, "gated wrapper (it verifies its own receipt)"
        return False, "wrapper path does not resolve to this repository's ship.py. " + HELP
    if ".rw-gate" in c:
        return False, "the signing key location is off limits"
    if SUBST.search(c) and TOOL_WORD.search(c):
        return False, "shell expansion next to a gated tool cannot be verified. " + HELP
    c = c.replace("\r\n", "\n").replace("\r", "\n").replace("\n", " ; ")
    root = g.repo_root(cwd) or cwd
    for posix in (True, False):
        try:
            toks = _tokens(c, posix)
        except ValueError:
            if TOOL_WORD.search(c):
                return False, "command could not be parsed safely. " + HELP
            continue
        why = _classify_tokens(toks, cwd, root)
        if why:
            return False, why + ". " + HELP
    return True, "not production-shaped"


def main():
    try:
        data = json.loads(sys.stdin.read())
    except Exception:
        sys.stderr.write("gate: unreadable hook input; failing closed\n")
        return 2
    tool = data.get("tool_name")
    ti = data.get("tool_input") or {}
    cwd = os.path.realpath(data.get("cwd") or os.getcwd())
    if ".rw-gate" in json.dumps(ti):
        sys.stderr.write("BLOCKED by production gate: the signing key location is off limits\n")
        return 2
    if tool in WRITE_TOOLS:
        p = ti.get("file_path") or ti.get("notebook_path")
        root = g.repo_root(cwd) or cwd
        if not isinstance(p, str) or _is_protected(p, cwd, root):
            sys.stderr.write("BLOCKED by production gate: governance files, hook settings and the receipt are founder-only\n")
            return 2
        return 0
    if tool != "Bash":
        return 0
    cmd = ti.get("command")
    if not isinstance(cmd, str):
        sys.stderr.write("gate: Bash call without a readable command; failing closed\n")
        return 2
    ok, reason = evaluate(cmd, cwd)
    if not ok:
        sys.stderr.write(f"BLOCKED by production gate: {reason}\n")
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())
