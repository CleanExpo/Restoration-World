"""Checks the staff-track framework (docs/STAFF_TRACK_FRAMEWORK.md) and its agent definitions (.claude/agents/rw-*.md).

The document must hold the founder principles P1..P4, every gap row G1..G62, every spec SP-01..SP-53 with an
acceptance-check field and an owner field, every founder decision D1..D36, and every opportunity OP-01..OP-10 with at
least one source URL. Each agent file must exist, carry name and description frontmatter, and say how its
work is verified. `--control` plants one defect at a time in memory (a gap row dropped, a spec without an owner, an agent
file without a verification section, an opportunity without a source, a principle dropped) and fails unless each is caught.

Exit 0 pass, 1 fail.
"""
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOC = os.path.join(ROOT, "docs", "STAFF_TRACK_FRAMEWORK.md")
AGENTS = os.path.join(ROOT, ".claude", "agents")
AGENT_FILES = ["rw-spm.md"] + [f"rw-sa{i}-{slug}.md" for i, slug in enumerate([
    "learning-design", "industry-knowledge", "claims-workflow", "customer-channels", "brand-integration",
    "simulation-science", "game-client", "service-data", "qa-evidence", "research"], start=1)]


def doc_problems(text):
    out = []
    for n in range(1, 63):
        if not re.search(rf"^\| G{n} \|", text, re.M):
            out.append(f"gap row G{n} missing")
    for n in range(1, 5):
        if not re.search(rf"^- \*\*P{n}\. ", text, re.M):
            out.append(f"principle P{n} missing from the rules all agents inherit")
    for n in range(1, 54):
        m = re.search(rf"^- \*\*SP-{n:02d}\..*$", text, re.M)
        if not m:
            out.append(f"spec SP-{n:02d} missing")
            continue
        line = m.group(0)
        if "Checks:" not in line:
            out.append(f"spec SP-{n:02d} has no acceptance checks")
        if not re.search(r"Owners?:", line):
            out.append(f"spec SP-{n:02d} has no owner")
    for n in range(1, 37):
        if not re.search(rf"\*\*D{n}\.", text):
            out.append(f"founder decision D{n} missing")
    for n in range(1, 11):
        m = re.search(rf"^- \*\*OP-{n:02d}\..*$", text, re.M)
        if not m:
            out.append(f"opportunity OP-{n:02d} missing")
        elif not re.search(r"Sources: .*https?://", m.group(0)):
            out.append(f"opportunity OP-{n:02d} has no source")
    return out


def agent_problems(name, text):
    out = []
    head = re.match(r"^---\n(.*?)\n---\n", text, re.S)
    if not head or not re.search(r"^name: \S", head.group(1), re.M) or not re.search(r"^description: \S", head.group(1), re.M):
        out.append(f"{name}: frontmatter needs name and description")
    if "## Verified by" not in text:
        out.append(f"{name}: no '## Verified by' section")
    return out


def main():
    problems = []
    doc = open(DOC, encoding="utf-8").read() if os.path.exists(DOC) else ""
    if not doc:
        problems.append(f"{DOC} missing")
    else:
        problems += doc_problems(doc)
    texts = {}
    for f in AGENT_FILES:
        p = os.path.join(AGENTS, f)
        if not os.path.exists(p):
            problems.append(f"agent file {f} missing")
            continue
        texts[f] = open(p, encoding="utf-8").read()
        problems += agent_problems(f, texts[f])
    for p in problems:
        print("FAIL:", p)
    if "--control" in sys.argv and doc and texts:
        controls = [
            ("gap row dropped", doc_problems(re.sub(r"^\| G17 \|.*\n", "", doc, flags=re.M)), "gap row G17 missing"),
            ("spec without an owner", doc_problems(re.sub(r"(^- \*\*SP-05\..*?)Owners?:", r"\1Who:", doc, flags=re.M)), "SP-05 has no owner"),
            ("opportunity without a source", doc_problems(re.sub(r"(^- \*\*OP-04\..*?)Sources: .*$", r"\1", doc, flags=re.M)), "OP-04 has no source"),
            ("principle dropped", doc_problems(re.sub(r"^- \*\*P2\. .*\n", "", doc, flags=re.M)), "principle P2 missing"),
            ("agent without verification", agent_problems("rw-spm.md", texts.get("rw-spm.md", "").replace("## Verified by", "## Checked")), "no '## Verified by'"),
        ]
        for label, found, needle in controls:
            if any(needle in f for f in found):
                print(f"control {label}: caught")
            else:
                problems.append(f"control not caught: {label}")
                print(f"FAIL: control not caught: {label}")
    print("STAFF FRAMEWORK CHECK:", "PASS" if not problems else f"FAIL ({len(problems)} problems)")
    return 0 if not problems else 1


if __name__ == "__main__":
    sys.exit(main())
