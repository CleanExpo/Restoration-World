# Challenge and review prompts

Three reusable review prompts for this repository (Godot 4.7.2 client, Blender `.glb` pipeline) and the rules service
in CleanExpo/Unite-Group (`apps/web/src/lib/restoration-world`, called rw-service below).

## How to use them

- Replace `<BASE>` and `<HEAD>` with full 40-character commit SHAs before sending a prompt. Pick the prompt by the change:
  1 for any change, 2 when the reviewer has a shell, 3 when a model, texture, shader or lightmap changes.
- The reviewer must not be the agent that built the change. For Claude-built work, prompt 1 goes to another vendor's model.
- **These prompts do not replace the release review.** `docs/governance/enforcer/run_review.py` runs one fixed prompt
  (`docs/governance/enforcer/REVIEW-PROMPT.md`), takes no other, and is the only thing that stamps a review for the
  push gate. Run these beside it, for example with the prompt saved outside the repository:

  ```bash
  codex exec --sandbox read-only "$(cat /path/to/prompt.txt)" < /dev/null
  ```

- **What blocks:** BLOCKING means a wrong result a player or learner would see, a broken rule in the prompt, a security
  or data-loss fault, a broken build or test, or a check that cannot fail. Everything else is a NOTE and does not block.
- A check that did not run is reported as NOT RUN with the reason. It is never counted as a pass.

## 1. Cross-vendor audit (read-only)

```text
You are an independent cross-vendor auditor of Restoration World (CleanExpo/Restoration-World): a Godot 4.7.2 GDScript
client paired with a deterministic TypeScript rules service, rw-service, in CleanExpo/Unite-Group. You did not write
this change. Do not modify any file. Do not open docs/research/IICRC-S500-facts.md (founder rule, D17). Do not treat
earlier outputs in receipts/ as proof for <HEAD>.

Target diff: <BASE>..<HEAD> (leave out receipts/ when judging product behaviour). Read the changed files in full, and
these for the rules: docs/BRIEF.md, docs/DECISION_REGISTER.md, docs/governance/charter.md,
docs/governance/enforcer/PRODUCTION-RULES.md, and section 2.1 of docs/STAFF_TRACK_FRAMEWORK.md (principles P1 to P4).

Check the change on every axis that applies:

1. Architecture ("One World State, Many Renderers"). Does the Godot client compute any rule, score, drying outcome,
   permission check or physics constant that belongs in rw-service? If the service's world.schema.json changed, does
   client/core/rw_types.gd match a fresh generation byte for byte (tools/check_types.py)?
2. Governance and safety. Any edit to docs/governance/**, .claude/settings.json, .claude/gate-receipt.json or existing
   files in receipts/? Any citation of the S500 facts file, copied standard text, unsourced number, or "certified"
   applied to a person? Any breach of P1 to P4 or DR-001 to DR-009?
3. Render profiles. Does any change to client/project.godot, client/core/render_profile.gd or a shader break Forward+
   or Mobile (rw_mobile, LightmapGI) against client/harness/expected/render_state_desktop.txt or
   client/harness/expected/render_state_mobile.txt? Any RenderingServer or RenderingDevice write, runtime
   ProjectSettings edit, in-place vertex update, or _draw/draw_* call in game code?
4. Control validity. For each new or changed check, could its --control run pass for the wrong reason? Does removing
   the fix make the control fail? Are faults planted only in temporary copies, never in tracked files?
5. Assets. For any asset or manifest change, do the SHA-256 hashes, triangle counts, world-metre UVs (1 UV = 1 m),
   single BIN-chunk layout and outward-wound solids match what Godot loads?
6. Repository hygiene. Any committed .env, .blend, .blend1, .firebaserc, .agents/mcp_config.json or credential? The
   repository is public. Any spend or deploy step without a founder approval in docs/DECISION_REGISTER.md? Any new
   Windows-only path or command (cmd, taskkill, godot_console.exe, a drive letter) without a macOS and Linux branch?
   The older Windows-only tools are known: report them only if this change makes them worse.

Output:
- Write each finding as a plain test case: input, expected, actual, file:line. Number it and tag it BLOCKING or NOTE.
- BLOCKING means a wrong result a player or learner would see, a breach of a rule above, a security or data-loss
  fault, a broken build or test, or a check that cannot fail. Everything else is a NOTE.
- If you cannot run Godot or Python, say so, list what you did not run, and reason from the code.
- End with exactly two lines and nothing after them: the verdict, then the head.

VERDICT: CLEARED FOR USE   (no BLOCKING finding; otherwise write VERDICT: BLOCKED)
REVIEWED-HEAD: <HEAD>

Leave the words in brackets out of your verdict line.
```

