# Challenge and review prompts

Three reusable review prompts for this repository (Godot 4.7.2 client, Blender `.glb` pipeline) and the rules service
in CleanExpo/Unite-Group (`apps/web/src/lib/restoration-world`, called rw-service below).

## How to use them

- Replace `<BASE>` and `<HEAD>` with full 40-character commit SHAs before sending a prompt. Pick the prompt by the change:
  1 for any change, 2 when the reviewer has a shell, 3 when a model, texture, shader or lightmap changes.
- The reviewer must not be the agent that built the change. For Claude-built work, prompt 1 goes to another vendor's model.
- **These prompts do not replace the release review.** `docs/governance/enforcer/run_review.py` runs one fixed prompt
  (`docs/governance/enforcer/REVIEW-PROMPT.md`), takes no other, and is the only thing that stamps a review for the
  push gate. Run these beside it. For prompts 1 and 3, for example, with the prompt saved outside the repository:

  ```bash
  codex exec --sandbox read-only "$(cat /path/to/prompt.txt)" < /dev/null
  ```

  Prompt 2 needs a reviewer that can write to a temporary folder; a read-only sandbox cannot run it.

- **What blocks:** BLOCKING means a wrong result a player or learner would see, a broken rule in the prompt, a security
  or data-loss fault, a broken build or test, or a check that cannot fail. Everything else is a NOTE and does not block.
- A check that did not run is reported as NOT RUN with the reason. It is never counted as a pass.

## 1. Cross-vendor audit (read-only)

```text
You are an independent cross-vendor auditor of Restoration World (CleanExpo/Restoration-World): a Godot 4.7.2 GDScript
client paired with a deterministic TypeScript rules service, rw-service, in CleanExpo/Unite-Group. You did not write
this change. Do not modify any file. Do not open docs/research/IICRC-S500-facts.md (founder rule, D17). Do not treat
earlier outputs in receipts/ as proof for <HEAD>.

Target diff: <BASE>..<HEAD> (leave out receipts/ when judging product behaviour). Read the changed files in full,
except the S500 facts file: if the diff touches it, report that from the file name alone and open neither the file nor
its diff. Read these for the rules: docs/BRIEF.md, docs/DECISION_REGISTER.md, docs/governance/charter.md,
docs/governance/enforcer/PRODUCTION-RULES.md, and section 2.1 of docs/STAFF_TRACK_FRAMEWORK.md (principles P1 to P4).

Check the change on every axis that applies:

1. Architecture ("One World State, Many Renderers"). Does the Godot client compute any rule, score, drying outcome,
   permission check or physics constant that belongs in rw-service? If the service's world.schema.json changed, does
   client/core/rw_types.gd match a fresh generation (tools/check_types.py, which ignores line endings)?
2. Governance and safety. Any edit to docs/governance/**, .claude/settings.json, .claude/gate-receipt.json or existing
   files in receipts/? Any citation of the S500 facts file, copied standard text, unsourced number, or "certified"
   applied to a person? Any breach of P1 to P4 or DR-001 to DR-009?
3. Render profiles. Does any change to client/project.godot, client/core/render_profile.gd or a shader break Forward+
   or Mobile (rw_mobile, LightmapGI) against client/harness/expected/render_state_desktop.txt or
   client/harness/expected/render_state_mobile.txt? Any RenderingServer or RenderingDevice write, runtime
   ProjectSettings edit, in-place vertex update, or _draw/draw_* call in game code?
4. Control validity. For each new or changed check, could its --control run pass for the wrong reason? Does removing
   the fix make the control fail? Are faults planted only in temporary copies, never in tracked files?
5. Assets. For any asset or manifest change, do the SHA-256 hashes, triangle counts, UVs (1 UV = 1 m on tiling
   materials), file layout and outward-wound solids match what Godot loads?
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

```text
You are an independent reviewer with shell access, checking Restoration World commit <HEAD> on macOS or Linux. You did
not write this change. Do not modify any file in this repository; edits belong only in the throwaway clone of step 1.
Do not push, merge or deploy. Do not open docs/research/IICRC-S500-facts.md.

1. Confirm that git rev-parse HEAD prints <HEAD> and git status --porcelain prints nothing. Then work only in a
   throwaway clone of <HEAD>, with HOME set to a new empty folder, so the checks cannot write in this repository or in
   your own Godot settings. You need Godot 4.7.2 as "$GODOT", and python3 at 3.11 or newer (Apple's own is 3.9, and one
   test fails under it for that reason alone).
2. Find GitHub's client-checks run on <HEAD> and name it. If there is none, or it did not succeed, that is BLOCKING.
3. In the clone, run each command in .github/workflows/ci.yml from "Import assets" to the end, in order. Then run these
   four, which GitHub does not run:
     "$GODOT" --headless --path client --script res://harness/see_through_house_audit.gd -- --control
     "$GODOT" --headless --path client --script res://harness/water_story_audit.gd -- --control
     python3 tools/test_check_completion.py
     python3 -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py
