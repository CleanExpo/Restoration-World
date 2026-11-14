#!/bin/bash
# Done criterion C9 (contract w_0e1d9fc2dbe5): run the pr-release-gate CI mirror on Linux (WSL) for one exact commit.
# Usage: linux_ci.sh <bundle path, Linux form> <full commit sha> <base sha>
# The bundle carries the commit and the base; the clone is fresh and owned by this check (never a release clone).
set -u
BUNDLE="$1"
SHA="$2"
BASE="$3"
D="$HOME/rw-done-c9-${SHA:0:12}"
rm -rf "$D"
git clone -q --no-checkout "$BUNDLE" "$D" || { echo "C9: clone failed"; exit 2; }
cd "$D" || exit 2
git checkout -q "$SHA" || { echo "C9: commit $SHA not in the bundle"; exit 2; }
git branch -q -f c9-head "$SHA" && git checkout -q c9-head
[ "$(git rev-parse HEAD)" = "$SHA" ] || { echo "C9: HEAD is not $SHA"; exit 2; }
git cat-file -e "$BASE^{commit}" || { echo "C9: base $BASE not in the bundle"; exit 2; }
M="$HOME/.claude/skills/pr-release-gate/scripts/ci_mirror.py"
[ -f "$M" ] || { echo "C9: no ci_mirror.py at $M"; exit 3; }
J="$D.json"
python3 "$M" --repo "$D" --base "$BASE" --json "$J"
code=$?
echo "C9: ci_mirror exit=$code"
exit $code