## 2. Reviewer with a shell: run every check

Give the reviewer the text and the script that follows it.

```text
You are an independent reviewer with shell access, checking Restoration World commit <HEAD> on macOS or Linux. You did
not write this change. Do not modify tracked files. Do not push, merge or deploy. Do not open
docs/research/IICRC-S500-facts.md.

1. Confirm that git rev-parse HEAD prints <HEAD> and git status --porcelain prints nothing.
2. Set GODOT to a Godot 4.7.2 program, and PYTHON to Python 3.11 or newer if python3 is older (Apple's own is 3.9,
   and one test fails under it for that reason alone). Run the "client checks" script from docs/checks/CHALLENGE-REVIEW-PROMPTS.md
   from the repository root. It prints one line per check. Exit 0: every check ran and gave the expected result. Exit 1:
   a check failed. Exit 3: nothing failed, but the checks it names as NOT RUN did not run. That is always so on macOS,
   where the two render-profile checks cannot match their baseline (a cabinet door turned 180 degrees reads as
   179.99998). Take those two from GitHub's client-checks run on <HEAD>, which runs them on Linux; name the run. If
   that run is missing or not successful, the gap is BLOCKING.
3. If rw-service is available (RW_SERVICE_DIR is a CleanExpo/Unite-Group checkout with packages installed), run the
   service checks. On Windows: tools/service_check.py and tools/check_types.py with --service-dir, then
   tools/check_l2_values.py --control. On macOS and Linux those tools cannot start (they call cmd, tsx.cmd or
   node.exe), so run what they run, from "$RW_SERVICE_DIR/apps/web":
     node_modules/.bin/vitest run src/lib/restoration-world
     node_modules/.bin/tsc with the options and files listed in src/lib/restoration-world/service/check.cmd
     node_modules/.bin/tsx src/lib/restoration-world/schema/gen-gdscript.ts "$OUT_FILE"
   then compare "$OUT_FILE" with client/core/rw_types.gd using cmp. OUT_FILE is a new file outside both repositories.
   tools/check_l2_values.py has no macOS or Linux form yet: report it as NOT RUN. A service check that did not run is
   BLOCKING only when the change touches what it compares (client/core/rw_types.gd, or the values files in
   client/harness that tools/check_l2_values.py names).
4. Mutation check, only in a scratch copy made with mktemp -d. For each new guard or branch in <BASE>..<HEAD>, plant
   one defect that defeats it, confirm the matching check fails, record the exact failing line, then delete the copy.
5. Confirm git status --porcelain still prints nothing.

Report each command's exit code and summary line, then numbered findings (input, expected, actual, file:line), each
tagged BLOCKING or NOTE. BLOCKING means a wrong result a player or learner would see, a security or data-loss fault, a
broken build or test, or a check that cannot fail. End with exactly two lines and nothing after them: the verdict, then
the head.

VERDICT: CLEARED FOR USE   (no BLOCKING finding; otherwise write VERDICT: BLOCKED)
REVIEWED-HEAD: <HEAD>

Leave the words in brackets out of your verdict line.
```

