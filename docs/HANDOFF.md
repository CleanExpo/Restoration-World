# HANDOFF — Restoration World (state at end of session 1)

## Who and what
- Phill McGurk, Founder/CEO Unite-Group. Not an engineer: plain English, dot points, give a recommendation. Hands-off: the agent does every step; he only pastes one block. No dates or calendars ("AI time frames"). Output ONLY the block when he asks for a paste block. Any agent that changes browser zoom sets it back to 80%.
- Restoration World: persistent restoration-industry game, Godot 4.7 desktop client. One world state, many renderers: rules live in a headless deterministic event-sourced service (TypeScript, Unite-Group apps/web). Godot renders, captures input, sends commands, owns no rules. Fictional data, one local test identity.
- Source order: legal/safety/security; Founder Master Intent v1.2; Linear "Project $3B Spec 03"; Spec 06; Linear UNI-2774; BRIEF.md and LEVEL_MANIFEST.md.

## Standing constraints (do not relax)
- No self-certification. Every brief/gate needs a visible cross-vendor review (codex exec, stdin closed, output to receipts\).
- No spend, rented compute, paid asset or credential without approval. Nothing published, promoted, merged or sent to players. Paying Clients release is a separate founder action.
- Levels 23-24 blocked on identity. Never write "certified" against a person.

## Where the work is
- Local repo (git, branch main, NOT pushed): C:\Users\Disaster Recovery 4\restoration-world-r0 on Phill's desktop. Latest commit 0c43d2d.
- GitHub target: CleanExpo/Restoration-World (private). Push is blocked until the founder turns on branch protection and confirms no agent push credentials.
- Docs: docs\BRIEF.md v1.3, PLAN.md v1.4, LEVEL_MANIFEST.md v0.4 (draft, not ratified), GOVERNANCE.md, five design docs (BLUEPRINT, PLAYER_PATHWAY_MAP, GAME_SYSTEMS_CONTRACT, PROGRESSION_EVIDENCE_MODEL, SCENARIO_AUTHORING_SPEC; review round D2 CLEARED), checks\L1-exact-checks.md (draft).
- Toolchain installed: Godot 4.7.2, Blender 4.5.10 LTS portable (C:\Users\Disaster Recovery 4\Tools\blender-4.5.10-windows-x64), gltf-transform 4.5.1, FFmpeg 8.1.1, Python 3.11, Node. gdUnit4 to be added inside the Godot project.

## Governance state
- Enforcer (docs\governance\enforcer): default-deny hook with ONE gated door ship.py (HMAC-signed receipt, committed checks re-run, review stamped for HEAD, pushes only the receipt SHA to the one verified URL). 34 tests; red-then-green proof passed (receipts\proof-r10.txt).
- Cross-vendor review of the enforcer: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (provider cyber filter). Enforcer is NOT marked cleared. Real boundary = GitHub branch protection + no agent credentials + founder-only merges. Hook is not yet installed in a settings file.
- Founder gates: G1 approved (new enforcer written); G2 ratified "as written" (manifest v0.4 structure); G3 no GAP rows approved.

## Founder decisions from the grill
- Standing loop: continue to next unit; stop after 3 zero-progress units.
- Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified). NOT yet applied to BRIEF/MANIFEST; L18/L19 still show D-onboarding. Recommended: issue manifest v0.5 applying it and ratify.
- Assessors: two independent CARSI instructors (not yet named; blocks L24).
- Identity: test identity only for the build; real model undecided (blocks L23-L24).
- TradeHall: check repo deploy config first (CleanExpo/CleanExpo247-Coastal-Pavilion; read only; Vercel scope unite-group).

## Open items
- Founder: confirm branch protection on Restoration-World; name two CARSI assessors; real identity model; approve/defer each GAP row; confirm PRF-22 (avg >=60 fps, 1% low >=45 fps, 60 s warm-up, 300 s run, stall >100 ms).
- Unverified: CI status of CleanExpo/Unite-Group main.
- Hook install: add PreToolUse hook setting in the repo and inject PRODUCTION-RULES.md.
- Phase 4 harness not started.

## Next steps, in order
1. Manifest v0.5: apply 21-module decision; re-run design review.
2. Phase 4 harness: DebugConsole autoload (compiled out of player builds) + export scan + exported-client smoke test; isolated test service; run files end with completion record, runner rejects mismatched counts; separate live performance benchmark.
3. Phase 5 foundation assets (Poly Haven CC0 textures, Blender kit, gltf-transform).
4. L1 per approved exact checks (checks\L1-exact-checks.md), shown to the founder before build.
5. Continue levels in manifest order; blocked prerequisites mark dependents BLOCKED.

## Stop conditions
Money; credentials; identity; production release; founder-intent conflict (log to DECISION_REGISTER.md); blocking review finding not cleared in three rounds; governance not in place.
