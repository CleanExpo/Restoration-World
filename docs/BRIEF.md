# RESTORATION WORLD — BRIEF v1.4 (Godot 4.7 client, staged build)

Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.

## AUTHORITY
- Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
- Source order, highest first:
  1. Legal, safety and security rules (any source).
  2. Founder Master Intent v1.2 (Google Drive).
  3. Linear "Project $3B Spec 03".
  4. Spec 06.
  5. Linear UNI-2774.
  6. This brief and LEVEL_MANIFEST.md.
- A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
- Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.

## FOUNDER DECISIONS RECORDED (9 October)
1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
4. Level manifest: levels 1–22 structure approved; exact checks written before each level is built.
5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
7. Engine: Godot 4.7.
8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
9. Identity: one local test identity. Real identity model not decided; levels 23–24 blocked.
10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.

## OPEN (blocking)
- Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
- Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
- Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).

## ROUND 0 / ROUND 1 / ROUND 2 — CROSS-VENDOR REVIEW GATE
- Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
- Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
- Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
- The review gates the next phase only. It does not certify the build.

## ARCHITECTURE RULE
- ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
- The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
- Mission Control's World tab reads the same state.
- JSON schema defined once; GDScript types generated from it.

## PLAYTEST HARNESS
- DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
- Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
- Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
- Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
- Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.

## LEVELS
- Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
- Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
- A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
- Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.

## EVIDENCE AND LANGUAGE
- Ladder: LEARNED → REMEMBERED → SIMULATED → DEMONSTRATED → VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
- Never "certified" or "ready for certification" against a person.
- Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
- Australian and New Zealand addresses, AUD and local time.

## ASSETS
- Textures and skies: Poly Haven (CC0), licence recorded per file.
- Buildings and rooms: modular kit modelled in Blender.
- Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
- Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.

## RECEIPTS AND REPORTING
- receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
- One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
- After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.

## STOP CONDITIONS
1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
2. Credentials: any sign-in the agent doesn't already hold.
3. Identity: levels 23–24 wait for the identity ruling.
4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
6. A blocking review finding not cleared in three rounds.
7. Governance not in place (see GOVERNANCE.md): no protected action runs.