Client checks. Each check gets its own temporary home folder, so it never touches the reviewer's saved games.

<!-- client-checks -->
```bash
: "${GODOT:?set GODOT to a Godot 4.7.2 program}"
case "$("$GODOT" --version)" in 4.7.2.stable.*) ;; *) echo "GODOT is not 4.7.2"; exit 2 ;; esac
PYTHON=${PYTHON:-python3}
"$PYTHON" -c 'import sys; sys.exit(sys.version_info < (3, 11))' || { echo "set PYTHON to Python 3.11 or newer"; exit 2; }
export GODOT
OUT=$(mktemp -d) || exit 2
export OUT
running=0

# start NAME EXPECTED_EXIT COMMAND... : four at a time, output kept in $OUT/NAME.log
start() {
  name=$1; want=$2; shift 2
  mkdir -p "$OUT/home-$name"
  ( HOME="$OUT/home-$name" "$@" > "$OUT/$name.log" 2>&1; echo "$? $want" > "$OUT/$name.exit" ) &
  running=$((running + 1))
  if [ $((running % 4)) -eq 0 ]; then wait; fi
}
audit() { start "$1" 0 "$GODOT" --headless --path client --script "res://harness/$1.gd" -- --control; }

if ! "$GODOT" --headless --path client --import > "$OUT/import.log" 2>&1; then
  tail -20 "$OUT/import.log"; echo "FAIL import"; exit 1
fi

audit scene_audit
audit claim_audit
audit material_audit
audit look_audit
audit ui_audit
audit see_through_house_audit
audit water_story_audit
if [ "$(uname)" = Darwin ]; then
  # Their baseline is compared byte for byte, and macOS rounds one angle differently. Never loosen the baseline for it.
  not_run="profile_desktop profile_mobile"
else
  not_run=""
  start profile_desktop 0 "$GODOT" --headless --path client --script res://harness/profile_live_check.gd -- --expect=desktop --control --rw-service=offline:
  start profile_mobile 0 "$GODOT" --headless --rendering-method mobile --path client --script res://harness/profile_live_check.gd -- --expect=mobile --control --rw-service=offline:
fi
start refuses_compatibility 1 "$GODOT" --headless --rendering-method gl_compatibility --path client --script res://harness/profile_live_check.gd -- --expect=mobile --rw-service=offline:
start gdunit 0 "$GODOT" --headless --path client -s -d res://addons/gdUnit4/bin/GdUnitCmdTool.gd --ignoreHeadlessMode -a res://tests
start kit 0 "$PYTHON" tools/check_kit.py --control
start staff_framework 0 "$PYTHON" tools/check_staff_framework.py --control
start render_writes 0 "$PYTHON" tools/check_render_writes.py --control
start completion 0 "$PYTHON" tools/test_check_completion.py
start push_gate 0 "$PYTHON" -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py
wait

# Exit 1 alone could be any failure: the refusal must name the renderer.
grep -q 'the engine runs renderer gl_compatibility' "$OUT/refuses_compatibility.log" || echo "no-refusal 1" > "$OUT/refuses_compatibility.exit"

# Every client script must parse. Godot can print a parse error and still exit 0, so the output is read as well.
parse_one() {
  said=$(HOME="$OUT/home-gdunit" "$GODOT" --headless --path client --check-only --script "res://${1#client/}" 2>&1)
  code=$?
  if [ "$code" -ne 0 ] || printf '%s' "$said" | grep -qE 'SCRIPT ERROR|Parse Error|ERROR:'; then echo "$1"; fi
}
export -f parse_one
find client -name '*.gd' -not -path '*/addons/*' -not -path '*/.godot/*' -print0 > "$OUT/scripts"
xargs -0 -n 1 -P 4 bash -c 'parse_one "$1"' _ < "$OUT/scripts" > "$OUT/parse.log" 2>&1
count=$(tr -cd '\0' < "$OUT/scripts" | wc -c | tr -d ' ')
if [ "$count" -gt 0 ] && [ ! -s "$OUT/parse.log" ]; then echo "0 0" > "$OUT/parse.exit"; else echo "1 0" > "$OUT/parse.exit"; fi

failed=0
for f in "$OUT"/*.exit; do
  name=$(basename "$f" .exit)
  read -r got want < "$f"
  if [ "$got" = "$want" ]; then
    echo "ok   $name (exit $got)"
  else
    failed=1; tail -15 "$OUT/$name.log"; echo "FAIL $name (exit $got, expected $want)"
  fi
done
total=$(ls "$OUT"/*.exit | wc -l | tr -d ' ')
for name in $not_run; do echo "NOT RUN $name (macOS; see GitHub's client-checks on this commit)"; total=$((total + 1)); done
[ "$total" -eq 17 ] || { echo "FAIL only $total of 17 checks accounted for"; failed=1; }
echo "$count scripts parsed; full output in $OUT"
if [ "$failed" -ne 0 ]; then exit 1; fi
if [ -n "$not_run" ]; then exit 3; fi
exit 0
```

