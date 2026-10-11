# Phase 4 harness review brief (cross-vendor, round P3 — re-checks receipts/roundP1-codex.md; round P2 produced no verdict)

This is a quality-assurance review of a game's test harness: does each check measure what it claims, and does each control show that the check can fail?

You are an independent reviewer. Round P1 returned BLOCKED with four blocking findings (permission checks missing; completion records trusted; benchmark could measure the wrong scene; stale-types check compared only a hash) and three notes. First state, for each P1 finding, whether it is resolved, with file and line. Then review the whole harness again. Review the Phase 4 playtest harness against docs/BRIEF.md (section PLAYTEST HARNESS and ARCHITECTURE RULE), docs/PLAN.md (Phase 4) and docs/GAME_SYSTEMS_CONTRACT.md. Read only:

- This repo: docs/BRIEF.md, docs/PLAN.md, docs/GAME_SYSTEMS_CONTRACT.md; client/project.godot, client/export_presets.cfg, client/core/*.gd, client/debug/*.gd, client/harness/*.gd, client/harness/runs/*.json, client/tests/*.gd, client/tests_control/*.gd; tools/*.py, tools/*.gd, tools/*.ps1, tools/bench_config.json; receipts/roundP1-codex.md (findings only), receipts/phase4/*.json, receipts/phase4/phase4-check.txt, receipts/phase4/control/*.json.
- Scope note: the scenario has a single role (technician) and one local test identity (BRIEF decision 9). Role-based permissions for the other roles (owner, administrator, estimator and so on) are L3 work; Phase 4 needs the permission check to exist, be service-owned, deny and audit, and be covered by negative tests.
- Service (separate local worktree of CleanExpo/Unite-Group, branch rw/uni-2951-service): D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts, and everything under D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/ and .../schema/.

Check each requirement, and say whether the evidence in receipts/phase4 supports it:
1. DebugConsole is excluded from player builds, verified by an export scan AND a smoke test on the exported client that attempts debug controls, with the build failing if any succeed. Is the control run (debug build detected by the same scan and probe) sound evidence that the player result is meaningful? Any route to the console the probe misses?
2. Privileged controls (state, goto, fixture/equipment) target an isolated test service only. Normal commands still pass server-side permission and revision checks, with negative tests covering both. Can any privileged control write state directly, skip reduceWorld, or be reached on a live service?
3. Scripted runs end with a completion record of actions and assertions run; the runner rejects any run whose counts do not match the file or that lacks required checkpoints. Can a record pass check_completion.py while not reflecting the run actually performed?
4. Performance is a separate live wall-clock benchmark (not Movie Maker) with warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance. Are the statistics computed correctly? Is it correctly marked record-only before L22?
5. Architecture: does the Godot client own any rule, compute any effect, or accept state that did not come from the service? Is service/scenario command-sequence parity (including stale-revision and id-conflict) actually tested, directly and over HTTP?
6. One JSON schema defined once; GDScript types generated from it; a check fails if types are stale.
7. Anything claimed as stronger than the evidence shows, or any spend, credential or publishing step.

Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