4. Read every log yourself. An exit code of 0 is not a pass on its own. For each command report the exit code, the
   summary line exactly as printed, and how many tests ran, were skipped and failed. Where the summary gives no number
   of planted defects, count the lines that name each one caught. Count the command as FAILED if its log holds SCRIPT
   ERROR, or if nothing really ran: no summary line, "Ran 0 tests", "No test cases found", or every test skipped.
   Compare the numbers with the same command on <BASE>; a lower number, or a part newly marked SKIPPED, that the change
   does not explain is BLOCKING. Four special cases:
   - Import prints no summary and exits 0 even when a file could not be imported. It is good only if its log has no
     ERROR, no .import file under client/ says valid=false, and every file they name in res://.godot/imported exists.
   - The water story audit does not say whether its planted defects were caught. Say so. To check, break one of its
     expectations in the clone and see it report a CONTROL failure.
   - The renderer refusal check must exit 1 inside its wrapper and print "the engine runs renderer gl_compatibility".
   - On macOS the two render-profile checks run, then fail at one value (a cabinet door turned 180 degrees reads as
     179.99998) and stop before their planted defects. Report that failure, mark the two checks NOT RUN, and rely on
     step 2 for them. Any other difference they print is a finding.
5. For each .gd file the change adds or edits, run "$GODOT" --headless --path client --check-only --script on its
   res:// path. The exit code can be 0 even for a broken or missing file, so read the output: a parse error, or a
   message that the script cannot be loaded, is a failure. First run it on a file you broke on purpose and see the
   parse error.
6. If rw-service is available (RW_SERVICE_DIR is a CleanExpo/Unite-Group checkout with packages installed), run the
   service checks and name the commit that checkout is on. tools/service_check.py, tools/check_types.py and
   tools/check_l2_values.py start only on Windows (they call cmd, tsx.cmd or node.exe), so run what the first two run,
   from "$RW_SERVICE_DIR/apps/web":
     node_modules/.bin/vitest run src/lib/restoration-world
     node_modules/.bin/tsc with the options and files listed in src/lib/restoration-world/service/check.cmd
     node_modules/.bin/tsx src/lib/restoration-world/schema/gen-gdscript.ts "$OUT_FILE"
   OUT_FILE is a new file outside both repositories. Then, back in the clone, compare it with client/core/rw_types.gd
   using diff --strip-trailing-cr. tools/check_l2_values.py has no macOS or Linux form yet: report it as NOT RUN (even
   on Windows it reads one fixed service folder, whatever RW_SERVICE_DIR says). A service check that did not run is
   BLOCKING only when the change touches what it compares (client/core/rw_types.gd, or the values files in
   client/harness that tools/check_l2_values.py names).
7. Mutation check, in the clone only. For each new guard or branch in <BASE>..<HEAD>, plant one defect that defeats it,
   confirm the matching check fails, record the exact failing line, and undo the defect before the next one.
8. Delete the clone and confirm that git status --porcelain here still prints nothing.

Then write numbered findings (input, expected, actual, file:line), each tagged BLOCKING or NOTE. BLOCKING means a wrong
result a player or learner would see, a security or data-loss fault, a broken build or test, a check that cannot fail,
or a gap that a step above calls BLOCKING. If you could not start the checks at all (wrong Godot, old Python, no clone),
the verdict is BLOCKED. End with exactly two lines and nothing after them: the verdict, then the head.

VERDICT: CLEARED FOR USE   (no BLOCKING finding; otherwise write VERDICT: BLOCKED)
REVIEWED-HEAD: <HEAD>

Leave the words in brackets out of your verdict line.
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
2. UVs and materials. Is every tiling material projected at 1 UV unit = 1 m? (A picture mapped once across its frame,
   such as wall art, is the exception: check that it fills the frame the right way up.) Do materials use the audited
   role names, with no next_pass at all (client/harness/material_audit.gd refuses every one)? Is every texture CC0
   (Poly Haven) or project-owned, with its publisher hash logged?
3. File layout and triangle ceiling. Equipment files (client/assets/equipment) must have one scene, one buffer in the
   BIN chunk, no data-URI buffer, no sparse accessor, no morph target, no animation and no skin; tools/check_kit.py
   checks this for equipment only. In any other file, report such a feature as a NOTE unless it changes what Godot
   draws. Does the whole visible scene, with the worst of the audit's 120 trial cuts, stay under 150,000 triangles?
   State the number and what is left.
4. Manifests and lightmaps. Does the manifest of each asset set the change touches match the SHA-256 of every file it
   lists, and is every file in the set listed? They are client/assets/kit/kit-manifest.json,
   client/assets/equipment/equipment-manifest.json, client/assets/see_through_house/house-manifest.json and
   client/assets/see_through_house/textures/textures-manifest.json; for any other set, find and name its own. If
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