## 3. See-through house and Blender assets (DR-007, DR-008)

```text
You are reviewing a 3D geometry, shader or asset change in Restoration World, commit <HEAD>, diff <BASE>..<HEAD>
(DR-007: realistic architectural visualisation; DR-008: the see-through house comes first). You did not build it. Do
not modify any file. Do not open docs/research/IICRC-S500-facts.md. Blender pictures are not proof: the result that
counts is what Godot 4.7.2 shows in Forward+ and in Mobile.

Check every item that applies:

1. Closed, outward solids. Is every solid part wound outward (positive signed volume), with no inverted shell and no
   shells touching at a single vertex, so the cut faces draw without holes? See
   client/harness/see_through_house_audit.gd.
2. UVs and materials. Is every face projected at 1 UV unit = 1 m? Do materials use the audited role names with no
   unapproved next_pass shader? Is every texture CC0 (Poly Haven) or project-owned, with its publisher hash logged?
3. File layout and triangle ceiling. One scene, one buffer in the BIN chunk, no data-URI buffer, no sparse accessor, no
   morph target, no unapproved animation or skin on a static prop. Does the whole visible scene, with the worst of the
   audit's 120 trial cuts, stay under 150,000 triangles? State the number and what is left.
4. Manifests and lightmaps. Do client/assets/kit/kit-manifest.json, client/assets/see_through_house/house-manifest.json
   and client/assets/see_through_house/textures/textures-manifest.json match the SHA-256 of every file they list? If
   the home base or the house moved, were the lightmaps rebaked in a throwaway copy (tools/bake_home_base_lightmap.py,
   tools/see_through_house/bake_light.py), not by opening the Godot editor on client/?
5. Construction honesty (DR-005, docs/see-through-house/CONSTRUCTION.md). Does each new building dimension name an open
   Australian source that was read (for example the ABCB Housing Provisions, YourHome or CSIRO), or say UNV? Are known
   simplifications stated plainly?
6. Illustrative or computed. Does any water or moisture picture made only in the client say "Illustrative" on screen
   and show no measurement figures? Otherwise it must be drawn from rw-service state.
7. Repository hygiene. No .blend or .blend1 file, no .env, no unoptimised source texture, and no asset without its
   licence and source recorded. The repository is public.

Write numbered findings (input, expected, actual, file:line), each tagged BLOCKING or NOTE. BLOCKING means a wrong
result a player or learner would see, a breach of an item above, a broken build or test, or a check that cannot fail.
List anything you could not check as NOT RUN with the reason. End with exactly two lines and nothing after them: the
verdict, then the head.

VERDICT: CLEARED FOR USE   (no BLOCKING finding; otherwise write VERDICT: BLOCKED)
REVIEWED-HEAD: <HEAD>

Leave the words in brackets out of your verdict line.
```
