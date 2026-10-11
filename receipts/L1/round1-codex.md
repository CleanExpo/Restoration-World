Reading additional input from stdin...
OpenAI Codex v0.162.1
--------
workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
model: gpt-6.1-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: high
reasoning summaries: none
session id: 01a12aeb-b73d-7033-ad2f-35ec7b9a1881
--------
user
Read docs/checks/L1-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the review prompt and follow its instructions, then verify the findings against the repository.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/L1-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 340ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# L1 review brief (cross-vendor, round L1-1, UNI-2953)

This is a quality-assurance review of a game level: does the evidence prove each exact check in docs/checks/L1-exact-checks.md, do the rules live only in the service, and can every new checker fail?

You are an independent reviewer. L1 "Business profile and home base" is the first level. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit 1d982737; read apps/web/src/lib/restoration-world). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders, captures input, sends commands and owns no rule.

What was built:
- Service (scenario.ts, world-service.ts, schema/world.schema.json, tests): a `create-business` command with an exact key set (id, expectedRevision, type, name, address{line1, suburb, region, postcode, country}). The service decides: country must be AU or NZ, region must be an Australian state/territory code or a New Zealand region name, postcode four digits; a refused address returns code `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, logged in the attempt log with its reason. Currency (AUD/NZD), time zone (per state; Pacific/Auckland for NZ), four separate zero stats and the five home-base areas are set by the service; any client-supplied currency, stat or area is an invalid command. One business only. The command needs the `owner` role; the single local test identity now holds `technician` and `owner`. Address validation runs before the "already exists" check.
- Client: client/levels/l1_home_base/home_base.gd builds the home base from the Phase 5 kit and materials (18 floor slabs, 21 walls, 9 posts, 7 equipment props; equipment uses a new untextured material client/assets/materials/equipment_paint.tres), labels the five areas with the labels the service returns, plays an owner camera tilt-and-zoom from a wide start to a wide shot, and shows client/ui/hud.gd: six-item nav and four-stat header plus a service panel. Every displayed value comes from the service state; missing values show "-". `displayed_state()` returns exactly what is on screen.
- Run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile; US address; profile missing its postcode; second profile with an NZ address) and 30 assertions. tools/run_level.py films the run with Godot's Movie Maker (receipts/L1/run.avi, 30 fps, 1920x1080; kept on disk, hashed in level-run.json, not committed), saves a frame at each checkpoint after moving the camera to the named view (receipts/L1/checkpoints/wide.png, office.png, equipment-bay.png), accepts the record with tools/check_completion.py against the service attempt log (unchanged from Phase 4), then compares the display snapshot at each checkpoint with the recorded state after that checkpoint's action (RUL-1), checks the film and frames, and runs nine controls.
- Audits: client/harness/scene_audit.gd walks the built geometry: every mesh must come from an audited kit or equipment .glb (a primitive is a placeholder), have geometry, carry the audited material for its kind, keep metre UVs (every triangle edge as long in UV space as in metres), the five area anchors and labels must exist, and the on-screen triangle total must stay under 150,000; seven controls. client/harness/material_audit.gd now also checks normal_scale = 1 and the untextured material; twelve controls.
- Gate: tools/phase4_check.py 14/14 PASS (receipts/phase4/) and the done-gate contract (five criteria) on this commit. Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json).

Read only: docs/checks/L1-exact-checks.md, docs/LEVEL_MANIFEST.md (L1), docs/BRIEF.md, docs/HANDOFF.md (top section), client/levels/l1_home_base/home_base.gd, client/ui/hud.gd, client/debug/run_executor.gd, client/harness/scene_audit.gd, client/harness/material_audit.gd, client/harness/runs/l1-home-base.json, client/core/rw_types.gd, client/tests/test_rw_types.gd, tools/run_level.py, tools/check_completion.py, tools/phase4_check.py, client/assets/ASSET_LOG.md, receipts/L1/* (open the three PNG frames and read level-run.json, the record and the service evidence), receipts/phase4/phase4-check.txt; in the service worktree: scenario.ts, scenario.test.ts, service/world-service.ts, service/world-service.test.ts, schema/world.schema.json, schema/schema.test.ts, schema/gen-gdscript.ts. You may run the checkers and tools read-only into a temporary directory. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.

Check each requirement and say whether the evidence supports it:
1. ACC-1a: is the saved profile Australian with AUD and a time zone, and is a profile with a missing field refused? Could the client set currency, time zone, stats or areas? Is the address rule complete enough for its claim (AU or NZ only), and name any address it wrongly accepts or refuses.
2. ACC-1b: in wide.png, are office, dispatch, equipment bay, vehicle area and drying storage all visible and labelled, with no placeholder cubes? Does the scene audit actually refuse a primitive mesh, a wrong material, an unaudited material, an empty mesh, a scaled UV set and a missing area, and could a placeholder pass it?
3. ACC-1c: does the film show a wide shot that tilts and zooms to the building (not a cut), and is anything other than the film evidencing it?
4. ACC-1d: six nav items with exactly the named labels and a four-stat header, visible in every frame.
5. RUL-1: does the display check bind what the scene showed to what the service held, through the record that check_completion bound to the service attempt log? Can the client show a value the service does not hold without the run being rejected? Are the display snapshots themselves trustworthy, or only as trustworthy as the frames?
6. NEG-1: is a non-AU/NZ address refused with a reason, with state unchanged, and is the reason evidenced by the service attempt log and not only by the client?
7. Completion record: actions run = 4, assertions cover ACC-1a to NEG-1; checkpoints wide, office, equipment bay; film and frames present and not blank; controls each rejected for their own reason.
8. Service tests: do the new tests cover accept, refuse-with-reason, malformed, one-business-only, replay, owner role, and schema parity (every enum reachable)? Any test that cannot fail?
9. Anything claimed as stronger than the evidence shows in HANDOFF.md, ASSET_LOG.md or the checks file. Any spend, credential, publishing step, or real person or business.

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git rev-parse HEAD' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files --hidden -g SKILL.md .codex/skills .agents/skills 'C:/Users/Disaster Recovery 4/.codex/skills/code-review' 'C:/Users/Disaster Recovery 4/.agents/skills/code-review'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/checks/L1-exact-checks.md','docs/LEVEL_MANIFEST.md','docs/BRIEF.md','docs/HANDOFF.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 163ms:
7814ce60843534c5238da6fa79f920c51520c13f

 exited 1 in 179ms:
rg: .codex/skills: The system cannot find the path specified. (os error 3)
rg: .agents/skills: The system cannot find the path specified. (os error 3)
rg: C:/Users/Disaster Recovery 4/.agents/skills/code-review: The system cannot find the file specified. (os error 2)
C:/Users/Disaster Recovery 4/.codex/skills/code-review\SKILL.md

 succeeded in 228ms:
# L1 �?" Business profile and home base: exact checks

Approved by the founder ("go ahead with L1", 11 October 2026) and built in session 5. Evidence per check is in receipts/L1/ (frames, level-run.json, record, service evidence) and docs/HANDOFF.md; the cross-vendor review brief is checks/L1-REVIEW-PROMPT.md. Nothing here is DONE until the filmed run is ACCEPTED and the review returns CLEARED FOR USE.

## Setup
- Fictional business profile only: name, Australian address, AUD, local time (Australia/Brisbane).
- Test identity only. No real person, no real business.

## Checks
- ACC-1a Create profile. Pass: profile saved with an Australian address; currency AUD; time zone set. Fail: any missing field, or a non-AU/NZ address is accepted.
- ACC-1b Open home base. Pass: office, dispatch, equipment bay, vehicle area and drying storage all visible in the film at the first checkpoint. Fail: any of the five missing or shown as placeholder cubes.
- ACC-1c Owner camera. Pass: a wide shot tilts and zooms to the building within the run. Fail: camera stays fixed or cuts.
- ACC-1d HUD. Pass: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities) and four-stat header visible. Fail: any item missing or renamed.
- RUL-1 Service owns state. Pass: home base state read from the service matches the client display. Fail: the client shows a value the service does not hold.
- NEG-1 Bad address. Pass: a profile with an address outside both Australia and New Zealand is refused with a reason. Fail: it is accepted.

## Evidence required
- Run recording (run.avi) and checkpoint PNGs at: wide view, office, equipment bay.
- Completion record: actions run = 4, assertions run = all of ACC-1a to NEG-1. Mismatch fails the run.
- Material audit (semantic) on every mesh in the home base.
- Performance: record numbers only for L1; pass conditions apply from L22.
- Cross-vendor review of frames and code: no blocking finding.

## Prerequisites
- None. L1 is the first level.

## Blocked until
- Governance gates G1 (enforcer) and G2 (manifest ratified) are approved. See PLAN.md.
# LEVEL MANIFEST v0.5 �?" Restoration World (RATIFIED by the founder; onboarding change, 21 modules)

Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1�?"12, L19 = modules 13�?"21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change was ratified by the founder in chat (recorded below). Gate G2 stays a global gate: no level (L1�?"L24) is DONE until the founder has ratified the manifest version in use, which is now v0.5.

Change log v0.4 ��' v0.5:
- Onboarding count set to 21, per Spec 03 section 9.5 (Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING") and the founder's answer "build to 21" (GOVERNANCE.md, grill decisions).
- The Founder Master figure of 24 is not verified. The conflict is logged in DECISION_REGISTER.md (DR-001). If the Founder Master is later shown to say 24, a new manifest version re-scopes L19; nothing else changes.
- L18: D-onboarding blocker removed.
- L19: modules 13�?"24 ��' 13�?"21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
- Wording only (review D3 note 3): the D-assessors and D-identity lines now name L19 explicitly. L19 was already blocked through its L24 prerequisite; no prerequisite edge changed.
- Not applied, queued for the next manifest version (review D3 notes 4 and 5): crosswalk row 9.12 should name D-identity as well as D-assessors and add ACC-24b; PRF-22 needs an allowed stall count stated when the founder confirms it.

Founder decisions recorded 9 October that shape this manifest:
- Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
- This game covers Business Coaching, the Staff pathways and NRPG onboarding.
- Build ahead of the Founder Master's order, playable slice only (L1�?"L8), fictional data.
- Local test identity only.
- Deferred with founder approval (decision 5): external training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.

Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.

Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
- D-onboarding: RESOLVED in v0.5 (21 modules; see change log). No longer blocks any level.
- D-assessors: named professional assessors. Blocks L24 directly and L19 through its L24 prerequisite.
- D-identity: real identity model. Blocks L23, L24 directly and L19 through its L24 prerequisite.

Rules:
- DONE needs every test for the level to pass on film, with a completion record, material, performance and rules tests passing, a cross-vendor review with no blocking finding, and receipts per BRIEF.
- A level declares its prerequisites. A BLOCKED or not-DONE prerequisite makes the level BLOCKED.
- Prerequisites are transitive: a level inherits the blockers of everything it depends on.

Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.

---

## TIER A �?" Owner-first vertical slice (L1�?"L8)

### L1 �?" Business profile and home base
- Prerequisites: none.
- ACC-1a owner creates a fictional business profile with an Australian address (AUD, local time).
- ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
- ACC-1c owner camera: wide shot tilting to the building.
- ACC-1d HUD: six-item top nav and four-stat header.
- RUL-1 home base state comes from the service.
- NEG-1 a profile with an address outside both Australia and New Zealand is refused.

### L2 �?" Technician claim: loop proof and instance
- Prerequisites: L1.
- ACC-2a technician assigned to the business enters the water-loss claim site from home base.
- ACC-2b moisture zones and drying progress visible on film.
- ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
- ACC-2d chosen option changes state; consequence visible.
- ACC-2e the claim is an instance: on completion the technician returns to home base with the change visible there.
- RUL-2a effects computed by the service only.
- RUL-2b an unsafe shortcut option appears only with its consequence shown and is marked as a simulation boundary.
- NEG-2a a client attempts to change an effect value; the service rejects it.
- NEG-2b an unsafe shortcut presented with no consequence fails the check.

### L3 �?" Workforce, roles and recruitment
- Prerequisites: L1.
- ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
- ACC-3b one person holds two roles; one shared record; no duplicate identity.
- ACC-3c each role sees and performs only its permitted actions.
- ACC-3d owner posts a role vacancy and selects a fictional candidate; the hire adds a person record.
- RUL-3a a role change keeps earned progression.
- NEG-3a a role attempts an action outside its permissions; denied with reason and audit entry.
- NEG-3b a role attempts to read restricted information of another role; access denied.

### L4 �?" Baseline capability and first resource decision
- Prerequisites: L3.
- ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
- ACC-4b owner makes one resource or training decision; consequence visible.
- ACC-4c the same baseline and decision are available in the non-game dashboard with identical outcomes (RUL-4 parity).
- ACC-4d every decision card has a text alternative and keyboard-only operation.
- NEG-4a a simulated value shown without its simulation label fails.
- NEG-4b the four progression values (Reputation, Business Credits, Capability, Industry Contribution) combined into one number fails.

### L5 �?" Claim management and fairness
- Prerequisites: L2, L3.
- ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
- ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5a).
- ACC-5c claim progresses with no two roles online at once.
- ACC-5d fairness: a two-person business with excellent quality outscores a larger business with poor quality on the same claim (RUL-5b).
- RUL-5c every claim-quality deduction traces to a stated rule (explainable scoring).

### L6 �?" Regional map, Queensland
- Prerequisites: L1.
- ACC-6a map zooms Australia ��' Queensland.
- ACC-6b claim cluster shows as an operational marker from service state.
- ACC-6c breadcrumb shows WORLD ��' REGION ��' NETWORK ��' BUSINESS.
- NEG-6 a decorative region with no operational data is flagged.

### L7 �?" Mission Control twin
- Prerequisites: L3, L4.
- ACC-7a owner view shows staff, equipment and capability with provenance on every value.
- ACC-7b simulated values labelled "simulation".
- ACC-7c Mission Control World tab reads the same state (parity).
- NEG-7 a value without provenance fails.

### L8 �?" Business coaching: first session
- Prerequisites: L1�?"L5.
- ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
- RUL-8a no registration wall before the world is visible.
- NEG-8 a streak loss, timer or purchase-to-progress in the flow fails.

---

## TIER B �?" Staff pathways, coaching depth, onboarding, content (L9�?"L20)

### L9 �?" Team development, trainer role and culture
- Prerequisites: L3, L4.
- ACC-9a owner assigns training and mentoring; workload and fatigue shown.
- ACC-9b a trainer-role user runs a session; the mentee's record updates and the trainer gains Industry Contribution (trainer action, distinct from owner-assigned training).
- ACC-9c team culture score shown and labelled simulation.
- RUL-9 mentoring raises a mentee's capability more than attendance alone.

### L10 �?" Management and operations
- Prerequisites: L3, L5.
- ACC-10 manager allocates resources, supervises a claim and runs a quality check, each permitted by role.
- NEG-10 a supervisor attempts an owner-only action; denied.

### L11 �?" Administration
- Prerequisites: L3, L5.
- ACC-11 admin completes intake, customer communication and document control.
- RUL-11 poor documentation lowers claim quality.

### L12 �?" Estimator
- Prerequisites: L3, L5.
- ACC-12 estimator completes scope and estimate; estimate error produces a consequence.

### L13 �?" Temporary and surge worker
- Prerequisites: L2, L3.
- ACC-13 completes short onboarding and one simple authorised task.
- NEG-13 attempts a task outside authority; refused.

### L14 �?" Business growth, finances, succession and branches
- Prerequisites: L5, L9.
- ACC-14a capacity and branch expansion change only from earned capability and quality.
- ACC-14b owner names a successor for a senior role; succession shown.
- ACC-14c home base visual upgrade occurs only when a capability milestone is reached.
- RUL-14a spending alone changes no growth value.
- RUL-14b business finances change only from decisions and claim outcomes.
- NEG-14 a cosmetic upgrade with no capability milestone is refused.

### L15 �?" Equipment and supplier bay
- Prerequisites: L1.
- ACC-15 supplier demo available.
- RUL-15 buying a supplier item changes no earned value.

### L16 �?" Events and Demo Day hall
- Prerequisites: L8.
- ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
- RUL-16 each stage yields its stated value.

### L17 �?" Claim loss set (12 scenarios �- 3 tiers)
- Prerequisites: L2, L5.
- ACC-17a 36 scenarios load from data validated against the authoring schema.
- ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
- RUL-17 a mastered scenario yields no repeat major points (farming test).

### L18 �?" NRPG onboarding modules 1�?"12
- Prerequisites: L1, L3.
- ACC-18a modules 1�?"12 completed in order.
- ACC-18b each module records a learned state, never demonstrated.
- ACC-18c art compliance check on this level's screens (quality-bar points 1�?"7).

### L19 �?" NRPG onboarding modules 13�?"21, eligibility display
- Prerequisites: L18; L24 (evidence verification). BLOCKED by D-assessors and D-identity via its L24 prerequisite.
- ACC-19a modules 13�?"21 completed.
- ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
- NEG-19 eligibility shown with fewer than all modules fails.
- ACC-19c art compliance check on this level's screens.

### L20 �?" Interlocking claim across roles
- Prerequisites: L10, L11, L12, L13.
- ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
- RUL-20 a technician error creates a documentation consequence for the administrator.
- ACC-20c asynchronous: progresses with no two roles online together.

---

## TIER C �?" Polish (L21�?"L22)

### L21 �?" Art direction pass
- Prerequisites (explicit list): L1�?"L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
- ACC-21 all seven quality-bar points pass on the reviewer's frames for every screen in L1�?"L17 and L20.
- MAT semantic audit on every mesh used in those levels.

### L22 �?" Performance and presets
- Prerequisites: L21.
- PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.

---

## TIER D �?" Blocked (L23�?"L24)

### L23 �?" Identity and resume
- Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
- ACC-23a player signs in on one device; progress saved.
- ACC-23b same player resumes on a second device; progress identical.
- NEG-23a a second person cannot read the first person's progress.
- NEG-23b a role change does not duplicate the person record.

### L24 �?" Learning and community records
- Prerequisites: L23; D-assessors (BLOCKED).
- ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
- ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
- NEG-24a simulated activity alone cannot reach DEMONSTRATED.
- NEG-24b an expired record shows as expired, never as current.
- NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
- ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.

---

## Requirement crosswalk (Spec 03)

Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.

| Spec 03 | Requirement | Level / test IDs | Status |
|---|---|---|---|
| 9.1A | Consequence model | L2 ACC-2d, RUL-2a | covered |
| 9.1B | Staff, roster, training | L3 ACC-3a, L9 ACC-9a | covered |
| 9.1B | Recruitment | L3 ACC-3d | covered |
| 9.1B | Temporary labour | L13 ACC-13 | covered |
| 9.1B | Succession | L14 ACC-14b | covered |
| 9.1B | Team culture | L9 ACC-9c | covered (simulation-labelled) |
| 9.1B | Finances | L14 RUL-14b | covered |
| 9.1B | Branches, performance | L14 ACC-14a | covered |
| 9.1C | Water and structural drying | L2 ACC-2b, L3 equipment via L2 | covered |
| 9.1C | Fire, mould, bio, asbestos, electrical, WHS, chemicals | none | GAP |
| 9.2 | One world state, many renderers | L1 RUL-1, L7 ACC-7c | covered |
| 9.2 | Visual language | L21 ACC-21 | covered |
| 9.3A | Home base evolution | L1 ACC-1b, L14 ACC-14c, NEG-14 | covered |
| 9.3B | CARSI Campus district | none | GAP (CARSI-owned; not approved) |
| 9.3C | NRPG Headquarters district | L19 ACC-19b | partial: eligibility only; GAP for membership, mentoring, forums |
| 9.3D | Disaster Recovery centre | none | GAP |
| 9.3E | Synthex Media district | none | GAP |
| 9.3F | Equipment and supplier district | L15 ACC-15, RUL-15 | covered |
| 9.3G | Event and Demo Day district | L16 ACC-16, RUL-16 | covered |
| 9.3H | Claim sites | L2 ACC-2a, ACC-2e | covered |
| 9.3I | Regional map | L6 ACC-6a, ACC-6b | covered |
| 9.3 | Navigation grammar | L6 ACC-6c | covered |
| 9.4 | Owner, administrator, estimator, senior technician, technician, temporary | L3 ACC-3a, L11, L12, L13 | covered |
| 9.4 | New technician | L2 ACC-2a | partial: one claim only; CARSI owns the rest |
| 9.4 | Trainer and mentor | L9 ACC-9b | covered |
| 9.4 | Work placement, career entry | none | GAP (not approved) |
| 9.4 | External training provider | none | GAP (approved deferral, decision 5) |
| 9.4 | Creator and event participant | none | GAP (approved deferral, decision 5) |
| 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
| 9.5 | Owner path | ACC-1a, ACC-3a, ACC-4a, ACC-5a, ACC-8, ACC-18a, ACC-19a | covered |
| 9.5 | 21-module NRPG / business onboarding (added v0.5) | L18 ACC-18a, L19 ACC-19a, ACC-19b, NEG-19 | covered (L19 BLOCKED through L24) |
| 9.5 | Management, administration, estimator, temporary paths | ACC-10, ACC-11, ACC-12, ACC-13 | covered |
| 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
| 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
| 9.6A | First session, owner | L8 ACC-8 | covered |
| 9.6A | First session, technician | L2 ACC-2a�?"2d | covered for the single claim |
| 9.7 | Business fairness | L5 ACC-5d, RUL-5b | covered |
| 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 ACC-23a�?"b | covered |
| 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
| 9.9 | Consequence and trade-offs | L2 ACC-2c, ACC-2d | covered |
| 9.9 | Unsafe shortcut boundary | L2 RUL-2b, NEG-2b | covered |
| 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
| 9.11 | Accessibility and non-game mode | L4 ACC-4c, ACC-4d | covered for dashboard and text; other accessibility modes GAP |
| 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
| 9.13 | Business digital twin | L7 ACC-7a, ACC-7b, NEG-7 | covered |
| 9.14 | Hub and instance | L1 RUL-1, L2 ACC-2e | covered |
| 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred (decision 5) |
| 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
| 10.2 | Four separate progression values | L4 NEG-4b, L7 ACC-7b | covered |
| 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
| 10.4 | Claim quality scoring | L5 RUL-5c, L11 RUL-11 | covered |
| 11 | Events, Demo Days | L16 ACC-16 | covered |
| 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
| 9A | Spatial and XR | none | GAP (approved deferral, decision 5) |

Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.

## Founder ratification
- Gate G2 (structure): v0.4 structure ratified "as written", including the transitive prerequisite rule and the explicit L21 list.
- G2 (v0.5 onboarding change): RATIFIED by the founder (Phill McGurk) in chat, 11 October 2026: 21 modules; L18 = 1�?"12, L19 = 13�?"21. Ratified text is the committed v0.5 file.
- Approve or reject each GAP row listed above (not approved as deferrals).
- Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).

## Scoped decisions (not part of ratification)
- D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.
# RESTORATION WORLD �?" BRIEF v1.4 (Godot 4.7 client, staged build)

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
4. Level manifest: levels 1�?"22 structure approved; exact checks written before each level is built.
5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
7. Engine: Godot 4.7.
8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
9. Identity: one local test identity. Real identity model not decided; levels 23�?"24 blocked.
10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.

## OPEN (blocking)
- Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
- Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
- Approval of listed GAP rows (gate G3). The LEVEL_MANIFEST.md v0.5 onboarding change is ratified (gate G2).

## ROUND 0 / ROUND 1 / ROUND 2 �?" CROSS-VENDOR REVIEW GATE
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
- Ladder: LEARNED ��' REMEMBERED ��' SIMULATED ��' DEMONSTRATED ��' VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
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
3. Identity: levels 23�?"24 wait for the identity ruling.
4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
6. A blocking review finding not cleared in three rounds.
7. Governance not in place (see GOVERNANCE.md): no protected action runs.
# HANDOFF �?" Restoration World

## Session 5, part 2: L1 built (read this first)

Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).

L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
- Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit 1d982737, on top of 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 106 vitest tests (59 scenario, 9 schema, 38 service) and strict tsc pass, exit 0.
- Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 7 gdUnit tests pass (two new: create_business wire shape; HUD shows only service values).
- Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs nine controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (36,589,250 bytes, sha256 2f8ed024...a53d in level-run.json) stays on disk and is gitignored.
- Audits: client/harness/scene_audit.gd (new): every mesh from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 7 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
- Phase 4 gate on client (this commit) / service 1d982737: 14/14 PASS including 6 controls (receipts/phase4/).
- Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
- Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
- Cross-vendor review brief: docs/checks/L1-REVIEW-PROMPT.md; receipt receipts/L1/round1-codex.md (run_review.py, binds to the reviewed head; verdict recorded in the receipts commit).

Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.

Founder decisions open: sending commits to the remote (unchanged from Session 4; a review binds to the exact commit, and the service branch now carries 1d982737 unpushed). Next: L2 (technician claim) and L3 (workforce) both list L1 as their only prerequisite; write their exact checks and show them before building.

---

## Session 5 update

Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.

Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.

Done this session, commit 61562b5 (done-gate contract w_414f5155ae49 v3, 3 criteria, `donectl verify` PASS bound to 61562b5: C1 check_textures, C2 check_kit, C3 material_audit with control, all exit 0; v1/v2 were superseded only to fix the Godot executable path in the C3 recipe, since cmd.exe does not resolve the WinGet link; two local-only lines were added to .git/info/exclude for the settings backup and the Godot log folder a headless run creates under client/Godot/):
- Provenance: each texture's md5 equals the md5 Poly Haven publishes (api.polyhaven.com/files), licence CC0 1.0, 2,911,397 bytes total. Logged per file in client/assets/textures/textures-manifest.json and ASSET_LOG.md. Checker tools/check_textures.py re-fetches the publisher md5 live; a network failure is UNPROVEN (exit 2), never a pass. Control: a stray file in the folder makes it FAIL.
- Kit rebuilt with UVs in world metres (tools/build_room_kit.py `uv_metres`); tools/check_kit.py checks TEXCOORD_0, sha256 vs manifest, triangle budget. Control: the previous .glb files have no TEXCOORD_0.
- Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.
- gltf-transform re-run on the rebuilt kit: 48 to 52 bytes saved per file, originals kept.
- Phase 4 gate re-run on client 61562b5 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0), so the new assets did not break the export scan, smoke probe or benchmark.
- Cross-vendor review A1 (receipts/roundA1-codex.md, REVIEWED-HEAD e4658ff): `VERDICT: BLOCKED`, four BLOCKING findings, all checker gaps, none about the assets: (1) equipment .glb files never opened or inventoried; (2) triangle counts read from the manifest, not the files; (3) material slots matched by file name, so a renamed map passes; (4) roughness channel remap, normal Y inversion and tiling never checked. Notes: fixed material list, control not per-check, file totals are not scene budgets, sha256/authors/physical size unchecked, live provenance UNPROVEN in the reviewer's offline sandbox.
- Review A2 (receipts/roundA2-codex.md, REVIEWED-HEAD ddd7823): `VERDICT: CLEARED FOR USE`. All four A1 findings resolved with file and line. The reviewer independently decoded all eight GLBs (212 triangles, hashes match, UVs match the metre projection) and confirmed the ARM/ORM channel order and +Y normals against Godot's documentation. Six NOTES, none blocking: (1) live publisher provenance stays UNPROVEN inside the reviewer's offline sandbox, and `--control` there exits 1 because the publisher-mismatch control needs fetched data (on this PC with network it passes); (2) authors and physical size are checked for presence, not correctness; (3) a UV-scale regression inside a GLB would pass check_kit (only presence of TEXCOORD_0 is checked); (4) a GLB with its BIN chunk removed would pass check_kit; (5) normal_scale 0 would pass the material audit; (6) scene budgets stay deferred to L1. Carry (3), (4), (5) into the L1 checks when a scene first uses the kit.
- Phase 4 gate re-run on client ddd7823 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0).
- Round A2 fixes (this session): tools/check_kit.py hashes, parses and counts both kit and equipment from the GLB accessors and compares to the manifests, inventory both ways, `--control` plants five defects; tools/check_textures.py checks sha256, authors, physical size and that the file name matches the entry's asset and map, `--control` plants six defects; client/harness/material_audit.gd binds each slot to the canonical path and manifest asset+map, checks texture_repeat, reads each texture's .import (identity channel remap, normal_map_invert_y false, roughness/src_normal empty, size_limit 0, mipmaps on, compress/mode 2 VRAM) and reconciles the materials folder against the audited set, `--control` plants ten defects each asserted by its own finding. The six .import files were switched to mipmaps on and VRAM compression (what Godot's detect_3d would do on first 3D use) and re-imported. ASSET_LOG now calls the sums inventory totals.
- Line endings: a Python patch step wrote CRLF into files that are LF in this repo; they were converted back. receipts/roundP12-codex.md (captured Codex output, mixed CRLF/LF like roundP11) was caught by that sweep and is now uniformly CRLF; its text, including the verdict and REVIEWED-HEAD lines, is unchanged. kit-manifest.json stays CRLF as Blender writes it (same as HEAD and equipment-manifest.json).

Founder decisions open: (1) OK or reject each of the six texture files (name, source, size in textures-manifest.json; all CC0, no spend); until then every entry says `founder_ok: pending`. (2) Go-ahead for L1 (UNI-2953), not started. (3) The Session 4 remote-publishing decisions are unchanged. Sending this commit to the remote needs a fresh gate run, review and receipt first (a review binds to the exact commit; P12 covers 1b193f6 only).

Next in Phase 5: apply the two materials to kit pieces when the first scene uses the kit (L1); equipment textures or "included free inference" props; then L1 per checks/L1-exact-checks.md.

---

## Session 4 update

PHASE 4 REVIEW CLEARED. Round P11 returned `VERDICT: CLEARED FOR USE` with no blocking findings (receipts/roundP11-codex.md, reviewed head 6f5ff9ea9a6d4beedf488ca94b4c5b988a3e7af2; the gate PASS at 14/14 was run on the same code, commit 231fcfa, receipts committed as 6f5ff9e). The founder answered the Session 3 question by telling the agent to keep going ("continue"), which this session treated as approval of more Phase 4 fix rounds. All local; nothing pushed, merged, published or paid for.

Founder decisions now open: (1) go-ahead for Phase 5 assets (UNI-2952) and L1 (UNI-2953), neither started; (2) whether to push branch rw/uni-2951-service (service worktree, 8deff5f5 and earlier) and this repo via `python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>` (needs a signed receipt for the exact commit; merges and publishes are founder-only). Nothing was pushed.

Sweep wf_b27b4c54-f96 finished (22 agents, 0 errors). Its final critic judged another round on number scanners and JSON parsers unlikely to find a blocker. Two of its gaps were closed by reading code: run_harness.py:90-91 writes the service's evidence response as raw bytes (nothing re-serialised before the checker reads it), and scenario.ts:70-74 accepts only an exact key set whose only number is expectedRevision, with state numbers set to constants (scenario.ts:103), so no command number reaches state arithmetic. Angles the critic named that nobody has tested, in case a P12 is wanted: a lost or retried response in the Godot client, string classifiers in the checker (id and stage tests), run-file change between the client's read and the checker's read, evidence from a different listener than the client used, Python/Node/Godot version differences, replaying events through an independent reducer, numbers and strings the service puts in responses, live mode.

Open P11 notes (none blocking): a missing run file path still raises FileNotFoundError instead of returning a reason (check_completion.py, the run-file open); the service keeps the last of a duplicated key in a direct HTTP command (the checker refuses duplicate-key files, Godot never writes them); checkpoint timing has no independent evidence; non-ASCII actor names are refused (service decodes the header as Latin-1); sign of zero not kept; fixed-port listener check; probe omissions; benchmark raw samples.

Review rounds and what cleared them:
- P4 findings 1 and 2: RESOLVED (P5). P5 finding 3, invented response fields: RESOLVED (P6). P6 finding 2, nested bool vs number: RESOLVED (P7c).
- P7c finding 2, a number JSON cannot carry (1e400): RESOLVED (P9). P9 finding 2, 1e-400 reads as 0 and 0.10000000000000001 as 0.1: RESOLVED in the service (P10 confirmed, service 8deff5f5).
- P10 finding 2, a run file declaring 100.000000000000001 (Python and Godot read it as 100.0): fixed in the checker (tools/check_completion.py, commit 81f0dd6); RESOLVED (P11, forgery control F20).
- Pattern: every round finds one more spelling of one class, "what the client sent vs what the evidence holds". The service reader (http-server.ts readJson) and the checker (_read) now share one rule: a number's written digits must equal its value. An independent sweep (workflow numeric-fidelity-sweep, run wf_b27b4c54-f96: 5 read-only lenses plus skeptics) ran before round P11. Fixed from it (commits 04eda96, 90cd69f): the checker now reads checkpoint after_action (reachable whole number, hits in the client's order), finds setup events by position instead of the goto- id prefix, and refuses unreadable, non-object, repeated-key and over-nested files with a reason instead of raising. Sweep notes left open (fail-closed, not fixed): non-ASCII actor names are logged as Latin-1 by the service and the run is refused; the Godot client keeps about 15 significant digits; sign of zero is not kept; run_harness.py does not catch a checker error.

State: client repo reviewed at 6f5ff9e; service worktree D:/ug-wt-rw-service branch rw/uni-2951-service at 8deff5f5 (unchanged since P10). Last full gate PASS: 14/14 on code 231fcfa / service 8deff5f5, 36 checker unit tests, forgery controls F8-F22.

Do not change tracked code without a new gate run and review: a review binds to the exact commit.

Lesson: never leave the shell in a subfolder. The tool hook paths in .claude/settings.json are relative to the repo root, so a shell left in tools\ blocked every tool call until the founder made a temporary folder link (tools\docs to docs\) and removed it again; verified removed, docs\ intact (38 files).

Same notes still open as Session 3, plus: checkpoint positions and order are now checked, but their timing has no independent evidence; a missing path and an explicit null are conflated in an assertion; the harness accepts any listener on its fixed port; P3 notes 6, 11, 12, 14.

---

## Session 3 update

STOPPED again: Phase 4 review P4 returned BLOCKED (receipts/roundP4-codex.md, reviewed head 040789f). Do not start a 5th round or Phase 5 / L1 without a founder go-ahead.

Done this session (all local; nothing pushed, merged or published, nothing paid for):
- Manifest v0.5 RATIFIED by the founder (UNI-2949): commit 85636d5. DR-001 closed. Gate G2 is fully ratified. Remaining open gate: G3 (GAP rows).
- Phase 4 gate re-run on c8e41f0 / service bac4ccc0: 70 service tests + strict tsc pass, 20 checker tests pass, phase4_check 14/14 PASS incl. 6 controls. Receipts committed: 040789f.
- Review P4: P3 findings 8 and 9 RESOLVED. Finding 10 only partly resolved. Two BLOCKING findings:
  1. Privileged control requests that fail transport checks (malformed /test/reset, /test/fixture, /test/goto return 400; oversized /test/goto returns 413) are rejected in http-server.ts:119 before logging, so the attempt log shows zero attempts. Fix: log them, add negative controls.
  2. check_completion.py:98 uses only the last control and ignores earlier attempts. A real sequence (goto, rejected hidden reflect, goto, three smoke actions) passed. Fix: run_harness.py:70 shares one service across runs, so capture an attempt-sequence baseline before each client launch and validate every attempt after it, including exactly the declared setup.
- Notes (not blocking): checkpoint positions (after_action) not verified; attempt snapshots mutable in-process (world-service.ts:122/179); probe.gd does not exercise --rw-run or reset/goto/fixture (P3 note 11); debug_console.gd:56 reads /world without a test-mode check; gen-gdscript.ts:36 hardcodes schema version 1; bench raw samples not kept.
- This is review round 4 on Phase 4 (P1, P3, P4 returned verdicts; P2 had none). BRIEF stop condition 6 (blocking finding not cleared in three rounds) still applies.

Founder decision needed: approve a 5th round to fix the two blocking findings (recommended, both are small and the fix is specified above), or change the approach.

Not started: Phase 5 assets (UNI-2952), L1 (UNI-2953).

---

## Session 2 update

STOPPED on BRIEF stop condition 6: a blocking review finding not cleared in three rounds (Phase 4, UNI-2951).

Done this session (all local; nothing pushed, merged or published):
- Manifest v0.5 (UNI-2949): onboarding = 21 modules (Spec 03 ��9.5); DR-001 logged in DECISION_REGISTER.md; BRIEF v1.4, PLAN v1.5. Review D3 BLOCKED, fixed; D4 CLEARED. Awaiting founder ratification of v0.5.
- Enforcer hook (UNI-2950, Done): .claude/settings.json, PreToolUse gate on every tool with onFailure=block, SessionStart injects PRODUCTION-RULES.md; PowerShell tool and codex/artlist/higgsfield/minimax MCP servers denied in this repo. Review H1 BLOCKED, fixed; H2 CLEARED. Enforcer classifier itself still NOT cleared.
- Phase 4 harness (UNI-2951, NOT cleared):
  - Service: local worktree D:\ug-wt-rw-service of CleanExpo/Unite-Group, local branch rw/uni-2951-service (from origin/codex/uni-2774-world-playtest), commits 4e901d44, 427c138b. Event-sourced WorldService around scenario.ts, service-owned permission check with denial audit, loopback HTTP, test-only privileged controls, JSON schema + GDScript generator. 66 vitest tests + strict tsc pass. node_modules is a junction to D:\Unite-Group\Unite-Group\apps\web\node_modules. The main Unite-Group checkout was not touched.
  - Client: client/ (Godot 4.7.2). DebugConsole and run executor under client/debug/, excluded from the player export. Export scan + exported smoke probe, completion-record checker, run driver, live benchmark (record-only), gdUnit4 v6.2.2 (works on 4.7.2; its README lists up to 4.6). Godot 4.7.2 export templates installed after SHA-512 match.
  - Gate: python tools/phase4_check.py -> 14/14 PASS incl. 6 controls (receipts/phase4/).
  - Reviews: P1 BLOCKED (4 findings); P2 NO VERDICT (reviewer provider content flag); P3 BLOCKED. P1 findings 1, 3, 4 resolved. Still open: completion records are not fully bound to service evidence (P3 findings 8-10): typed actions not bound to recorded commands; intermediate state contents not verified against the service; rejected attempts (invalid, stale, conflict, replay) not logged by the service.
- Recommended fix (needs founder go-ahead for a 4th review round): test service keeps an attempt log of every command (actor, command, result code, returned state); checker compares the record's commands, responses and states field-for-field against that log and binds each declared action to its command and actor. Then P4 review.

Not started (halted by the stop): Phase 5 assets (UNI-2952), L1 (UNI-2953).

---

# Session 1 handoff (original)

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
3. Phase 5 foundation assets (UNI-2952). DONE: Blender kit (5 pieces), equipment (3), HUD theme, shared environment, `client/assets/ASSET_LOG.md` (212 triangles, no spend), gltf-transform run (no gain on bare meshes). Phase 4 pushed to CleanExpo/Restoration-World as `rw/uni-2951-phase4` (no PR). OPEN: Poly Haven CC0 textures, one founder OK per file (name, source, size), licence logged per file; then re-run gltf-transform and check the 2 GB texture budget. Any new commit needs a fresh gate run, review and receipt before another push.
4. L1 per approved exact checks (checks\L1-exact-checks.md), shown to the founder before build.
5. Continue levels in manifest order; blocked prerequisites mark dependents BLOCKED.

## Stop conditions
Money; credentials; identity; production release; founder-intent conflict (log to DECISION_REGISTER.md); blocking review finding not cleared in three rounds; governance not in place.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:/Users/Disaster Recovery 4/.codex/skills/code-review/SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 180ms:
---
name: code-review
description: Run a comprehensive code review
---

# Code Review Skill

Conduct a thorough code review for quality, security, and maintainability with severity-rated feedback.

## When to Use

This skill activates when:
- User requests "review this code", "code review"
- Before merging a pull request
- After implementing a major feature
- User wants quality assessment

## What It Does

## GPT-5.4 Guidance Alignment

- Default to concise, evidence-dense progress and completion reporting unless the user or risk level requires more detail.
- Treat newer user task updates as local overrides for the active workflow branch while preserving earlier non-conflicting constraints.
- If correctness depends on additional inspection, retrieval, execution, or verification, keep using the relevant tools until the review is grounded.
- Continue through clear, low-risk, reversible next steps automatically; ask only when the next step is materially branching, destructive, or preference-dependent.

Delegates to the `code-reviewer` agent (THOROUGH tier) for deep analysis:

1. **Identify Changes**
   - Run `git diff` to find changed files
   - Determine scope of review (specific files or entire PR)

2. **Review Categories**
   - **Security** - Hardcoded secrets, injection risks, XSS, CSRF
   - **Code Quality** - Function size, complexity, nesting depth
   - **Performance** - Algorithm efficiency, N+1 queries, caching
   - **Best Practices** - Naming, documentation, error handling
   - **Maintainability** - Duplication, coupling, testability

3. **Severity Rating**
   - **CRITICAL** - Security vulnerability (must fix before merge)
   - **HIGH** - Bug or major code smell (should fix before merge)
   - **MEDIUM** - Minor issue (fix when possible)
   - **LOW** - Style/suggestion (consider fixing)

4. **Specific Recommendations**
   - File:line locations for each issue
   - Concrete fix suggestions
   - Code examples where applicable

## Agent Delegation

```
delegate(
  role="code-reviewer",
  tier="THOROUGH",
  prompt="CODE REVIEW TASK

Review code changes for quality, security, and maintainability.

Scope: [git diff or specific files]

Review Checklist:
- Security vulnerabilities (OWASP Top 10)
- Code quality (complexity, duplication)
- Performance issues (N+1, inefficient algorithms)
- Best practices (naming, documentation, error handling)
- Maintainability (coupling, testability)

Output: Code review report with:
- Files reviewed count
- Issues by severity (CRITICAL, HIGH, MEDIUM, LOW)
- Specific file:line locations
- Fix recommendations
- Approval recommendation (APPROVE / REQUEST CHANGES / COMMENT)"
)
```

## External Model Consultation (Preferred)

The code-reviewer agent SHOULD consult Codex for cross-validation.

### Protocol
1. **Form your OWN review FIRST** - Complete the review independently
2. **Consult for validation** - Cross-check findings with Codex
3. **Critically evaluate** - Never blindly adopt external findings
4. **Graceful fallback** - Never block if tools unavailable

### When to Consult
- Security-sensitive code changes
- Complex architectural patterns
- Unfamiliar codebases or languages
- High-stakes production code

### When to Skip
- Simple refactoring
- Well-understood patterns
- Time-critical reviews
- Small, isolated changes

### Tool Usage
Before first MCP tool use, call `ToolSearch("mcp")` to discover deferred MCP tools.
Use `mcp__x__ask_codex` with `agent_role: "code-reviewer"`.
If ToolSearch finds no MCP tools, fall back to the `code-reviewer` agent.

**Note:** Codex calls can take up to 1 hour. Consider the review timeline before consulting.

## Output Format

```
CODE REVIEW REPORT
==================

Files Reviewed: 8
Total Issues: 15

CRITICAL (0)
-----------
(none)

HIGH (3)
--------
1. src/api/auth.ts:42
   Issue: User input not sanitized before SQL query
   Risk: SQL injection vulnerability
   Fix: Use parameterized queries or ORM

2. src/components/UserProfile.tsx:89
   Issue: Password displayed in plain text in logs
   Risk: Credential exposure
   Fix: Remove password from log statements

3. src/utils/validation.ts:15
   Issue: Email regex allows invalid formats
   Risk: Accepts malformed emails
   Fix: Use proven email validation library

MEDIUM (7)
----------
...

LOW (5)
-------
...

RECOMMENDATION: REQUEST CHANGES

Critical security issues must be addressed before merge.
```

## Review Checklist

The code-reviewer agent checks:

### Security
- [ ] No hardcoded secrets (API keys, passwords, tokens)
- [ ] All user inputs sanitized
- [ ] SQL/NoSQL injection prevention
- [ ] XSS prevention (escaped outputs)
- [ ] CSRF protection on state-changing operations
- [ ] Authentication/authorization properly enforced

### Code Quality
- [ ] Functions < 50 lines (guideline)
- [ ] Cyclomatic complexity < 10
- [ ] No deeply nested code (> 4 levels)
- [ ] No duplicate logic (DRY principle)
- [ ] Clear, descriptive naming

### Performance
- [ ] No N+1 query patterns
- [ ] Appropriate caching where applicable
- [ ] Efficient algorithms (avoid O(n��) when O(n) possible)
- [ ] No unnecessary re-renders (React/Vue)

### Best Practices
- [ ] Error handling present and appropriate
- [ ] Logging at appropriate levels
- [ ] Documentation for public APIs
- [ ] Tests for critical paths
- [ ] No commented-out code

## Approval Criteria

**APPROVE** - No CRITICAL or HIGH issues, minor improvements only
**REQUEST CHANGES** - CRITICAL or HIGH issues present
**COMMENT** - Only LOW/MEDIUM issues, no blocking concerns


## Scenario Examples

**Good:** The user says `continue` after the workflow already has a clear next step. Continue the current branch of work instead of restarting or re-asking the same question.

**Good:** The user changes only the output shape or downstream delivery step (for example `make a PR`). Preserve earlier non-conflicting workflow constraints and apply the update locally.

**Bad:** The user says `continue`, and the workflow restarts discovery or stops before the missing verification/evidence is gathered.

## Use with Other Skills

**With Team:**
```
/team "review recent auth changes and report findings"
```
Includes coordinated review execution across specialized agents.

**With Ralph:**
```
/ralph code-review then fix all issues
```
Review code, get feedback, fix until approved.

**With Ultrawork:**
```
/ultrawork review all files in src/
```
Parallel code review across multiple files.

## Best Practices

- **Review early** - Catch issues before they compound
- **Review often** - Small, frequent reviews better than huge ones
- **Address CRITICAL/HIGH first** - Fix security and bugs immediately
- **Consider context** - Some "issues" may be intentional trade-offs
- **Learn from reviews** - Use feedback to improve coding practices

codex
I’m using the code-review skill for this read-only review. I’ll check the service rules, scene audits, and recorded evidence in parallel, with the final report in the brief’s required format.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@('docs/checks/L1-exact-checks.md','docs/BRIEF.md','client/debug/run_executor.gd','tools/run_level.py') | ForEach-Object { "'$reviewPath = $_; $reviewLine = 0; Get-Content -Encoding UTF8 -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0}:{1}: {2}' -f "'$reviewPath,$reviewLine,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 232ms:
docs/checks/L1-exact-checks.md:1: # L1 - Business profile and home base: exact checks
docs/checks/L1-exact-checks.md:2: 
docs/checks/L1-exact-checks.md:3: Approved by the founder ("go ahead with L1", 11 October 2026) and built in session 5. Evidence per check is in receipts/L1/ (frames, level-run.json, record, service evidence) and docs/HANDOFF.md; the cross-vendor review brief is checks/L1-REVIEW-PROMPT.md. Nothing here is DONE until the filmed run is ACCEPTED and the review returns CLEARED FOR USE.
docs/checks/L1-exact-checks.md:4: 
docs/checks/L1-exact-checks.md:5: ## Setup
docs/checks/L1-exact-checks.md:6: - Fictional business profile only: name, Australian address, AUD, local time (Australia/Brisbane).
docs/checks/L1-exact-checks.md:7: - Test identity only. No real person, no real business.
docs/checks/L1-exact-checks.md:8: 
docs/checks/L1-exact-checks.md:9: ## Checks
docs/checks/L1-exact-checks.md:10: - ACC-1a Create profile. Pass: profile saved with an Australian address; currency AUD; time zone set. Fail: any missing field, or a non-AU/NZ address is accepted.
docs/checks/L1-exact-checks.md:11: - ACC-1b Open home base. Pass: office, dispatch, equipment bay, vehicle area and drying storage all visible in the film at the first checkpoint. Fail: any of the five missing or shown as placeholder cubes.
docs/checks/L1-exact-checks.md:12: - ACC-1c Owner camera. Pass: a wide shot tilts and zooms to the building within the run. Fail: camera stays fixed or cuts.
docs/checks/L1-exact-checks.md:13: - ACC-1d HUD. Pass: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities) and four-stat header visible. Fail: any item missing or renamed.
docs/checks/L1-exact-checks.md:14: - RUL-1 Service owns state. Pass: home base state read from the service matches the client display. Fail: the client shows a value the service does not hold.
docs/checks/L1-exact-checks.md:15: - NEG-1 Bad address. Pass: a profile with an address outside both Australia and New Zealand is refused with a reason. Fail: it is accepted.
docs/checks/L1-exact-checks.md:16: 
docs/checks/L1-exact-checks.md:17: ## Evidence required
docs/checks/L1-exact-checks.md:18: - Run recording (run.avi) and checkpoint PNGs at: wide view, office, equipment bay.
docs/checks/L1-exact-checks.md:19: - Completion record: actions run = 4, assertions run = all of ACC-1a to NEG-1. Mismatch fails the run.
docs/checks/L1-exact-checks.md:20: - Material audit (semantic) on every mesh in the home base.
docs/checks/L1-exact-checks.md:21: - Performance: record numbers only for L1; pass conditions apply from L22.
docs/checks/L1-exact-checks.md:22: - Cross-vendor review of frames and code: no blocking finding.
docs/checks/L1-exact-checks.md:23: 
docs/checks/L1-exact-checks.md:24: ## Prerequisites
docs/checks/L1-exact-checks.md:25: - None. L1 is the first level.
docs/checks/L1-exact-checks.md:26: 
docs/checks/L1-exact-checks.md:27: ## Blocked until
docs/checks/L1-exact-checks.md:28: - Governance gates G1 (enforcer) and G2 (manifest ratified) are approved. See PLAN.md.
docs/BRIEF.md:1: # RESTORATION WORLD - BRIEF v1.4 (Godot 4.7 client, staged build)
docs/BRIEF.md:2: 
docs/BRIEF.md:3: Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
docs/BRIEF.md:4: 
docs/BRIEF.md:5: ## AUTHORITY
docs/BRIEF.md:6: - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
docs/BRIEF.md:7: - Source order, highest first:
docs/BRIEF.md:8:   1. Legal, safety and security rules (any source).
docs/BRIEF.md:9:   2. Founder Master Intent v1.2 (Google Drive).
docs/BRIEF.md:10:   3. Linear "Project $3B Spec 03".
docs/BRIEF.md:11:   4. Spec 06.
docs/BRIEF.md:12:   5. Linear UNI-2774.
docs/BRIEF.md:13:   6. This brief and LEVEL_MANIFEST.md.
docs/BRIEF.md:14: - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
docs/BRIEF.md:15: - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
docs/BRIEF.md:16: 
docs/BRIEF.md:17: ## FOUNDER DECISIONS RECORDED (9 October)
docs/BRIEF.md:18: 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
docs/BRIEF.md:19: 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
docs/BRIEF.md:20: 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
docs/BRIEF.md:21: 4. Level manifest: levels 1-22 structure approved; exact checks written before each level is built.
docs/BRIEF.md:22: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
docs/BRIEF.md:23: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
docs/BRIEF.md:24: 7. Engine: Godot 4.7.
docs/BRIEF.md:25: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
docs/BRIEF.md:26: 9. Identity: one local test identity. Real identity model not decided; levels 23-24 blocked.
docs/BRIEF.md:27: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
docs/BRIEF.md:28: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
docs/BRIEF.md:29: 12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
docs/BRIEF.md:30: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
docs/BRIEF.md:31: 
docs/BRIEF.md:32: ## OPEN (blocking)
docs/BRIEF.md:33: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
docs/BRIEF.md:34: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
docs/BRIEF.md:35: - Approval of listed GAP rows (gate G3). The LEVEL_MANIFEST.md v0.5 onboarding change is ratified (gate G2).
docs/BRIEF.md:36: 
docs/BRIEF.md:37: ## ROUND 0 / ROUND 1 / ROUND 2 - CROSS-VENDOR REVIEW GATE
docs/BRIEF.md:38: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
docs/BRIEF.md:39: - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
docs/BRIEF.md:40: - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
docs/BRIEF.md:41: - The review gates the next phase only. It does not certify the build.
docs/BRIEF.md:42: 
docs/BRIEF.md:43: ## ARCHITECTURE RULE
docs/BRIEF.md:44: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
docs/BRIEF.md:45: - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
docs/BRIEF.md:46: - Mission Control's World tab reads the same state.
docs/BRIEF.md:47: - JSON schema defined once; GDScript types generated from it.
docs/BRIEF.md:48: 
docs/BRIEF.md:49: ## PLAYTEST HARNESS
docs/BRIEF.md:50: - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
docs/BRIEF.md:51: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
docs/BRIEF.md:52: - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
docs/BRIEF.md:53: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
docs/BRIEF.md:54: - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
docs/BRIEF.md:55: 
docs/BRIEF.md:56: ## LEVELS
docs/BRIEF.md:57: - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
docs/BRIEF.md:58: - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
docs/BRIEF.md:59: - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
docs/BRIEF.md:60: - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
docs/BRIEF.md:61: 
docs/BRIEF.md:62: ## EVIDENCE AND LANGUAGE
docs/BRIEF.md:63: - Ladder: LEARNED  REMEMBERED  SIMULATED  DEMONSTRATED  VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
docs/BRIEF.md:64: - Never "certified" or "ready for certification" against a person.
docs/BRIEF.md:65: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
docs/BRIEF.md:66: - Australian and New Zealand addresses, AUD and local time.
docs/BRIEF.md:67: 
docs/BRIEF.md:68: ## ASSETS
docs/BRIEF.md:69: - Textures and skies: Poly Haven (CC0), licence recorded per file.
docs/BRIEF.md:70: - Buildings and rooms: modular kit modelled in Blender.
docs/BRIEF.md:71: - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
docs/BRIEF.md:72: - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
docs/BRIEF.md:73: 
docs/BRIEF.md:74: ## RECEIPTS AND REPORTING
docs/BRIEF.md:75: - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
docs/BRIEF.md:76: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
docs/BRIEF.md:77: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
docs/BRIEF.md:78: 
docs/BRIEF.md:79: ## STOP CONDITIONS
docs/BRIEF.md:80: 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
docs/BRIEF.md:81: 2. Credentials: any sign-in the agent doesn't already hold.
docs/BRIEF.md:82: 3. Identity: levels 23-24 wait for the identity ruling.
docs/BRIEF.md:83: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
docs/BRIEF.md:84: 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
docs/BRIEF.md:85: 6. A blocking review finding not cleared in three rounds.
docs/BRIEF.md:86: 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
client/debug/run_executor.gd:1: extends Node
client/debug/run_executor.gd:2: ## Scripted run executor. DEBUG HARNESS BUILDS ONLY (lives under res://debug/).
client/debug/run_executor.gd:3: ## Reads a run file, prepares the isolated test service, sends each action as an ORDINARY command
client/debug/run_executor.gd:4: ## (the service applies every rule), evaluates assertions against the state the service returns,
client/debug/run_executor.gd:5: ## and writes a completion record. tools/check_completion.py then rejects any record whose counts,
client/debug/run_executor.gd:6: ## checkpoints or file hash do not match the run file.
client/debug/run_executor.gd:7: ##
client/debug/run_executor.gd:8: ## Run file shape (JSON):
client/debug/run_executor.gd:9: ## {"run_id": "...", "setup": {"goto": "briefing"},
client/debug/run_executor.gd:10: ##  "actions": [{"type": "decide", "choice": "seek-support"} | {"type": "reflect"} | {"type": "complete"}
client/debug/run_executor.gd:11: ##              | {"raw": {...}}   (send exactly this payload, for negative tests)
client/debug/run_executor.gd:12: ##              optional "actor": "<id>" sends as another identity; "" sends none (negative tests)],
client/debug/run_executor.gd:13: ##  "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"}
client/debug/run_executor.gd:14: ##                 | {"after_action": 1, "response": "status", "equals": 409}],
client/debug/run_executor.gd:15: ##  "checkpoints": [{"name": "after-decide", "after_action": 1}]}
client/debug/run_executor.gd:16: ## A checkpoint may name a camera view ("camera": "wide"). With --rw-checkpoints=<dir> (filmed level runs, not headless),
client/debug/run_executor.gd:17: ## each checkpoint moves the main scene's camera to that view, re-reads the service into the display, saves the frame as
client/debug/run_executor.gd:18: ## <dir>/<name>.png and records what the scene displayed under "display" (compared with the service state by tools/run_level.py).
client/debug/run_executor.gd:19: 
client/debug/run_executor.gd:20: var _record := {}
client/debug/run_executor.gd:21: var _display := {}
client/debug/run_executor.gd:22: var _checkpoint_dir := ""
client/debug/run_executor.gd:23: 
client/debug/run_executor.gd:24: 
client/debug/run_executor.gd:25: func run(run_file: String, record_path: String) -> void:
client/debug/run_executor.gd:26: 	var exit_code := await _run(run_file, record_path)
client/debug/run_executor.gd:27: 	get_tree().quit(exit_code)
client/debug/run_executor.gd:28: 
client/debug/run_executor.gd:29: 
client/debug/run_executor.gd:30: func _run(run_file: String, record_path: String) -> int:
client/debug/run_executor.gd:31: 	var text := FileAccess.get_file_as_string(run_file)
client/debug/run_executor.gd:32: 	var spec: Variant = JSON.parse_string(text)
client/debug/run_executor.gd:33: 	if typeof(spec) != TYPE_DICTIONARY:
client/debug/run_executor.gd:34: 		return _fail(record_path, "run file is not a JSON object")
client/debug/run_executor.gd:35: 	var console: Node = get_node_or_null("/root/DebugConsole")
client/debug/run_executor.gd:36: 	if console == null:
client/debug/run_executor.gd:37: 		await get_tree().process_frame
client/debug/run_executor.gd:38: 		console = get_node_or_null("/root/DebugConsole")
client/debug/run_executor.gd:39: 	if console == null:
client/debug/run_executor.gd:40: 		return _fail(record_path, "DebugConsole not present")
client/debug/run_executor.gd:41: 	if not await console.is_test_service():
client/debug/run_executor.gd:42: 		return _fail(record_path, "service is not the isolated test service")
client/debug/run_executor.gd:43: 
client/debug/run_executor.gd:44: 	var client := RWServiceClient.new(console.test_service_url)
client/debug/run_executor.gd:45: 	add_child(client)
client/debug/run_executor.gd:46: 	var setup: Dictionary = spec.get("setup", {})
client/debug/run_executor.gd:47: 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
client/debug/run_executor.gd:48: 	if not prep.ok:
client/debug/run_executor.gd:49: 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
client/debug/run_executor.gd:50: 	await client.refresh()
client/debug/run_executor.gd:51: 
client/debug/run_executor.gd:52: 	var actions: Array = spec.get("actions", [])
client/debug/run_executor.gd:53: 	var assertions: Array = spec.get("assertions", [])
client/debug/run_executor.gd:54: 	var checkpoints: Array = spec.get("checkpoints", [])
client/debug/run_executor.gd:55: 	var responses: Array = []
client/debug/run_executor.gd:56: 	var commands_sent: Array = []
client/debug/run_executor.gd:57: 	var states: Array = [client.state.duplicate(true)]
client/debug/run_executor.gd:58: 	var checkpoints_hit: Array = []
client/debug/run_executor.gd:59: 	var actions_run := 0
client/debug/run_executor.gd:60: 	var run_id := String(spec.get("run_id", "run"))
client/debug/run_executor.gd:61: 	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
client/debug/run_executor.gd:62: 	var scene := get_tree().current_scene
client/debug/run_executor.gd:63: 	if scene != null and scene.has_method("camera_ready"):
client/debug/run_executor.gd:64: 		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
client/debug/run_executor.gd:65: 
client/debug/run_executor.gd:66: 	await _checkpoint(checkpoints, 0, checkpoints_hit)
client/debug/run_executor.gd:67: 	for i in actions.size():
client/debug/run_executor.gd:68: 		var action: Dictionary = actions[i]
client/debug/run_executor.gd:69: 		var command: Dictionary
client/debug/run_executor.gd:70: 		if action.has("raw"):
client/debug/run_executor.gd:71: 			command = action.raw
client/debug/run_executor.gd:72: 		else:
client/debug/run_executor.gd:73: 			var id := "%s-%d" % [run_id, i + 1]
client/debug/run_executor.gd:74: 			match String(action.get("type", "")):
client/debug/run_executor.gd:75: 				RWTypes.COMMANDTYPE_DECIDE:
client/debug/run_executor.gd:76: 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
client/debug/run_executor.gd:77: 				RWTypes.COMMANDTYPE_REFLECT:
client/debug/run_executor.gd:78: 					command = RWTypes.reflect(id, client.revision())
client/debug/run_executor.gd:79: 				RWTypes.COMMANDTYPE_COMPLETE:
client/debug/run_executor.gd:80: 					command = RWTypes.complete(id, client.revision())
client/debug/run_executor.gd:81: 				_:
client/debug/run_executor.gd:82: 					command = action
client/debug/run_executor.gd:83: 		var response: Dictionary = await client.send(command, action.get("actor", null))
client/debug/run_executor.gd:84: 		var body: Variant = response.body
client/debug/run_executor.gd:85: 		var is_dict := typeof(body) == TYPE_DICTIONARY
client/debug/run_executor.gd:86: 		commands_sent.append(command)
client/debug/run_executor.gd:87: 		responses.append({
client/debug/run_executor.gd:88: 			"status": response.status,
client/debug/run_executor.gd:89: 			"code": String(body.get("code", "")) if is_dict else "",
client/debug/run_executor.gd:90: 			"reason": String(body.get("reason", "")) if is_dict else "",
client/debug/run_executor.gd:91: 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
client/debug/run_executor.gd:92: 		})
client/debug/run_executor.gd:93: 		await client.refresh()
client/debug/run_executor.gd:94: 		states.append(client.state.duplicate(true))
client/debug/run_executor.gd:95: 		actions_run += 1
client/debug/run_executor.gd:96: 		await _checkpoint(checkpoints, actions_run, checkpoints_hit)
client/debug/run_executor.gd:97: 
client/debug/run_executor.gd:98: 	var assertions_run := 0
client/debug/run_executor.gd:99: 	var assertions_passed := 0
client/debug/run_executor.gd:100: 	var results: Array = []
client/debug/run_executor.gd:101: 	for a in assertions:
client/debug/run_executor.gd:102: 		assertions_run += 1
client/debug/run_executor.gd:103: 		var after := int(a.get("after_action", actions_run))
client/debug/run_executor.gd:104: 		var actual: Variant = null
client/debug/run_executor.gd:105: 		if a.has("path"):
client/debug/run_executor.gd:106: 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
client/debug/run_executor.gd:107: 		elif a.has("response") and after >= 1 and after <= responses.size():
client/debug/run_executor.gd:108: 			actual = responses[after - 1].get(String(a.response))
client/debug/run_executor.gd:109: 		var passed := _same(actual, a.get("equals"))
client/debug/run_executor.gd:110: 		if passed:
client/debug/run_executor.gd:111: 			assertions_passed += 1
client/debug/run_executor.gd:112: 		results.append({"assertion": a, "actual": actual, "passed": passed})
client/debug/run_executor.gd:113: 
client/debug/run_executor.gd:114: 	_record = {
client/debug/run_executor.gd:115: 		"run_id": run_id,
client/debug/run_executor.gd:116: 		"run_file_sha256": FileAccess.get_sha256(run_file),
client/debug/run_executor.gd:117: 		"actions_run": actions_run,
client/debug/run_executor.gd:118: 		"assertions_run": assertions_run,
client/debug/run_executor.gd:119: 		"assertions_passed": assertions_passed,
client/debug/run_executor.gd:120: 		"checkpoints_hit": checkpoints_hit,
client/debug/run_executor.gd:121: 		"results": results,
client/debug/run_executor.gd:122: 		"commands_sent": commands_sent,
client/debug/run_executor.gd:123: 		"responses": responses,
client/debug/run_executor.gd:124: 		"states": states,
client/debug/run_executor.gd:125: 		"final_state": client.state,
client/debug/run_executor.gd:126: 		"godot_version": Engine.get_version_info().string,
client/debug/run_executor.gd:127: 		"debug_build": OS.is_debug_build(),
client/debug/run_executor.gd:128: 	}
client/debug/run_executor.gd:129: 	if not _display.is_empty():
client/debug/run_executor.gd:130: 		_record["display"] = _display
client/debug/run_executor.gd:131: 	_write(record_path)
client/debug/run_executor.gd:132: 	return 0 if assertions_passed == assertions_run else 1
client/debug/run_executor.gd:133: 
client/debug/run_executor.gd:134: 
client/debug/run_executor.gd:135: func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
client/debug/run_executor.gd:136: 	for c in checkpoints:
client/debug/run_executor.gd:137: 		if int(c.get("after_action", -1)) == after:
client/debug/run_executor.gd:138: 			var name := String(c.get("name", ""))
client/debug/run_executor.gd:139: 			hit.append(name)
client/debug/run_executor.gd:140: 			if _checkpoint_dir != "":
client/debug/run_executor.gd:141: 				await _capture(name, String(c.get("camera", "")))
client/debug/run_executor.gd:142: 
client/debug/run_executor.gd:143: 
client/debug/run_executor.gd:144: ## Film evidence for one checkpoint: camera to the named view, display re-read from the service, frame saved.
client/debug/run_executor.gd:145: func _capture(name: String, view: String) -> void:
client/debug/run_executor.gd:146: 	var scene := get_tree().current_scene
client/debug/run_executor.gd:147: 	if scene == null:
client/debug/run_executor.gd:148: 		return
client/debug/run_executor.gd:149: 	if view != "" and scene.has_method("show_view"):
client/debug/run_executor.gd:150: 		await scene.show_view(view)
client/debug/run_executor.gd:151: 	if scene.has_method("refresh"):
client/debug/run_executor.gd:152: 		await scene.refresh()
client/debug/run_executor.gd:153: 	if scene.has_method("displayed_state"):
client/debug/run_executor.gd:154: 		_display[name] = scene.displayed_state()
client/debug/run_executor.gd:155: 	if DisplayServer.get_name() == "headless":
client/debug/run_executor.gd:156: 		return
client/debug/run_executor.gd:157: 	await RenderingServer.frame_post_draw
client/debug/run_executor.gd:158: 	var img := get_viewport().get_texture().get_image()
client/debug/run_executor.gd:159: 	img.save_png(_checkpoint_dir.path_join(name + ".png"))
client/debug/run_executor.gd:160: 
client/debug/run_executor.gd:161: 
client/debug/run_executor.gd:162: func _dig(state: Variant, path: String) -> Variant:
client/debug/run_executor.gd:163: 	var cur: Variant = state
client/debug/run_executor.gd:164: 	for part in path.split("."):
client/debug/run_executor.gd:165: 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
client/debug/run_executor.gd:166: 			return null
client/debug/run_executor.gd:167: 		cur = cur[part]
client/debug/run_executor.gd:168: 	return cur
client/debug/run_executor.gd:169: 
client/debug/run_executor.gd:170: 
client/debug/run_executor.gd:171: func _same(a: Variant, b: Variant) -> bool:
client/debug/run_executor.gd:172: 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
client/debug/run_executor.gd:173: 		return float(a) == float(b)
client/debug/run_executor.gd:174: 	return typeof(a) == typeof(b) and a == b
client/debug/run_executor.gd:175: 
client/debug/run_executor.gd:176: 
client/debug/run_executor.gd:177: func _fail(record_path: String, reason: String) -> int:
client/debug/run_executor.gd:178: 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
client/debug/run_executor.gd:179: 	_write(record_path)
client/debug/run_executor.gd:180: 	push_error(reason)
client/debug/run_executor.gd:181: 	return 2
client/debug/run_executor.gd:182: 
client/debug/run_executor.gd:183: 
client/debug/run_executor.gd:184: func _write(record_path: String) -> void:
client/debug/run_executor.gd:185: 	if record_path == "":
client/debug/run_executor.gd:186: 		print(JSON.stringify(_record))
client/debug/run_executor.gd:187: 		return
client/debug/run_executor.gd:188: 	var f := FileAccess.open(record_path, FileAccess.WRITE)
client/debug/run_executor.gd:189: 	f.store_string(JSON.stringify(_record, "  "))
client/debug/run_executor.gd:190: 	f.close()
tools/run_level.py:1: """Filmed level run (L1 onward): one scripted run against the ISOLATED TEST service, recorded with Godot's Movie Maker.
tools/run_level.py:2: 
tools/run_level.py:3: Unlike tools/run_harness.py (headless, Phase 4), the client runs in a window so the film and the checkpoint frames exist:
tools/run_level.py:4:   <out>/run.avi                         Movie Maker recording of the whole run (record-keeping only; never a performance measure)
tools/run_level.py:5:   <out>/checkpoints/<name>.png          the frame at each checkpoint, after the camera moved to the checkpoint's view
tools/run_level.py:6:   <out>/<run>.record.json               the client's completion record (now with a "display" snapshot per checkpoint)
tools/run_level.py:7:   <out>/<run>.service-evidence.json     the service's own attempt log, fetched by this tool
tools/run_level.py:8:   <out>/level-run.json                  the verdict and every reason
tools/run_level.py:9: 
tools/run_level.py:10: ACCEPTED requires all of: check_completion accepts the record against the service attempt log (as in Phase 4); run.avi
tools/run_level.py:11: exists and declares at least MIN_FRAMES frames; every checkpoint PNG exists at the run resolution and is not blank; and at
tools/run_level.py:12: every checkpoint what the scene DISPLAYED equals what the SERVICE held (L1 RUL-1): the display snapshot is compared, field
tools/run_level.py:13: for field, with the recorded state after that checkpoint's action, which check_completion has already bound to the
tools/run_level.py:14: service's attempt log. Controls then prove each new check can fail: a display snapshot with a value the service never held,
tools/run_level.py:15: a missing frame, a blank frame, a film with no frames. Each must be rejected for its own reason.
tools/run_level.py:16: 
tools/run_level.py:17: Usage: python tools/run_level.py client/harness/runs/l1-home-base.json [--service-dir D:\\ug-wt-rw-service] [--out receipts/L1]
tools/run_level.py:18: exit 0 = ACCEPTED and every control behaved, 1 = otherwise
tools/run_level.py:19: """
tools/run_level.py:20: import argparse
tools/run_level.py:21: import copy
tools/run_level.py:22: import hashlib
tools/run_level.py:23: import json
tools/run_level.py:24: import os
tools/run_level.py:25: import shutil
tools/run_level.py:26: import struct
tools/run_level.py:27: import subprocess
tools/run_level.py:28: import sys
tools/run_level.py:29: 
tools/run_level.py:30: import zlib
tools/run_level.py:31: 
tools/run_level.py:32: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
tools/run_level.py:33: sys.path.insert(0, os.path.join(ROOT, "tools"))
tools/run_level.py:34: import check_completion  # noqa: E402
tools/run_level.py:35: import run_harness as rh  # noqa: E402
tools/run_level.py:36: 
tools/run_level.py:37: WIDTH, HEIGHT, FPS = 1920, 1080, 30
tools/run_level.py:38: MIN_FRAMES = 60           # two seconds of film at FPS
tools/run_level.py:39: MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
tools/run_level.py:40: NONE = "-"
tools/run_level.py:41: NAV = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
tools/run_level.py:42: STATS = {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
tools/run_level.py:43: AREAS = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]
tools/run_level.py:44: 
tools/run_level.py:45: 
tools/run_level.py:46: def run_client_filmed(run_file, record, service_url, out):
tools/run_level.py:47:     cp_dir = os.path.join(out, "checkpoints")
tools/run_level.py:48:     shutil.rmtree(cp_dir, ignore_errors=True)
tools/run_level.py:49:     os.makedirs(cp_dir)
tools/run_level.py:50:     avi = os.path.join(out, "run.avi")
tools/run_level.py:51:     if os.path.exists(avi):
tools/run_level.py:52:         os.remove(avi)
tools/run_level.py:53:     args = [rh.GODOT, "--path", rh.CLIENT, "--write-movie", avi, "--fixed-fps", str(FPS), "--resolution", f"{WIDTH}x{HEIGHT}", "--",
tools/run_level.py:54:             f"--rw-run={run_file}", f"--rw-record={record}", f"--rw-test-service={service_url}", f"--rw-service={service_url}",
tools/run_level.py:55:             f"--rw-checkpoints={cp_dir}"]
tools/run_level.py:56:     return subprocess.run(args, capture_output=True, text=True, timeout=600), avi, cp_dir
tools/run_level.py:57: 
tools/run_level.py:58: 
tools/run_level.py:59: def avi_frames(path):
tools/run_level.py:60:     """(declared, present): dwTotalFrames from the AVI main header, and the video frame chunks actually present in the
tools/run_level.py:61:     movi list. None if the file is not an AVI with a main header. A header alone proves nothing: a film cut after its
tools/run_level.py:62:     header still declares every frame, so the chunks are counted."""
tools/run_level.py:63:     try:
tools/run_level.py:64:         with open(path, "rb") as f:
tools/run_level.py:65:             data = f.read()
tools/run_level.py:66:     except OSError:
tools/run_level.py:67:         return None
tools/run_level.py:68:     if len(data) < 12 or data[:4] != b"RIFF" or data[8:12] != b"AVI ":
tools/run_level.py:69:         return None
tools/run_level.py:70:     declared, present, pos = None, 0, 12
tools/run_level.py:71:     while pos + 8 <= len(data):
tools/run_level.py:72:         tag, size = data[pos:pos + 4], struct.unpack("<I", data[pos + 4:pos + 8])[0]
tools/run_level.py:73:         if tag == b"LIST":
tools/run_level.py:74:             kind = data[pos + 8:pos + 12]
tools/run_level.py:75:             if kind == b"hdrl" and data[pos + 12:pos + 16] == b"avih":
tools/run_level.py:76:                 declared = struct.unpack("<I", data[pos + 36:pos + 40])[0]
tools/run_level.py:77:             if kind == b"movi":
tools/run_level.py:78:                 inner = pos + 12
tools/run_level.py:79:                 end = min(pos + 8 + size, len(data))
tools/run_level.py:80:                 while inner + 8 <= end:
tools/run_level.py:81:                     sub, sub_size = data[inner:inner + 4], struct.unpack("<I", data[inner + 4:inner + 8])[0]
tools/run_level.py:82:                     if sub[2:4] in (b"dc", b"db") and inner + 8 + sub_size <= len(data):
tools/run_level.py:83:                         present += 1
tools/run_level.py:84:                     inner += 8 + sub_size + (sub_size & 1)
tools/run_level.py:85:         pos += 8 + size + (size & 1)
tools/run_level.py:86:     return None if declared is None else (declared, present)
tools/run_level.py:87: 
tools/run_level.py:88: 
tools/run_level.py:89: PNG_SIG = b"\x89PNG\r\n\x1a\n"
tools/run_level.py:90: PNG_CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}  # colour type -> samples per pixel
tools/run_level.py:91: 
tools/run_level.py:92: 
tools/run_level.py:93: def png_read(path):
tools/run_level.py:94:     """(width, height, distinct colour count capped at MIN_COLOURS + 1) of an 8-bit non-interlaced PNG, read with the
tools/run_level.py:95:     standard library only (the done gate runs this file without the user's site-packages, so no Pillow). Raises ValueError
tools/run_level.py:96:     on anything that is not such a PNG. Counting stops as soon as more than MIN_COLOURS colours are seen."""
tools/run_level.py:97:     with open(path, "rb") as f:
tools/run_level.py:98:         data = f.read()
tools/run_level.py:99:     if data[:8] != PNG_SIG:
tools/run_level.py:100:         raise ValueError("not a PNG")
tools/run_level.py:101:     pos, width, height, depth, ctype, interlace, idat = 8, 0, 0, 0, 0, 0, []
tools/run_level.py:102:     while pos + 8 <= len(data):
tools/run_level.py:103:         length, kind = struct.unpack(">I4s", data[pos:pos + 8])
tools/run_level.py:104:         body = data[pos + 8:pos + 8 + length]
tools/run_level.py:105:         if kind == b"IHDR":
tools/run_level.py:106:             width, height, depth, ctype, _, _, interlace = struct.unpack(">IIBBBBB", body)
tools/run_level.py:107:         elif kind == b"IDAT":
tools/run_level.py:108:             idat.append(body)
tools/run_level.py:109:         elif kind == b"IEND":
tools/run_level.py:110:             break
tools/run_level.py:111:         pos += 12 + length
tools/run_level.py:112:     if depth != 8 or ctype not in PNG_CHANNELS or interlace != 0:
tools/run_level.py:113:         raise ValueError(f"unsupported PNG (bit depth {depth}, colour type {ctype}, interlace {interlace})")
tools/run_level.py:114:     bpp = PNG_CHANNELS[ctype]
tools/run_level.py:115:     stride = width * bpp
tools/run_level.py:116:     raw = zlib.decompress(b"".join(idat))
tools/run_level.py:117:     if len(raw) != (stride + 1) * height:
tools/run_level.py:118:         raise ValueError("PNG image data is truncated")
tools/run_level.py:119:     prev = bytearray(stride)
tools/run_level.py:120:     colours = set()
tools/run_level.py:121:     for y in range(height):
tools/run_level.py:122:         start = y * (stride + 1)
tools/run_level.py:123:         ftype = raw[start]
tools/run_level.py:124:         cur = bytearray(raw[start + 1:start + 1 + stride])
tools/run_level.py:125:         if ftype == 1:
tools/run_level.py:126:             for i in range(bpp, stride):
tools/run_level.py:127:                 cur[i] = (cur[i] + cur[i - bpp]) & 0xFF
tools/run_level.py:128:         elif ftype == 2:
tools/run_level.py:129:             for i in range(stride):
tools/run_level.py:130:                 cur[i] = (cur[i] + prev[i]) & 0xFF
tools/run_level.py:131:         elif ftype == 3:
tools/run_level.py:132:             for i in range(stride):
tools/run_level.py:133:                 cur[i] = (cur[i] + ((cur[i - bpp] if i >= bpp else 0) + prev[i]) // 2) & 0xFF
tools/run_level.py:134:         elif ftype == 4:
tools/run_level.py:135:             for i in range(stride):
tools/run_level.py:136:                 a = cur[i - bpp] if i >= bpp else 0
tools/run_level.py:137:                 b = prev[i]
tools/run_level.py:138:                 c = prev[i - bpp] if i >= bpp else 0
tools/run_level.py:139:                 pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
tools/run_level.py:140:                 pred = a if pa <= pb and pa <= pc else (b if pb <= pc else c)
tools/run_level.py:141:                 cur[i] = (cur[i] + pred) & 0xFF
tools/run_level.py:142:         elif ftype != 0:
tools/run_level.py:143:             raise ValueError(f"PNG row {y} has unknown filter type {ftype}")
tools/run_level.py:144:         if len(colours) <= MIN_COLOURS:
tools/run_level.py:145:             colours.update(bytes(cur[i:i + bpp]) for i in range(0, stride, bpp))
tools/run_level.py:146:         prev = cur
tools/run_level.py:147:     return width, height, len(colours)
tools/run_level.py:148: 
tools/run_level.py:149: 
tools/run_level.py:150: def png_write_solid(path, width, height, rgb):
tools/run_level.py:151:     """Writes a single-colour 8-bit RGB PNG (used by the controls; replaces Pillow's Image.new)."""
tools/run_level.py:152:     def chunk(kind, body):
tools/run_level.py:153:         return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body) & 0xFFFFFFFF)
tools/run_level.py:154:     row = b"\x00" + bytes(rgb) * width
tools/run_level.py:155:     png = PNG_SIG + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
tools/run_level.py:156:     png += chunk(b"IDAT", zlib.compress(row * height)) + chunk(b"IEND", b"")
tools/run_level.py:157:     with open(path, "wb") as f:
tools/run_level.py:158:         f.write(png)
tools/run_level.py:159: 
tools/run_level.py:160: 
tools/run_level.py:161: def png_check(path):
tools/run_level.py:162:     """None if the frame is a real rendered frame at the run resolution; otherwise the reason."""
tools/run_level.py:163:     if not os.path.isfile(path):
tools/run_level.py:164:         return f"frame missing: {os.path.basename(path)}"
tools/run_level.py:165:     try:
tools/run_level.py:166:         width, height, colours = png_read(path)
tools/run_level.py:167:     except (OSError, ValueError, zlib.error, struct.error) as e:
tools/run_level.py:168:         return f"frame unreadable: {os.path.basename(path)} ({e})"
tools/run_level.py:169:     if (width, height) != (WIDTH, HEIGHT):
tools/run_level.py:170:         return f"frame {os.path.basename(path)} is {width}x{height}, expected {WIDTH}x{HEIGHT}"
tools/run_level.py:171:     if colours <= MIN_COLOURS:
tools/run_level.py:172:         return f"frame {os.path.basename(path)} is blank: {colours} distinct colours, a rendered frame has more than {MIN_COLOURS}"
tools/run_level.py:173:     return None
tools/run_level.py:174: 
tools/run_level.py:175: 
tools/run_level.py:176: def expected_display(state):
tools/run_level.py:177:     """What the HUD and area labels must show for a service state: every value from the state, NONE where the state holds none."""
tools/run_level.py:178:     business = state.get("business") if isinstance(state.get("business"), dict) else None
tools/run_level.py:179:     stats = {label: (str(int(business["stats"][key])) if business and isinstance(business.get("stats"), dict) and key in business["stats"] else NONE)
tools/run_level.py:180:              for key, label in STATS.items()}
tools/run_level.py:181:     a = business.get("address") if business and isinstance(business.get("address"), dict) else None
tools/run_level.py:182:     labels = {}
tools/run_level.py:183:     areas = state.get("homeBase", {}).get("areas", []) if isinstance(state.get("homeBase"), dict) else []
tools/run_level.py:184:     for area_id in AREAS:
tools/run_level.py:185:         labels[area_id] = next((str(x.get("label", "")) for x in areas if isinstance(x, dict) and x.get("id") == area_id), "")
tools/run_level.py:186:     return {
tools/run_level.py:187:         "nav": NAV,
tools/run_level.py:188:         "stats": stats,
tools/run_level.py:189:         "business_name": str(business["name"]) if business else NONE,
tools/run_level.py:190:         "address": f"{a['line1']}, {a['suburb']} {a['region']} {a['postcode']}, {a['country']}" if a else NONE,
tools/run_level.py:191:         "currency": str(business["currency"]) if business else NONE,
tools/run_level.py:192:         "time_zone": str(business["timeZone"]) if business else NONE,
tools/run_level.py:193:         "stage": str(state.get("stage", NONE)),
tools/run_level.py:194:         "revision": str(int(state["revision"])) if "revision" in state else NONE,
tools/run_level.py:195:         "area_labels": labels,
tools/run_level.py:196:     }
tools/run_level.py:197: 
tools/run_level.py:198: 
tools/run_level.py:199: def check_display(spec, rec):
tools/run_level.py:200:     """RUL-1: at every checkpoint the display equals the service state after that checkpoint's action."""
tools/run_level.py:201:     problems = []
tools/run_level.py:202:     display = rec.get("display")
tools/run_level.py:203:     if not isinstance(display, dict):
tools/run_level.py:204:         return ["record has no display snapshots"]
tools/run_level.py:205:     for cp in spec.get("checkpoints", []):
tools/run_level.py:206:         name = str(cp.get("name", ""))
tools/run_level.py:207:         after = int(cp.get("after_action", 0))
tools/run_level.py:208:         if name not in display:
tools/run_level.py:209:             problems.append(f"checkpoint {name}: no display snapshot")
tools/run_level.py:210:             continue
tools/run_level.py:211:         want = expected_display(rec["states"][after])
tools/run_level.py:212:         got = display[name]
tools/run_level.py:213:         for key in want:
tools/run_level.py:214:             if check_completion._norm(got.get(key)) != check_completion._norm(want[key]):
tools/run_level.py:215:                 problems.append(f"checkpoint {name}: display {key} = {json.dumps(got.get(key))}, service holds {json.dumps(want[key])}")
tools/run_level.py:216:         for key in got:
tools/run_level.py:217:             if key not in want:
tools/run_level.py:218:                 problems.append(f"checkpoint {name}: display shows {key}, which the service does not hold")
tools/run_level.py:219:     return problems
tools/run_level.py:220: 
tools/run_level.py:221: 
tools/run_level.py:222: def check_film(spec, avi, cp_dir):
tools/run_level.py:223:     problems = []
tools/run_level.py:224:     frames = avi_frames(avi) if os.path.isfile(avi) else None
tools/run_level.py:225:     if frames is None:
tools/run_level.py:226:         problems.append("run.avi missing or not an AVI with a main header")
tools/run_level.py:227:     elif frames[0] < MIN_FRAMES:
tools/run_level.py:228:         problems.append(f"run.avi declares {frames[0]} frames, fewer than {MIN_FRAMES}")
tools/run_level.py:229:     elif frames[1] != frames[0]:
tools/run_level.py:230:         problems.append(f"run.avi declares {frames[0]} frames but holds {frames[1]} frame chunks")
tools/run_level.py:231:     for cp in spec.get("checkpoints", []):
tools/run_level.py:232:         problem = png_check(os.path.join(cp_dir, f"{cp.get('name', '')}.png"))
tools/run_level.py:233:         if problem:
tools/run_level.py:234:             problems.append(problem)
tools/run_level.py:235:     return problems
tools/run_level.py:236: 
tools/run_level.py:237: 
tools/run_level.py:238: def controls(spec, rec, avi, cp_dir, tmp):
tools/run_level.py:239:     """Each control plants one defect and must be rejected for that reason. Returns [(label, behaved)]."""
tools/run_level.py:240:     out = []
tools/run_level.py:241:     forged = copy.deepcopy(rec)
tools/run_level.py:242:     first = str(spec["checkpoints"][0]["name"])
tools/run_level.py:243:     forged["display"][first]["business_name"] = "A Name The Service Never Held"
tools/run_level.py:244:     out.append(("display shows a business name the service never held", any("business_name" in p for p in check_display(spec, forged))))
tools/run_level.py:245:     forged = copy.deepcopy(rec)
tools/run_level.py:246:     forged["display"][first]["stats"]["Reputation"] = "50"
tools/run_level.py:247:     out.append(("display shows a stat value the service never held", any("stats" in p for p in check_display(spec, forged))))
tools/run_level.py:248:     forged = copy.deepcopy(rec)
tools/run_level.py:249:     forged["display"][first]["bonus"] = "99"
tools/run_level.py:250:     out.append(("display shows a field the service does not hold", any("does not hold" in p for p in check_display(spec, forged))))
tools/run_level.py:251:     forged = copy.deepcopy(rec)
tools/run_level.py:252:     del forged["display"][first]
tools/run_level.py:253:     out.append(("checkpoint without a display snapshot", any("no display snapshot" in p for p in check_display(spec, forged))))
tools/run_level.py:254: 
tools/run_level.py:255:     ctl = os.path.join(tmp, "checkpoints")
tools/run_level.py:256:     shutil.copytree(cp_dir, ctl)
tools/run_level.py:257:     os.remove(os.path.join(ctl, f"{first}.png"))
tools/run_level.py:258:     out.append(("missing checkpoint frame", any("frame missing" in p for p in check_film(spec, avi, ctl))))
tools/run_level.py:259:     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH, HEIGHT, (40, 40, 40))
tools/run_level.py:260:     out.append(("blank checkpoint frame", any("is blank" in p for p in check_film(spec, avi, ctl))))
tools/run_level.py:261:     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH // 2, HEIGHT // 2, (40, 40, 40))
tools/run_level.py:262:     out.append(("checkpoint frame at the wrong resolution", any("expected 1920x1080" in p for p in check_film(spec, avi, ctl))))
tools/run_level.py:263:     truncated = os.path.join(tmp, "run.avi")
tools/run_level.py:264:     with open(avi, "rb") as src, open(truncated, "wb") as dst:
tools/run_level.py:265:         dst.write(src.read(8192))
tools/run_level.py:266:     out.append(("film truncated to its header", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
tools/run_level.py:267:     with open(truncated, "wb") as dst:
tools/run_level.py:268:         dst.write(b"not a film")
tools/run_level.py:269:     out.append(("film that is not an AVI", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
tools/run_level.py:270:     return out
tools/run_level.py:271: 
tools/run_level.py:272: 
tools/run_level.py:273: def main():
tools/run_level.py:274:     ap = argparse.ArgumentParser()
tools/run_level.py:275:     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
tools/run_level.py:276:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "L1"))
tools/run_level.py:277:     ap.add_argument("run")
tools/run_level.py:278:     a = ap.parse_args()
tools/run_level.py:279:     a.out = os.path.abspath(os.path.expandvars(a.out))
tools/run_level.py:280:     os.makedirs(a.out, exist_ok=True)
tools/run_level.py:281:     run_file = os.path.abspath(a.run)
tools/run_level.py:282:     name = os.path.splitext(os.path.basename(run_file))[0]
tools/run_level.py:283:     with open(run_file, encoding="utf-8") as f:
tools/run_level.py:284:         spec = json.load(f)
tools/run_level.py:285:     summary = {"client_commit": rh.git_head(ROOT), "service_commit": rh.git_head(a.service_dir), "run": name,
tools/run_level.py:286:                "film": {"fps": FPS, "resolution": f"{WIDTH}x{HEIGHT}", "note": "Movie Maker recording; record-keeping only, never a performance measure"}}
tools/run_level.py:287: 
tools/run_level.py:288:     proc, url = rh.start_service(a.service_dir, "test", 8788)
tools/run_level.py:289:     try:
tools/run_level.py:290:         record = os.path.join(a.out, f"{name}.record.json")
tools/run_level.py:291:         if os.path.exists(record):
tools/run_level.py:292:             os.remove(record)
tools/run_level.py:293:         attempts_before = len(json.loads(rh.fetch_evidence(url))["attempts"])
tools/run_level.py:294:         r, avi, cp_dir = run_client_filmed(run_file, record, url, a.out)
tools/run_level.py:295:         evidence = os.path.join(a.out, f"{name}.service-evidence.json")
tools/run_level.py:296:         with open(evidence, "wb") as f:
tools/run_level.py:297:             f.write(rh.fetch_evidence(url))
tools/run_level.py:298:     finally:
tools/run_level.py:299:         rh.stop(proc)
tools/run_level.py:300: 
tools/run_level.py:301:     problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
tools/run_level.py:302:                 if os.path.exists(record) else ["no record written"])
tools/run_level.py:303:     rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
tools/run_level.py:304:     if not problems:
tools/run_level.py:305:         problems += check_display(spec, rec)
tools/run_level.py:306:     problems += check_film(spec, avi, cp_dir)
tools/run_level.py:307:     # The film is kept on disk beside this summary, not in git (tens of MB); its hash and size bind it to this run.
tools/run_level.py:308:     summary.update({"client_exit": r.returncode, "attempts_before": attempts_before, "problems": problems,
tools/run_level.py:309:                     "avi_frames": avi_frames(avi) if os.path.isfile(avi) else None,
tools/run_level.py:310:                     "avi_sha256": hashlib.sha256(open(avi, "rb").read()).hexdigest() if os.path.isfile(avi) else None,
tools/run_level.py:311:                     "avi_bytes": os.path.getsize(avi) if os.path.isfile(avi) else None,
tools/run_level.py:312:                     "checkpoints": {str(c.get("name")): os.path.join("checkpoints", f"{c.get('name')}.png") for c in spec.get("checkpoints", [])}})
tools/run_level.py:313:     accepted = not problems
tools/run_level.py:314:     print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
tools/run_level.py:315:     if r.returncode != 0:
tools/run_level.py:316:         print("client output (tail):", (r.stdout + r.stderr)[-1500:])
tools/run_level.py:317: 
tools/run_level.py:318:     ok_controls = True
tools/run_level.py:319:     if accepted:
tools/run_level.py:320:         tmp = os.path.join(a.out, "control")
tools/run_level.py:321:         shutil.rmtree(tmp, ignore_errors=True)
tools/run_level.py:322:         os.makedirs(tmp)
tools/run_level.py:323:         results = controls(spec, rec, avi, cp_dir, tmp)
tools/run_level.py:324:         summary["controls"] = {label: behaved for label, behaved in results}
tools/run_level.py:325:         for label, behaved in results:
tools/run_level.py:326:             print(("PASS control: " if behaved else "FAIL control: ") + label)
tools/run_level.py:327:             ok_controls &= behaved
tools/run_level.py:328:         shutil.rmtree(tmp, ignore_errors=True)
tools/run_level.py:329:     summary["verdict"] = "PASS" if accepted and ok_controls else "FAIL"
tools/run_level.py:330:     with open(os.path.join(a.out, "level-run.json"), "w", encoding="utf-8") as f:
tools/run_level.py:331:         json.dump(summary, f, indent=2)
tools/run_level.py:332:     print("LEVEL RUN:", summary["verdict"])
tools/run_level.py:333:     return 0 if summary["verdict"] == "PASS" else 1
tools/run_level.py:334: 
tools/run_level.py:335: 
tools/run_level.py:336: if __name__ == "__main__":
tools/run_level.py:337:     sys.exit(main())

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -Encoding UTF8 -LiteralPath 'docs/HANDOFF.md' -TotalCount 32; Get-ChildItem -LiteralPath 'receipts/L1' -Recurse | Select-Object FullName,Length" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewLine=0; Get-Content -Encoding UTF8 -LiteralPath '"'tools/check_completion.py' | ForEach-Object { "'$reviewLine++; '"'{0}: {1}' -f "'$reviewLine,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewLine=0; Get-Content -Encoding UTF8 -LiteralPath '"'client/debug/run_executor.gd' | ForEach-Object { "'$reviewLine++; if($reviewLine -ge 85) { '"'{0}: {1}' -f "'$reviewLine,$_ } }; Get-Content -Encoding UTF8 -LiteralPath '"'client/harness/runs/l1-home-base.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 235ms:
1: """Completion-record runner check. Rejects any scripted run whose record does not match its run file, or
2: does not match what the service itself recorded.
3: 
4: The client's own "passed" flags are NOT trusted. This checker recomputes every assertion from the
5: states and responses in the record, and cross-checks the record against independent service evidence
6: (GET /test/evidence: the service's accepted-command log, its permission-denial audit log, and its state).
7: 
8: Rejects when ANY of these hold:
9:   - the record has an error, is unreadable, or is missing a required field
10:   - run_id differs, or run_file_sha256 differs from the run file on disk
11:   - actions_run, len(commands_sent), len(responses) or len(states)-1 differ from the number of actions
12:   - assertions_run differs from the number of assertions; results do not list the run file's assertions in order
13:   - any assertion, recomputed here from the recorded states/responses, fails (whatever the record claims)
14:   - checkpoints_hit is not exactly the run file's checkpoints, in order
15:   - the run file, the record or the service evidence holds NaN, Infinity, an overflowing number, an integer beyond 2^53,
16:     or a number written with digits that differ from its value (100.000000000000001 reads as 100.0)
17:     (JSON cannot carry them exactly: a writer turns the first three into null, and the others merge different values)
18:   - the run file, the record or the service evidence is unreadable, is not an object, repeats an object key, or nests deeper
19:     than 32 levels (the checker returns that as a reason, it never raises)
20:   - a checkpoint's after_action is not a whole number from 0 to the number of actions, or checkpoints_hit is not the run
21:     file's checkpoints in the order the client records them (by position, then file order)
22:   - a recorded response has any field other than status, code, reason, replayed (the only ones the service evidences),
23:     or an assertion reads a response field other than those
24:   - the client exited non-zero (when the exit code is supplied)
25:   - no service evidence is supplied (unless --no-service-evidence is passed, for record-only unit checks)
26:   - with service evidence: the service's state differs from the record's final state; the service's
27:     accepted-command log differs from [setup commands] + [commands the record says were accepted];
28:     or the service's denial audit differs from the commands the record says were denied
29:   - with service evidence, against the service's attempt log (every attempt, accepted or rejected, with the
30:     state after it), taking EVERY attempt after the baseline (the service's attempt count just before the client
31:     launched): the first is not the run file's setup control; any other privileged control follows it; the number
32:     of attempts after setup is not the number of actions; for any action, the command the client says it sent, the command the service received,
33:     the actor, the response (status, code, reason, replayed) and the state after it differ; a typed action
34:     (decide, reflect, complete) was not sent as that type, with the id and revision the client's own prior state implies
35: 
36: Usage: python tools/check_completion.py <run.json> <record.json> <service-evidence.json> --attempts-before=N [--client-exit=N]
37:        python tools/check_completion.py <run.json> <record.json> --no-service-evidence   (record-only, not for acceptance)
38: exit 0 = accepted, 1 = rejected
39: """
40: import hashlib
41: import json
42: import math
43: import sys
44: from decimal import Decimal
45: 
46: DEFAULT_ACTOR = "local-test-identity"
47: TYPED = ("decide", "reflect", "complete")
48: 
49: 
50: MAX_SAFE_INTEGER = 2 ** 53 - 1
51: 
52: 
53: def _non_finite(root):
54:     """True if a parsed JSON document holds a number the service's evidence cannot return exactly: NaN or an infinite
55:     number (an overflowing literal such as 1e400 serialises as null), or an integer or whole-number float beyond
56:     2^53 (two different literals become the same number in the service, so the evidence cannot tell them apart)."""
57:     pending = [root]
58:     while pending:
59:         v = pending.pop()
60:         if isinstance(v, float) and (not math.isfinite(v) or (v.is_integer() and abs(v) > MAX_SAFE_INTEGER)):
61:             return True
62:         if isinstance(v, int) and not isinstance(v, bool) and abs(v) > MAX_SAFE_INTEGER:
63:             return True
64:         if isinstance(v, dict):
65:             pending.extend(v.values())
66:         elif isinstance(v, list):
67:             pending.extend(v)
68:     return False
69: 
70: 
71: def _position(checkpoint, n):
72:     """The action count after which a checkpoint fires, or None if it is not a whole number from 0 to n."""
73:     v = checkpoint.get("after_action") if isinstance(checkpoint, dict) else None
74:     if isinstance(v, bool) or not isinstance(v, (int, float)) or not float(v).is_integer() or not 0 <= v <= n:
75:         return None
76:     return int(v)
77: 
78: 
79: NON_FINITE = ("holds a number JSON cannot carry exactly (NaN, Infinity, an overflowing literal, an integer beyond 2^53, "
80:               "or digits that differ from the value they read as), so the evidence could lose or merge a value")
81: 
82: 
83: MAX_DEPTH = 32  # the service refuses a request nested deeper than this, so no honest file is
84: 
85: 
86: def _depth(root):
87:     deepest, pending = 0, [(root, 1)]
88:     while pending:
89:         v, d = pending.pop()
90:         if isinstance(v, (dict, list)):
91:             deepest = max(deepest, d)
92:             pending.extend((c, d + 1) for c in (v.values() if isinstance(v, dict) else v))
93:     return deepest
94: 
95: 
96: def _read(text, what):
97:     """Parse one JSON document the checker will trust. Returns (document, problem): problem is None, or why the file is
98:     refused. It never raises: the client's JSON reader accepts text Python refuses, and a raised error would abort the
99:     whole harness run instead of rejecting that file. Refused: unreadable, not an object, a number JSON cannot carry
100:     exactly (including digits that differ from the value they read as: 100.000000000000001 reads as 100.0, 1e-400 as 0.0),
101:     an object that repeats a key, and nesting deeper than the service accepts."""
102:     inexact, repeated = [], []
103: 
104:     def parse_float(literal):
105:         value = float(literal)
106:         try:
107:             if not math.isfinite(value) or Decimal(literal) != Decimal(repr(value)):
108:                 inexact.append(literal)
109:         except ArithmeticError:  # an exponent too large for Decimal to hold
110:             inexact.append(literal)
111:         return value
112: 
113:     def pairs(items):
114:         if len({k for k, _ in items}) != len(items):
115:             repeated.append(True)
116:         return dict(items)
117:     try:
118:         doc = json.loads(text, parse_float=parse_float, object_pairs_hook=pairs)
119:     except (ValueError, RecursionError) as e:
120:         return None, f"{what} unreadable: {e}"
121:     if not isinstance(doc, dict):
122:         return None, f"{what} is not an object"
123:     if inexact or _non_finite(doc):
124:         return None, f"{what} {NON_FINITE}"
125:     if repeated:
126:         return None, f"{what} repeats an object key, so it cannot be read one way"
127:     if _depth(doc) > MAX_DEPTH:
128:         return None, f"{what} nests deeper than {MAX_DEPTH} levels"
129:     return doc, None
130: 
131: 
132: def _norm(x):
133:     """Canonical form for field-for-field comparison: Godot writes 1 as 1.0, the service writes 1; bool stays distinct from int."""
134:     if isinstance(x, bool):
135:         return ("bool", x)
136:     if isinstance(x, float) and x.is_integer():
137:         return int(x)
138:     if isinstance(x, dict):
139:         return {k: _norm(v) for k, v in x.items()}
140:     if isinstance(x, list):
141:         return [_norm(v) for v in x]
142:     return x
143: 
144: 
145: def _eq(a, b):
146:     return _norm(a) == _norm(b)
147: 
148: # The only response fields the service's attempt log binds (status, code, reason, replayed). A recorded response with
149: # any other field, or an assertion that reads one, would rest on something the service never evidenced.
150: RESPONSE_FIELDS = ("status", "code", "reason", "replayed")
151: 
152: REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit",
153:             "results", "commands_sent", "responses", "states", "final_state"]
154: 
155: 
156: def _dig(state, path):
157:     cur = state
158:     for part in path.split("."):
159:         if not isinstance(cur, dict) or part not in cur:
160:             return None
161:         cur = cur[part]
162:     return cur
163: 
164: 
165: def _same(a, b):
166:     """Recursive and type-aware: a nested true is not 1, in any object or array. Python's own == would say it is."""
167:     return _eq(a, b)
168: 
169: 
170: def evaluate(assertion, states, responses, actions_run):
171:     """Recompute one assertion. Returns (actual, passed)."""
172:     after = int(assertion.get("after_action", actions_run))
173:     if "path" in assertion:
174:         if not 0 <= after < len(states):
175:             return None, False
176:         actual = _dig(states[after], str(assertion["path"]))
177:     elif "response" in assertion:
178:         if not 1 <= after <= len(responses) or str(assertion["response"]) not in RESPONSE_FIELDS:
179:             return None, False
180:         actual = responses[after - 1].get(str(assertion["response"]))
181:     else:
182:         return None, False
183:     return actual, _same(actual, assertion.get("equals"))
184: 
185: 
186: def bind_attempts(spec, rec, ev, attempts_before):
187:     """Bind the record to the service's own attempt log, field for field. Returns a list of problems.
188: 
189:     `attempts_before` is how many attempts the service had logged just before this run's client launched (the
190:     harness reads it from the evidence route). EVERY attempt after it belongs to this run and must be accounted
191:     for: the run file's setup control first, then exactly one command attempt per action, and nothing else."""
192:     problems = []
193:     attempts = ev.get("attempts")
194:     if not isinstance(attempts, list) or not all(isinstance(a, dict) for a in attempts):
195:         return ["service evidence has no attempt log"]
196:     if [a.get("seq") for a in attempts] != list(range(1, len(attempts) + 1)):
197:         return ["service attempt log is not a contiguous sequence from 1"]
198:     if not isinstance(attempts_before, int) or isinstance(attempts_before, bool) or not 0 <= attempts_before <= len(attempts):
199:         return [f"attempt baseline {attempts_before!r} is not a count between 0 and the {len(attempts)} attempts the service logged"]
200:     window = attempts[attempts_before:]
201:     if not window:
202:         return ["service attempt log has no setup control before the run"]
203:     setup = window[0]
204:     want_stage = spec.get("setup", {}).get("goto", "briefing")
205:     if not (setup.get("control") == "goto" and setup.get("input") == want_stage and setup.get("outcome") == "accepted"):
206:         problems.append(f"the first attempt after the client launched is not the run file's setup control (an accepted goto {want_stage!r}): "
207:                         f"{setup.get('kind')!r} {setup.get('control')!r} {setup.get('input')!r} {setup.get('outcome')!r}")
208:     for a in window[1:]:
209:         if a.get("kind") == "control":
210:             problems.append(f"the service logged a privileged control after setup, which the run file does not declare: "
211:                             f"seq {a.get('seq')} {a.get('control')!r} {a.get('outcome')!r}")
212:     if not _eq(rec["states"][0], setup.get("state")):
213:         problems.append("recorded initial state differs from the service state after setup")
214:     run_attempts = window[1:]
215:     actions = spec.get("actions", [])
216:     if len(run_attempts) != len(actions):
217:         problems.append(f"service logged {len(run_attempts)} command attempts after setup; the run file has {len(actions)} actions")
218:         return problems
219:     last_state = run_attempts[-1].get("state") if run_attempts else setup.get("state")
220:     if not _eq(ev.get("state"), last_state):
221:         problems.append("service state differs from the state after its last attempt")
222:     run_id = spec.get("run_id")
223:     for i, (action, att) in enumerate(zip(actions, run_attempts)):
224:         label = f"action {i + 1}"
225:         sent = rec["commands_sent"][i]
226:         prior = rec["states"][i]
227:         if not isinstance(rec["responses"][i], dict) or not isinstance(prior, dict):
228:             problems.append(f"{label}: recorded response or state is not an object")
229:             continue
230:         # What this action must have turned into, derived from the run file and the client's own prior state.
231:         if "raw" in action:
232:             expected = action["raw"]
233:         elif action.get("type") in TYPED:
234:             expected = {"id": f"{run_id}-{i + 1}", "expectedRevision": prior.get("revision"), "type": action["type"]}
235:             if action["type"] == "decide":
236:                 expected["choice"] = str(action.get("choice", ""))
237:         else:
238:             expected = action
239:         if not _eq(sent, expected):
240:             problems.append(f"{label}: the command the record says was sent is not what the run file's action requires")
241:         if not _eq(att.get("input"), sent):
242:             problems.append(f"{label}: the service received a different command than the record says was sent")
243:         who = action.get("actor")
244:         want_actor = DEFAULT_ACTOR if who is None else (None if who == "" else who)
245:         if att.get("actor") != want_actor:
246:             problems.append(f"{label}: the service saw actor {att.get('actor')!r}, the run file requires {want_actor!r}")
247:         resp = rec["responses"][i]
248:         seen = {"status": att.get("status"), "code": att.get("code") or "", "reason": att.get("reason") or "",
249:                 "replayed": att.get("outcome") == "replayed"}
250:         if not _eq({k: resp.get(k) for k in seen}, seen):
251:             problems.append(f"{label}: recorded response {json.dumps({k: resp.get(k) for k in seen})} != service {json.dumps(seen)}")
252:         if not _eq(rec["states"][i + 1], att.get("state")):
253:             problems.append(f"{label}: recorded state after the action differs from the service's state after that attempt")
254:     return problems
255: 
256: 
257: def check(*args, **kwargs):
258:     """_check, except that files whose shape the checker cannot evaluate (a checkpoints list that is a number, an action that
259:     is not an object) are refused with a reason instead of raising and aborting the whole harness run. Nothing is accepted."""
260:     try:
261:         return _check(*args, **kwargs)
262:     except (KeyError, IndexError, TypeError, AttributeError, ValueError, RecursionError, ArithmeticError) as e:
263:         return [f"checker could not evaluate the files ({type(e).__name__}: {e}), so nothing is accepted"]
264: 
265: 
266: def _check(run_path, record_path, evidence_path=None, client_exit=None, allow_no_evidence=False, attempts_before=None):
267:     problems = []
268:     with open(run_path, "rb") as f:
269:         raw = f.read()
270:     try:
271:         spec, bad = _read(raw.decode("utf-8"), "run file")
272:     except ValueError as e:  # bytes that are not UTF-8
273:         return [f"run file unreadable: {e}"]
274:     if bad:
275:         return [bad]
276:     try:
277:         with open(record_path, encoding="utf-8") as f:
278:             rec, bad = _read(f.read(), "record")
279:     except (OSError, ValueError) as e:
280:         return [f"record unreadable: {e}"]
281:     if bad:
282:         return [bad]
283:     if "error" in rec:
284:         problems.append(f"run reported error: {rec['error']}")
285:     for k in REQUIRED:
286:         if k not in rec:
287:             problems.append(f"missing field: {k}")
288:     if problems:
289:         return problems
290:     # Recorded, but reported together with every other problem so the reasons are complete.
291:     exit_problem = [f"client exited {client_exit}"] if client_exit is not None and client_exit != 0 else []
292: 
293:     actions = spec.get("actions", [])
294:     assertions = spec.get("assertions", [])
295:     n = len(actions)
296:     cps = spec.get("checkpoints", [])
297:     positions = [_position(c, n) for c in cps]
298:     if None in positions:
299:         problems.append("run file has a checkpoint whose after_action is not a whole number from 0 to the number of actions")
300:     # The client records hits by position (launch, then after each action), and in file order within one position.
301:     expected_cps = [cps[i]["name"] for i in sorted(range(len(cps)), key=lambda i: (n + 1 if positions[i] is None else positions[i], i))]
302: 
303:     if rec["run_id"] != spec.get("run_id"):
304:         problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
305:     if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
306:         problems.append("run_file_sha256 does not match the run file on disk")
307:     if rec["actions_run"] != n:
308:         problems.append(f"actions_run {rec['actions_run']} != {n} in run file")
309:     if len(rec["commands_sent"]) != n or len(rec["responses"]) != n or len(rec["states"]) != n + 1:
310:         problems.append("commands_sent/responses/states lengths do not match the run file's actions")
311:     if rec["assertions_run"] != len(assertions):
312:         problems.append(f"assertions_run {rec['assertions_run']} != {len(assertions)} in run file")
313:     if list(rec["checkpoints_hit"]) != expected_cps:
314:         problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
315:     results = rec["results"]
316:     if not isinstance(results, list) or not all(isinstance(r, dict) for r in results) \
317:             or not _eq([r.get("assertion") for r in results], assertions):
318:         problems.append("results do not list the run file's assertions, in order")
319:     if problems:
320:         return problems + exit_problem
321:     problems.extend(exit_problem)
322: 
323:     # Raw actions must have been sent exactly as written.
324:     for i, action in enumerate(actions):
325:         if "raw" in action and not _eq(rec["commands_sent"][i], action["raw"]):
326:             problems.append(f"action {i + 1}: raw command sent differs from the run file")
327: 
328:     # A recorded response carries exactly the fields the service evidences, nothing invented.
329:     for i, a in enumerate(assertions):
330:         if "response" in a and str(a["response"]) not in RESPONSE_FIELDS:
331:             problems.append(f"assertion {i + 1} reads response field {a['response']!r}, which the service evidence does not bind "
332:                             f"(allowed: {list(RESPONSE_FIELDS)})")
333:     bad_responses = [i + 1 for i, r in enumerate(rec["responses"]) if not isinstance(r, dict) or set(r) != set(RESPONSE_FIELDS)]
334:     if bad_responses:
335:         problems.append(f"actions {bad_responses}: recorded response is not exactly the fields the service evidence binds {list(RESPONSE_FIELDS)}")
336:         return problems
337: 
338:     # Recompute every assertion; never trust the record's own pass flags.
339:     recomputed_pass = 0
340:     for i, a in enumerate(assertions):
341:         actual, ok = evaluate(a, rec["states"], rec["responses"], n)
342:         if ok:
343:             recomputed_pass += 1
344:         else:
345:             problems.append(f"assertion {i + 1} fails on recomputation: {json.dumps(a)} actual={json.dumps(actual)}")
346:         if not _same(results[i].get("actual"), actual) and not (results[i].get("actual") is None and actual is None):
347:             problems.append(f"assertion {i + 1}: record's actual {json.dumps(results[i].get('actual'))} != recomputed {json.dumps(actual)}")
348:     if rec["assertions_passed"] != recomputed_pass:
349:         problems.append(f"assertions_passed {rec['assertions_passed']} != recomputed {recomputed_pass}")
350:     if not _eq(rec["states"][-1], rec["final_state"]):
351:         problems.append("final_state differs from the last recorded state")
352: 
353:     if not evidence_path and not allow_no_evidence:
354:         problems.append("no service evidence supplied: a record is only accepted against the service's own attempt log")
355:     if evidence_path:
356:         try:
357:             with open(evidence_path, encoding="utf-8") as f:
358:                 ev, bad = _read(f.read(), "service evidence")
359:         except (OSError, ValueError) as e:
360:             return problems + [f"service evidence unreadable: {e}"]
361:         if bad:
362:             return problems + [bad]
363:         if not _eq(ev.get("state"), rec["final_state"]):
364:             problems.append("service state differs from the record's final state")
365:         accepted = [c for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("status") == 200 and not r.get("replayed")]
366:         denied_ids = [c.get("id") if isinstance(c, dict) else None
367:                       for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("code") == "permission-denied"]
368:         events = ev.get("events", [])
369:         # Setup events are the leading ones (the goto control replays commands with goto- ids); the rest are this run's own.
370:         split = len(events) - len(accepted)
371:         setup = events[:split] if split >= 0 else []
372:         if split < 0 or not all(isinstance(e, dict) and str(e.get("id", "")).startswith("goto-") for e in setup) \
373:                 or not _eq(events[split:], accepted):
374:             problems.append("service accepted-command log differs from setup + commands the record says were accepted")
375:         # Each recorded state must carry exactly the history the service logged up to that point.
376:         count = len(setup)
377:         for i, state in enumerate(rec["states"]):
378:             if i > 0:
379:                 r = rec["responses"][i - 1]
380:                 if r.get("status") == 200 and not r.get("replayed"):
381:                     count += 1
382:             if not isinstance(state, dict) or not _eq(state.get("history"), events[:count]):
383:                 problems.append(f"recorded state {i} history does not match the service log at that point")
384:                 break
385:         # The audit log is append-only across runs, so this run's denials must be its most recent entries.
386:         audit_ids = [a.get("commandId") for a in ev.get("audit", [])]
387:         if len(denied_ids) > len(audit_ids):
388:             problems.append("record claims more permission denials than the service audited")
389:         elif denied_ids and audit_ids[-len(denied_ids):] != denied_ids:
390:             problems.append("service denial audit does not match the commands the record says were denied")
391:         if attempts_before is None:
392:             problems.append("no attempt baseline supplied: the checker cannot tell which service attempts belong to this run")
393:         else:
394:             problems.extend(bind_attempts(spec, rec, ev, attempts_before))
395:     return problems
396: 
397: 
398: def main(argv):
399:     flags = [a for a in argv[1:] if a.startswith("--")]
400:     args = [a for a in argv[1:] if not a.startswith("--")]
401:     client_exit = None
402:     attempts_before = None
403:     for a in flags:
404:         if a.startswith("--client-exit="):
405:             client_exit = int(a.split("=", 1)[1])
406:         if a.startswith("--attempts-before="):
407:             attempts_before = int(a.split("=", 1)[1])
408:     no_evidence = "--no-service-evidence" in flags
409:     if len(args) not in (2, 3) or (len(args) == 3 and no_evidence):
410:         print(__doc__)
411:         return 2
412:     problems = check(args[0], args[1], args[2] if len(args) == 3 else None, client_exit, allow_no_evidence=no_evidence,
413:                      attempts_before=attempts_before)
414:     if problems:
415:         print("REJECTED")
416:         for p in problems:
417:             print(" -", p)
418:         return 1
419:     print("ACCEPTED")
420:     return 0
421: 
422: 
423: if __name__ == "__main__":
424:     sys.exit(main(sys.argv))

 succeeded in 205ms:
85: 		var is_dict := typeof(body) == TYPE_DICTIONARY
86: 		commands_sent.append(command)
87: 		responses.append({
88: 			"status": response.status,
89: 			"code": String(body.get("code", "")) if is_dict else "",
90: 			"reason": String(body.get("reason", "")) if is_dict else "",
91: 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
92: 		})
93: 		await client.refresh()
94: 		states.append(client.state.duplicate(true))
95: 		actions_run += 1
96: 		await _checkpoint(checkpoints, actions_run, checkpoints_hit)
97: 
98: 	var assertions_run := 0
99: 	var assertions_passed := 0
100: 	var results: Array = []
101: 	for a in assertions:
102: 		assertions_run += 1
103: 		var after := int(a.get("after_action", actions_run))
104: 		var actual: Variant = null
105: 		if a.has("path"):
106: 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
107: 		elif a.has("response") and after >= 1 and after <= responses.size():
108: 			actual = responses[after - 1].get(String(a.response))
109: 		var passed := _same(actual, a.get("equals"))
110: 		if passed:
111: 			assertions_passed += 1
112: 		results.append({"assertion": a, "actual": actual, "passed": passed})
113: 
114: 	_record = {
115: 		"run_id": run_id,
116: 		"run_file_sha256": FileAccess.get_sha256(run_file),
117: 		"actions_run": actions_run,
118: 		"assertions_run": assertions_run,
119: 		"assertions_passed": assertions_passed,
120: 		"checkpoints_hit": checkpoints_hit,
121: 		"results": results,
122: 		"commands_sent": commands_sent,
123: 		"responses": responses,
124: 		"states": states,
125: 		"final_state": client.state,
126: 		"godot_version": Engine.get_version_info().string,
127: 		"debug_build": OS.is_debug_build(),
128: 	}
129: 	if not _display.is_empty():
130: 		_record["display"] = _display
131: 	_write(record_path)
132: 	return 0 if assertions_passed == assertions_run else 1
133: 
134: 
135: func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
136: 	for c in checkpoints:
137: 		if int(c.get("after_action", -1)) == after:
138: 			var name := String(c.get("name", ""))
139: 			hit.append(name)
140: 			if _checkpoint_dir != "":
141: 				await _capture(name, String(c.get("camera", "")))
142: 
143: 
144: ## Film evidence for one checkpoint: camera to the named view, display re-read from the service, frame saved.
145: func _capture(name: String, view: String) -> void:
146: 	var scene := get_tree().current_scene
147: 	if scene == null:
148: 		return
149: 	if view != "" and scene.has_method("show_view"):
150: 		await scene.show_view(view)
151: 	if scene.has_method("refresh"):
152: 		await scene.refresh()
153: 	if scene.has_method("displayed_state"):
154: 		_display[name] = scene.displayed_state()
155: 	if DisplayServer.get_name() == "headless":
156: 		return
157: 	await RenderingServer.frame_post_draw
158: 	var img := get_viewport().get_texture().get_image()
159: 	img.save_png(_checkpoint_dir.path_join(name + ".png"))
160: 
161: 
162: func _dig(state: Variant, path: String) -> Variant:
163: 	var cur: Variant = state
164: 	for part in path.split("."):
165: 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
166: 			return null
167: 		cur = cur[part]
168: 	return cur
169: 
170: 
171: func _same(a: Variant, b: Variant) -> bool:
172: 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
173: 		return float(a) == float(b)
174: 	return typeof(a) == typeof(b) and a == b
175: 
176: 
177: func _fail(record_path: String, reason: String) -> int:
178: 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
179: 	_write(record_path)
180: 	push_error(reason)
181: 	return 2
182: 
183: 
184: func _write(record_path: String) -> void:
185: 	if record_path == "":
186: 		print(JSON.stringify(_record))
187: 		return
188: 	var f := FileAccess.open(record_path, FileAccess.WRITE)
189: 	f.store_string(JSON.stringify(_record, "  "))
190: 	f.close()
{
  "run_id": "l1-home-base",
  "purpose": "L1 (UNI-2953): the owner creates a fictional business profile. The service owns the address rule (Australia or New Zealand only), the currency, the time zone, the four separate stats and the five home-base areas; the client displays them. Checks ACC-1a, ACC-1b, NEG-1 and RUL-1 of docs/checks/L1-exact-checks.md; ACC-1c and ACC-1d are read from the film and the display snapshots.",
  "setup": {"goto": "briefing"},
  "actions": [
    {"raw": {"id": "l1-create", "expectedRevision": 0, "type": "create-business", "name": "Fictional Restorers Pty Ltd",
             "address": {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"}}},
    {"raw": {"id": "l1-abroad", "expectedRevision": 1, "type": "create-business", "name": "Offshore Restorers",
             "address": {"line1": "1 Example Street", "suburb": "Springfield", "region": "OR", "postcode": "97477", "country": "US"}}},
    {"raw": {"id": "l1-missing", "expectedRevision": 1, "type": "create-business", "name": "Incomplete Restorers",
             "address": {"line1": "3 Fictional Lane", "suburb": "Newmarket", "region": "QLD", "country": "AU"}}},
    {"raw": {"id": "l1-second", "expectedRevision": 1, "type": "create-business", "name": "Second Restorers",
             "address": {"line1": "9 Fictional Street", "suburb": "Ponsonby", "region": "Auckland", "postcode": "1011", "country": "NZ"}}}
  ],
  "assertions": [
    {"after_action": 0, "path": "business", "equals": null},
    {"after_action": 0, "path": "homeBase", "equals": null},
    {"after_action": 1, "response": "status", "equals": 200},
    {"after_action": 1, "path": "business.name", "equals": "Fictional Restorers Pty Ltd"},
    {"after_action": 1, "path": "business.address.country", "equals": "AU"},
    {"after_action": 1, "path": "business.address.region", "equals": "QLD"},
    {"after_action": 1, "path": "business.address.postcode", "equals": "4006"},
    {"after_action": 1, "path": "business.currency", "equals": "AUD"},
    {"after_action": 1, "path": "business.timeZone", "equals": "Australia/Brisbane"},
    {"after_action": 1, "path": "business.stats.reputation", "equals": 0},
    {"after_action": 1, "path": "business.stats.businessCredits", "equals": 0},
    {"after_action": 1, "path": "business.stats.capability", "equals": 0},
    {"after_action": 1, "path": "business.stats.industryContribution", "equals": 0},
    {"after_action": 1, "path": "homeBase.areas", "equals": [
      {"id": "office", "label": "Office"}, {"id": "dispatch", "label": "Dispatch"}, {"id": "equipment-bay", "label": "Equipment bay"},
      {"id": "vehicle-area", "label": "Vehicle area"}, {"id": "drying-storage", "label": "Drying storage"}]},
    {"after_action": 1, "path": "revision", "equals": 1},
    {"after_action": 1, "path": "stage", "equals": "briefing"},
    {"after_action": 2, "response": "status", "equals": 400},
    {"after_action": 2, "response": "code", "equals": "invalid-address"},
    {"after_action": 2, "response": "reason", "equals": "country-outside-au-nz"},
    {"after_action": 2, "path": "revision", "equals": 1},
    {"after_action": 2, "path": "business.name", "equals": "Fictional Restorers Pty Ltd"},
    {"after_action": 3, "response": "status", "equals": 400},
    {"after_action": 3, "response": "code", "equals": "invalid-command"},
    {"after_action": 3, "path": "revision", "equals": 1},
    {"after_action": 4, "response": "status", "equals": 409},
    {"after_action": 4, "response": "code", "equals": "invalid-stage"},
    {"after_action": 4, "path": "revision", "equals": 1},
    {"after_action": 4, "path": "business.address.country", "equals": "AU"},
    {"after_action": 4, "path": "source", "equals": "simulation"},
    {"after_action": 4, "path": "professionalEvidence", "equals": "not-assessed"}
  ],
  "checkpoints": [
    {"name": "wide", "after_action": 1, "camera": "wide"},
    {"name": "office", "after_action": 3, "camera": "office"},
    {"name": "equipment-bay", "after_action": 4, "camera": "equipment-bay"}
  ]
}

 succeeded in 278ms:
# HANDOFF - Restoration World

## Session 5, part 2: L1 built (read this first)

Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).

L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
- Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit 1d982737, on top of 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 106 vitest tests (59 scenario, 9 schema, 38 service) and strict tsc pass, exit 0.
- Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 7 gdUnit tests pass (two new: create_business wire shape; HUD shows only service values).
- Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs nine controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (36,589,250 bytes, sha256 2f8ed024...a53d in level-run.json) stays on disk and is gitignored.
- Audits: client/harness/scene_audit.gd (new): every mesh from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 7 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
- Phase 4 gate on client (this commit) / service 1d982737: 14/14 PASS including 6 controls (receipts/phase4/).
- Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
- Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
- Cross-vendor review brief: docs/checks/L1-REVIEW-PROMPT.md; receipt receipts/L1/round1-codex.md (run_review.py, binds to the reviewed head; verdict recorded in the receipts commit).

Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.

Founder decisions open: sending commits to the remote (unchanged from Session 4; a review binds to the exact commit, and the service branch now carries 1d982737 unpushed). Next: L2 (technician claim) and L3 (workforce) both list L1 as their only prerequisite; write their exact checks and show them before building.

---

## Session 5 update

Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.

Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.

Done this session, commit 61562b5 (done-gate contract w_414f5155ae49 v3, 3 criteria, `donectl verify` PASS bound to 61562b5: C1 check_textures, C2 check_kit, C3 material_audit with control, all exit 0; v1/v2 were superseded only to fix the Godot executable path in the C3 recipe, since cmd.exe does not resolve the WinGet link; two local-only lines were added to .git/info/exclude for the settings backup and the Godot log folder a headless run creates under client/Godot/):
- Provenance: each texture's md5 equals the md5 Poly Haven publishes (api.polyhaven.com/files), licence CC0 1.0, 2,911,397 bytes total. Logged per file in client/assets/textures/textures-manifest.json and ASSET_LOG.md. Checker tools/check_textures.py re-fetches the publisher md5 live; a network failure is UNPROVEN (exit 2), never a pass. Control: a stray file in the folder makes it FAIL.
- Kit rebuilt with UVs in world metres (tools/build_room_kit.py `uv_metres`); tools/check_kit.py checks TEXCOORD_0, sha256 vs manifest, triangle budget. Control: the previous .glb files have no TEXCOORD_0.
- Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.

FullName                                                                                         Length  
--------                                                                                         ------  
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\checkpoints                                
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\l1-bench.json                      1124    
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\l1-home-base.record.json           20725   
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\l1-home-base.service-evidence.json 7679    
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\level-run.json                     1194    
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\round1-codex.md                    372     
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\run.avi                            36589250
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\checkpoints\equipment-bay.png      2197065 
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\checkpoints\office.png             1651529 
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\checkpoints\wide.png               895543  



codex
The three checkpoint frames show the required nav and stats; the wide frame shows all five labelled areas. The service review found an address-validation bug, and I’m checking whether the scene audit can also accept defects it claims to reject.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -Encoding UTF8 -LiteralPath 'receipts/L1/level-run.json','receipts/L1/l1-bench.json','receipts/phase4/phase4-check.txt'; "'$reviewLine=0; Get-Content -Encoding UTF8 -LiteralPath '"'tools/run_level.py' -TotalCount 89 | ForEach-Object { "'$reviewLine++; '"'{0}: {1}' -f "'$reviewLine,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewLine=0; Get-Content -Encoding UTF8 -LiteralPath '"'tools/phase4_check.py' | ForEach-Object { "'$reviewLine++; '"'{0}: {1}' -f "'$reviewLine,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B -c "import PIL; print(PIL.__version__)"; Get-Command ffmpeg, ffprobe -ErrorAction SilentlyContinue | Select-Object Name,Source' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 243ms:
{
  "client_commit": "98ad4dd20905a049f5c1fcaae3b839fcd0862858",
  "service_commit": "1d982737c588ca561573a736f0063a2cd6dacb3a",
  "run": "l1-home-base",
  "film": {
    "fps": 30,
    "resolution": "1920x1080",
    "note": "Movie Maker recording; record-keeping only, never a performance measure"
  },
  "client_exit": 0,
  "attempts_before": 0,
  "problems": [],
  "avi_frames": [
    281,
    281
  ],
  "avi_sha256": "2f8ed024ef3ffd0683d8e8835ffb950986b1fdcce483d4028f9c4d966847a53d",
  "avi_bytes": 36589250,
  "checkpoints": {
    "wide": "checkpoints\\wide.png",
    "office": "checkpoints\\office.png",
    "equipment-bay": "checkpoints\\equipment-bay.png"
  },
  "controls": {
    "display shows a business name the service never held": true,
    "display shows a stat value the service never held": true,
    "display shows a field the service does not hold": true,
    "checkpoint without a display snapshot": true,
    "missing checkpoint frame": true,
    "blank checkpoint frame": true,
    "checkpoint frame at the wrong resolution": true,
    "film truncated to its header": true,
    "film that is not an AVI": true
  },
  "verdict": "PASS"
}
{
  "avg_fps": 144.92754685972,
  "avg_frame_ms": 6.89999949400874,
  "duration_s": 300.0,
  "frames": 43479,
  "max_frame_ms": 17.637,
  "measured_s": 300.005078,
  "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
  "one_percent_low_fps": 141.502068857834,
  "p99_frame_ms": 6.999,
  "scene": "res://levels/l1_home_base/home_base.tscn",
  "scene_verified_running": true,
  "settings": {
    "adapter": "NVIDIA GeForce GTX 1050",
    "debug_build": false,
    "driver": "vulkan",
    "godot_version": "4.7.2-stable (official)",
    "renderer": "forward_plus",
    "resolution": "1920x1080",
    "vsync": "disabled"
  },
  "stall_threshold_ms": 100.0,
  "stalls": 0,
  "warmup_s": 60.0,
  "thresholds_stated_in_advance": {
    "avg_fps_min": 60,
    "one_percent_low_fps_min": 45,
    "stall_threshold_ms": 100,
    "allowed_stalls": null
  },
  "service": "live service on 8787 during the run",
  "evaluation": {
    "mode": "record-only (before L22)",
    "would_pass": {
      "avg_fps": true,
      "one_percent_low_fps": true
    }
  }
}
PASS service_tests_and_typecheck
s deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m9:57:32 pm[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m9:57:32 pm[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m

PASS generated_types_match_fresh_generation
TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte

PASS control_edited_types_rejected
STALE TYPES at line 12:
  have: const STAGE_CONSEQUENCE := "complete"
  want: const STAGE_CONSEQUENCE := "consequence"

PASS client_scripts_parse
ok   res://core/boot.gd
ok   res://core/http_json.gd
ok   res://core/rw_types.gd
ok   res://core/service_client.gd
ok   res://debug/debug_console.gd
ok   res://debug/run_executor.gd
ok   res://harness/benchmark.gd
ok   res://harness/bench_scene.gd
ok   res://harness/material_audit.gd
ok   res://harness/probe.gd
ok   res://harness/scene_audit.gd
ok   res://levels/l1_home_base/home_base.gd
ok   res://tests/test_rw_types.gd
ok   res://tests_control/test_must_fail.gd
ok   res://ui/hud.gd
PARSE CHECK: ALL OK

PASS control_broken_script_fails_parse
FAIL res://broken.gd

godot_console.exe : SCRIPT ERROR: Parse Error: Expected parameter name.
    + CategoryInfo          : NotSpecified: (SCRIPT ERROR: P...parameter name.:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError
ERROR: Failed to load script "res://broken.gd" with error "Parse error".



PARSE CHECK: 1 FAILED

PASS gdunit_client_tests_pass
39;34m PASSED[0m[38;2;100;149;237m 3ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_create_business_builds_exact_wire_shape[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_create_business_builds_exact_wire_shape[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 4ms[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 7 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 39ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 7 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (7/7)[0m
[38;2;233;150;122mTotal execution time: 39ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_43/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_43/index.html[0m
[38;2;233;150;122mExit code: 0[0m
Run dispose test resources

PASS control_gdunit_reports_failure
n hook 'GdUnitHtmlTestReporter' installed.[0m
[38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
[38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 3ms[0m
  [38;2;0;206;209m[1m[4mReport:[0m
  [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
 [38;2;30;144;255m3[0m
 but was
 [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 9ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (1/1)[0m
[38;2;233;150;122mTotal execution time: 9ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_44/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_44/index.html[0m
[38;2;178;34;34mExit code: 100[0m
Run dispose test resources

PASS completion_checker_unit_tests
....................................
----------------------------------------------------------------------
Ran 36 tests in 0.211s

OK

PASS export_scan_and_exported_smoke_test
PASS types_current_before_export
PASS player_scan_clean
PASS player_probe_ran
PASS player_probe_every_route_failed
PASS control_debug_scan_detects_console
PASS control_debug_probe_reaches_each_route
player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "run_executor_script_exists": false, "toggle_key_opened_console": false}
debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "run_executor_script_exists": true, "toggle_key_opened_console": true}
debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
EXPORT CHECK: PASS

PASS scripted_runs_accepted_and_live_control_refused
ACCEPTED p4-smoke 
ACCEPTED p4-negative 
PASS control: debug client refuses to run against a live service
RUN HARNESS: PASS

PASS control_forged_records_rejected_against_service_attempt_log
PASS original smoke record accepted
PASS original negative record accepted
PASS F8 declared action changed, record rebound to the new file: rejected
PASS F9 fabricated intermediate state: rejected
PASS F10 rejected attempt missing from service evidence: rejected
PASS F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected
PASS F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected
PASS F13 an attempt between the client launch and its setup: rejected
PASS F14 assertion on an invented response field, record and run file rebound: rejected
PASS F15 final_state differs from the service only by a nested true for 1: rejected
PASS F16 assertion expecting a nested true, record rebound to it: rejected
PASS F17 correct numeric expectation, recorded actual fabricated with a nested true: rejected
PASS F18 run file, record and service evidence all hold an overflowing number: rejected
PASS F19 run file, record and service evidence all hold an integer beyond 2^53: rejected
PASS F20 run file writes 100.000000000000001 where the client read and sent 100: rejected
PASS F21 a checkpoint at an action count the run can never reach: rejected
PASS F22 run file repeats an object key: rejected
FORGERY CONTROLS: PASS

PASS control_wrong_assertion_rejected
REJECTED control-wrong-assertion ['client exited 1', 'assertion 1 fails on recomputation: {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60} actual=20.0']
PASS control: debug client refuses to run against a live service
RUN HARNESS: FAIL

PASS benchmark_runs_and_records
frames=4350 avg_fps=145.0 1%low=139.0 p99=7.01ms max=13.81ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json

PASS control_missing_bench_scene_refused
BENCH FAILED TO RUN 4 {
  "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
  "scene": "res://harness/does_not_exist.tscn"
}

PHASE 4 CHECK: PASS
1: """Filmed level run (L1 onward): one scripted run against the ISOLATED TEST service, recorded with Godot's Movie Maker.
2: 
3: Unlike tools/run_harness.py (headless, Phase 4), the client runs in a window so the film and the checkpoint frames exist:
4:   <out>/run.avi                         Movie Maker recording of the whole run (record-keeping only; never a performance measure)
5:   <out>/checkpoints/<name>.png          the frame at each checkpoint, after the camera moved to the checkpoint's view
6:   <out>/<run>.record.json               the client's completion record (now with a "display" snapshot per checkpoint)
7:   <out>/<run>.service-evidence.json     the service's own attempt log, fetched by this tool
8:   <out>/level-run.json                  the verdict and every reason
9: 
10: ACCEPTED requires all of: check_completion accepts the record against the service attempt log (as in Phase 4); run.avi
11: exists and declares at least MIN_FRAMES frames; every checkpoint PNG exists at the run resolution and is not blank; and at
12: every checkpoint what the scene DISPLAYED equals what the SERVICE held (L1 RUL-1): the display snapshot is compared, field
13: for field, with the recorded state after that checkpoint's action, which check_completion has already bound to the
14: service's attempt log. Controls then prove each new check can fail: a display snapshot with a value the service never held,
15: a missing frame, a blank frame, a film with no frames. Each must be rejected for its own reason.
16: 
17: Usage: python tools/run_level.py client/harness/runs/l1-home-base.json [--service-dir D:\\ug-wt-rw-service] [--out receipts/L1]
18: exit 0 = ACCEPTED and every control behaved, 1 = otherwise
19: """
20: import argparse
21: import copy
22: import hashlib
23: import json
24: import os
25: import shutil
26: import struct
27: import subprocess
28: import sys
29: 
30: import zlib
31: 
32: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
33: sys.path.insert(0, os.path.join(ROOT, "tools"))
34: import check_completion  # noqa: E402
35: import run_harness as rh  # noqa: E402
36: 
37: WIDTH, HEIGHT, FPS = 1920, 1080, 30
38: MIN_FRAMES = 60           # two seconds of film at FPS
39: MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
40: NONE = "-"
41: NAV = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
42: STATS = {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
43: AREAS = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]
44: 
45: 
46: def run_client_filmed(run_file, record, service_url, out):
47:     cp_dir = os.path.join(out, "checkpoints")
48:     shutil.rmtree(cp_dir, ignore_errors=True)
49:     os.makedirs(cp_dir)
50:     avi = os.path.join(out, "run.avi")
51:     if os.path.exists(avi):
52:         os.remove(avi)
53:     args = [rh.GODOT, "--path", rh.CLIENT, "--write-movie", avi, "--fixed-fps", str(FPS), "--resolution", f"{WIDTH}x{HEIGHT}", "--",
54:             f"--rw-run={run_file}", f"--rw-record={record}", f"--rw-test-service={service_url}", f"--rw-service={service_url}",
55:             f"--rw-checkpoints={cp_dir}"]
56:     return subprocess.run(args, capture_output=True, text=True, timeout=600), avi, cp_dir
57: 
58: 
59: def avi_frames(path):
60:     """(declared, present): dwTotalFrames from the AVI main header, and the video frame chunks actually present in the
61:     movi list. None if the file is not an AVI with a main header. A header alone proves nothing: a film cut after its
62:     header still declares every frame, so the chunks are counted."""
63:     try:
64:         with open(path, "rb") as f:
65:             data = f.read()
66:     except OSError:
67:         return None
68:     if len(data) < 12 or data[:4] != b"RIFF" or data[8:12] != b"AVI ":
69:         return None
70:     declared, present, pos = None, 0, 12
71:     while pos + 8 <= len(data):
72:         tag, size = data[pos:pos + 4], struct.unpack("<I", data[pos + 4:pos + 8])[0]
73:         if tag == b"LIST":
74:             kind = data[pos + 8:pos + 12]
75:             if kind == b"hdrl" and data[pos + 12:pos + 16] == b"avih":
76:                 declared = struct.unpack("<I", data[pos + 36:pos + 40])[0]
77:             if kind == b"movi":
78:                 inner = pos + 12
79:                 end = min(pos + 8 + size, len(data))
80:                 while inner + 8 <= end:
81:                     sub, sub_size = data[inner:inner + 4], struct.unpack("<I", data[inner + 4:inner + 8])[0]
82:                     if sub[2:4] in (b"dc", b"db") and inner + 8 + sub_size <= len(data):
83:                         present += 1
84:                     inner += 8 + sub_size + (sub_size & 1)
85:         pos += 8 + size + (size & 1)
86:     return None if declared is None else (declared, present)
87: 
88: 
89: PNG_SIG = b"\x89PNG\r\n\x1a\n"

 succeeded in 230ms:
1: """Phase 4 harness gate: run every harness check AND its control, and write one receipt.
2: 
3: A control is a deliberately broken input that the check MUST reject. It proves the check can fail.
4: 
5:   1. Service: vitest (scenario + service incl. permissions + schema) and strict type check   [service worktree]
6:   2. Generated GDScript types match a fresh generation byte for byte;  control: a edited copy is rejected
7:   3. Every client script parses;  control: a throwaway project with a broken script fails
8:   4. gdUnit4 client tests pass;  control: a deliberately failing suite is reported as failing
9:   5. Completion-record checker unit tests (including inconsistent and incomplete records)
10:   6. Export check: player clean by scan + exported smoke probe; debug control reaches each listed route
11:   7. Scripted runs accepted against the service's own attempt log (every attempt, accepted or rejected, with
12:      its state: smoke + negative incl. permission denials); controls: live service refused; a run with a wrong
13:      assertion rejected; forged records (changed action, fabricated state, missing rejected attempt, hidden extra
14:      attempts or controls after the launch baseline) rejected
15:   8. Benchmark runs on the exported player build and records (record-only before L22);
16:      control: a missing benchmark scene is refused
17: 
18: Usage: python tools/phase4_check.py      -> receipts/phase4/phase4-check.json and .txt
19: """
20: import json
21: import os
22: import shutil
23: import subprocess
24: import sys
25: import tempfile
26: 
27: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
28: CLIENT = os.path.join(ROOT, "client")
29: SERVICE = r"D:\ug-wt-rw-service"
30: OUT = os.path.join(ROOT, "receipts", "phase4")
31: GODOT = shutil.which("godot_console") or "godot_console"
32: PY = sys.executable
33: 
34: 
35: def run(cmd, cwd=ROOT, timeout=900):
36:     r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout, encoding="utf-8", errors="replace")
37:     return r.returncode, (r.stdout or "") + (r.stderr or "")
38: 
39: 
40: def gdunit(path):
41:     return run([GODOT, "--headless", "--path", CLIENT, "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd",
42:                 "--ignoreHeadlessMode", "-a", path], timeout=300)
43: 
44: 
45: def main():
46:     if os.path.isdir(OUT):
47:         shutil.rmtree(OUT)
48:     os.makedirs(OUT)
49:     results = {}
50:     log = []
51: 
52:     def record(name, ok, detail):
53:         results[name] = ok
54:         log.append(f"{'PASS' if ok else 'FAIL'} {name}\n{detail.strip()[-1800:]}\n")
55:         print(("PASS " if ok else "FAIL ") + name, flush=True)
56: 
57:     code, out = run(["cmd", "/c", os.path.join(SERVICE, r"apps\web\src\lib\restoration-world\service\check.cmd")])
58:     record("service_tests_and_typecheck", code == 0 and "CHECKS PASSED" in out, out)
59: 
60:     code, out = run([PY, "tools/check_types.py"])
61:     record("generated_types_match_fresh_generation", code == 0, out)
62:     tmp = tempfile.mkdtemp(prefix="rw-ctl-")
63:     try:
64:         edited = os.path.join(tmp, "rw_types.gd")
65:         text = open(os.path.join(CLIENT, "core", "rw_types.gd"), encoding="utf-8").read()
66:         open(edited, "w", encoding="utf-8").write(text.replace('STAGE_CONSEQUENCE := "consequence"', 'STAGE_CONSEQUENCE := "complete"'))
67:         code, out = run([PY, "tools/check_types.py", "--types", edited])
68:         record("control_edited_types_rejected", code != 0 and "STALE TYPES" in out, out)
69: 
70:         run([GODOT, "--headless", "--path", CLIENT, "--import"], timeout=300)
71:         code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1"])
72:         record("client_scripts_parse", code == 0 and "ALL OK" in out, out)
73:         bad = os.path.join(tmp, "badproj")
74:         os.makedirs(bad)
75:         open(os.path.join(bad, "project.godot"), "w").write("config_version=5\n")
76:         open(os.path.join(bad, "broken.gd"), "w").write("extends Node\nfunc broken(:\n")
77:         code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1", "-Client", bad])
78:         record("control_broken_script_fails_parse", code != 0 and "FAIL res://broken.gd" in out, out)
79:     finally:
80:         shutil.rmtree(tmp, ignore_errors=True)
81: 
82:     code, out = gdunit("res://tests")
83:     record("gdunit_client_tests_pass", code == 0 and " 0 failures" in out and " 0 errors" in out, out)
84:     code, out = gdunit("res://tests_control")
85:     record("control_gdunit_reports_failure", code != 0 and "1 failures" in out, out)
86: 
87:     code, out = run([PY, "tools/test_check_completion.py"])
88:     record("completion_checker_unit_tests", code == 0, out)
89: 
90:     code, out = run([PY, "tools/export_check.py", "--out", OUT])
91:     record("export_scan_and_exported_smoke_test", code == 0 and "EXPORT CHECK: PASS" in out, out)
92: 
93:     code, out = run([PY, "tools/run_harness.py", "--out", OUT, "client/harness/runs/p4-smoke.json", "client/harness/runs/p4-negative.json"])
94:     record("scripted_runs_accepted_and_live_control_refused", code == 0 and "RUN HARNESS: PASS" in out, out)
95:     code, out = run([PY, "tools/forgery_controls.py", OUT])
96:     record("control_forged_records_rejected_against_service_attempt_log", code == 0 and "FORGERY CONTROLS: PASS" in out, out)
97:     code, out = run([PY, "tools/run_harness.py", "--out", os.path.join(OUT, "control"), "client/harness/runs/control-wrong-assertion.json"])
98:     record("control_wrong_assertion_rejected", "REJECTED control-wrong-assertion" in out and "fails on recomputation" in out, out)
99: 
100:     code, out = run([PY, "tools/bench.py", "--warmup", "10", "--duration", "30", "--label", "bench-selftest", "--out", OUT])
101:     record("benchmark_runs_and_records", code == 0 and "BENCH RECORDED" in out, out)
102:     code, out = run([PY, "tools/bench.py", "--warmup", "1", "--duration", "2", "--scene", "res://harness/does_not_exist.tscn",
103:                      "--label", "control-missing-scene", "--out", os.path.join(OUT, "control")])
104:     record("control_missing_bench_scene_refused", code != 0 and "not found" in out, out)
105: 
106:     _, client_head = run(["git", "rev-parse", "HEAD"])
107:     _, service_head = run(["git", "-C", SERVICE, "rev-parse", "HEAD"])
108:     summary = {"client_commit": client_head.strip(), "service_commit": service_head.strip(), "checks": results,
109:                "verdict": "PASS" if all(results.values()) else "FAIL",
110:                "note": "Benchmark numbers are record-only before L22 and vary with desktop load; level benchmarks need a quiet machine."}
111:     with open(os.path.join(OUT, "phase4-check.json"), "w", encoding="utf-8") as f:
112:         json.dump(summary, f, indent=2)
113:     with open(os.path.join(OUT, "phase4-check.txt"), "w", encoding="utf-8") as f:
114:         f.write("\n".join(log))
115:         f.write(f"\nPHASE 4 CHECK: {summary['verdict']}\n")
116:     print("PHASE 4 CHECK:", summary["verdict"])
117:     return 0 if summary["verdict"] == "PASS" else 1
118: 
119: 
120: if __name__ == "__main__":
121:     sys.exit(main())

 succeeded in 312ms:
10.4.0

Name        Source                                                                       
----        ------                                                                       
ffmpeg.exe  C:\Users\Disaster Recovery 4\AppData\Local\Microsoft\WinGet\Links\ffmpeg.exe 
ffprobe.exe C:\Users\Disaster Recovery 4\AppData\Local\Microsoft\WinGet\Links\ffprobe.exe



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewLine=0; Get-Content -Encoding UTF8 -LiteralPath '"'client/harness/scene_audit.gd' | ForEach-Object { "'$reviewLine++; '"'{0}: {1}' -f "'$reviewLine,$_ }; $reviewLine=0; Get-Content -Encoding UTF8 -LiteralPath '"'client/ui/hud.gd' | ForEach-Object { "'$reviewLine++; '"'{0}: {1}' -f "'$reviewLine,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 183ms:
1: extends SceneTree
2: ## Scene audit for the L1 home base (UNI-2953). Run:
3: ##   <godot console exe> --headless --path client --script res://harness/scene_audit.gd [-- --control]
4: ## Walks the geometry RWHomeBase.build_world() produces (no service, no scene tree needed) and checks every mesh:
5: ##   - it comes from an audited kit or equipment .glb (a primitive or any other mesh is a placeholder and fails, ACC-1b);
6: ##   - it has geometry (a .glb whose binary chunk was lost has none; review A2 note 4);
7: ##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else;
8: ##   - kit pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2 note 3);
9: ##   - the five area anchors and their labels exist;
10: ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
11: ##     Phase 5 inventory totals deferred to L1.
12: ## `--control` plants single defects and fails unless each raises its own named finding.
13: ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
14: 
15: const SCENE := "res://levels/l1_home_base/home_base.tscn"
16: const BUDGET := 150000
17: const UV_TOL := 0.002
18: 
19: var fails: Array[String] = []
20: 
21: 
22: func _fail(msg: String) -> void:
23: 	fails.append(msg)
24: 	printerr("FAIL: ", msg)
25: 
26: 
27: func _init() -> void:
28: 	if not ResourceLoader.exists(SCENE):
29: 		printerr("scene missing: ", SCENE)
30: 		quit(2)
31: 		return
32: 	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
33: 	var world := scene.build_world()
34: 	var triangles := audit(world, "home base")
35: 	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
36: 	world.free()
37: 	if "--control" in OS.get_cmdline_user_args():
38: 		_controls(scene)
39: 	scene.free()
40: 	if fails.is_empty():
41: 		print("SCENE AUDIT: PASS")
42: 		quit(0)
43: 	else:
44: 		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
45: 		quit(1)
46: 
47: 
48: ## Audits one built world. Returns the on-screen triangle total.
49: func audit(world: Node, label: String) -> int:
50: 	var total := 0
51: 	var meshes: Array = RWHomeBase._meshes(world, [])
52: 	if meshes.is_empty():
53: 		_fail("%s: no meshes" % label)
54: 	for mi: MeshInstance3D in meshes:
55: 		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
56: 		if mi.mesh == null:
57: 			_fail("%s: no mesh" % where)
58: 			continue
59: 		var src := String(mi.mesh.resource_path).get_slice("::", 0)
60: 		var file := src.get_file()
61: 		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
62: 			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
63: 			continue
64: 		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
65: 		if mi.mesh.get_surface_count() == 0:
66: 			_fail("%s: %s has no geometry" % [where, file])
67: 			continue
68: 		for s in mi.mesh.get_surface_count():
69: 			var mat := mi.get_surface_override_material(s)
70: 			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
71: 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
72: 			elif mat.resource_path != want:
73: 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
74: 			var arrays := mi.mesh.surface_get_arrays(s)
75: 			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
76: 			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
77: 			if verts.is_empty():
78: 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
79: 				continue
80: 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
81: 			if src.begins_with(RWHomeBase.KIT):
82: 				_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
83: 	for id in RWTypes.AREAID_ALL:
84: 		if world.find_child("area_" + id, true, false) == null:
85: 			_fail("%s: area %s missing" % [label, id])
86: 		if world.find_child("label_" + id, true, false) == null:
87: 			_fail("%s: label for area %s missing" % [label, id])
88: 	if total >= BUDGET:
89: 		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
90: 	return total
91: 
92: 
93: ## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
94: func _check_uv(arrays: Array, where: String) -> void:
95: 	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
96: 	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
97: 	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
98: 	if uvs.size() != verts.size():
99: 		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
100: 		return
101: 	var n := idx.size() if not idx.is_empty() else verts.size()
102: 	for t in range(0, n - 2, 3):
103: 		for e in 3:
104: 			var a := idx[t + e] if not idx.is_empty() else t + e
105: 			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
106: 			var metres := verts[a].distance_to(verts[b])
107: 			var uv := uvs[a].distance_to(uvs[b])
108: 			if absf(metres - uv) > UV_TOL:
109: 				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
110: 				return
111: 
112: 
113: func _control(label: String, world: Node, needle: String) -> void:
114: 	var before := fails.size()
115: 	audit(world, "<control: %s>" % label)
116: 	var found := false
117: 	for i in range(before, fails.size()):
118: 		if fails[i].contains(needle):
119: 			found = true
120: 	fails.resize(before)
121: 	world.free()
122: 	if found:
123: 		print("control %s: caught" % label)
124: 	else:
125: 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
126: 
127: 
128: func _first(world: Node, file: String) -> MeshInstance3D:
129: 	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
130: 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
131: 			return mi
132: 	return null
133: 
134: 
135: func _controls(scene: RWHomeBase) -> void:
136: 	var w := scene.build_world()
137: 	var before := fails.size()
138: 	audit(w, "<control: untouched world>")
139: 	if fails.size() != before:
140: 		_fail("control baseline: the untouched world produced findings")
141: 	w.free()
142: 
143: 	w = scene.build_world()
144: 	var cube := MeshInstance3D.new()
145: 	cube.mesh = BoxMesh.new()
146: 	w.add_child(cube)
147: 	_control("placeholder cube", w, "not from the audited kit")
148: 
149: 	w = scene.build_world()
150: 	var floor := _first(w, "floor_2x2.glb")
151: 	floor.set_surface_override_material(0, load(RWHomeBase.MATERIALS["wall"]))
152: 	_control("floor with the wall material", w, "wrong material")
153: 
154: 	w = scene.build_world()
155: 	_first(w, "wall_2.glb").set_surface_override_material(0, StandardMaterial3D.new())
156: 	_control("unaudited material on a wall", w, "not an audited material")
157: 
158: 	w = scene.build_world()
159: 	_first(w, "corner_post.glb").set_surface_override_material(0, null)
160: 	_control("no material on a post", w, "not an audited material")
161: 
162: 	w = scene.build_world()
163: 	w.find_child("area_office", true, false).free()
164: 	_control("office anchor removed", w, "area office missing")
165: 
166: 	w = scene.build_world()
167: 	var post := _first(w, "corner_post.glb")
168: 	var empty := ArrayMesh.new()
169: 	empty.take_over_path(post.mesh.resource_path)
170: 	post.mesh = empty
171: 	_control("kit mesh with no geometry", w, "has no geometry")
172: 
173: 	# UV scale regression inside a kit mesh (review A2 note 3): the same arrays with UVs at half scale.
174: 	w = scene.build_world()
175: 	var arrays := _first(w, "wall_2.glb").mesh.surface_get_arrays(0)
176: 	var scaled := PackedVector2Array()
177: 	for uv in arrays[Mesh.ARRAY_TEX_UV]:
178: 		scaled.append(uv * 0.5)
179: 	arrays[Mesh.ARRAY_TEX_UV] = scaled
180: 	var before2 := fails.size()
181: 	_check_uv(arrays, "<control: UVs at half scale>")
182: 	var hit := false
183: 	for i in range(before2, fails.size()):
184: 		if fails[i].contains("not in metres"):
185: 			hit = true
186: 	fails.resize(before2)
187: 	w.free()
188: 	if hit:
189: 		print("control UVs at half scale: caught")
190: 	else:
191: 		_fail("control not caught: UVs at half scale")
1: class_name RWHud
2: extends CanvasLayer
3: ## L1 HUD (UNI-2953): six-item top nav and four-stat header. BRIEF: Reputation, Business Credits, Capability and
4: ## Industry Contribution are four separate simulation values, never combined. The HUD shows only values the service
5: ## holds; anything the service has not provided is shown as NONE. displayed() returns exactly what is on screen so a
6: ## checker can compare it with the service state (L1 RUL-1).
7: 
8: const NAV: Array[String] = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
9: const STATS := {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
10: const NONE := "-"
11: const THEME := preload("res://assets/theme/hud_theme.tres")
12: 
13: var _stat_labels := {}
14: var _info: Label
15: var _shown := {}
16: 
17: 
18: func _init() -> void:
19: 	layer = 10
20: 	var top := PanelContainer.new()
21: 	top.theme = THEME
22: 	top.set_anchors_preset(Control.PRESET_TOP_WIDE)
23: 	top.offset_bottom = 96
24: 	add_child(top)
25: 	var column := VBoxContainer.new()
26: 	top.add_child(column)
27: 	var nav := HBoxContainer.new()
28: 	nav.add_theme_constant_override("separation", 8)
29: 	column.add_child(nav)
30: 	for item in NAV:
31: 		var b := Button.new()
32: 		b.text = item
33: 		b.focus_mode = Control.FOCUS_NONE
34: 		nav.add_child(b)
35: 	var stats := HBoxContainer.new()
36: 	stats.add_theme_constant_override("separation", 24)
37: 	column.add_child(stats)
38: 	for key in STATS:
39: 		var l := Label.new()
40: 		stats.add_child(l)
41: 		_stat_labels[key] = l
42: 	var tag := Label.new()
43: 	tag.text = "(simulation)"
44: 	stats.add_child(tag)
45: 	var bottom := PanelContainer.new()
46: 	bottom.theme = THEME
47: 	bottom.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
48: 	bottom.offset_left = 16
49: 	bottom.offset_top = -170
50: 	bottom.offset_bottom = -16
51: 	bottom.offset_right = 620
52: 	add_child(bottom)
53: 	_info = Label.new()
54: 	bottom.add_child(_info)
55: 	show_state({})
56: 
57: 
58: ## Renders the state the service returned. Nothing here is computed; missing values are shown as NONE.
59: func show_state(state: Dictionary) -> void:
60: 	var business: Variant = state.get("business")
61: 	var has := typeof(business) == TYPE_DICTIONARY
62: 	var stats := {}
63: 	for key in STATS:
64: 		var text: String = NONE
65: 		if has and typeof(business.get("stats")) == TYPE_DICTIONARY and business.stats.has(key):
66: 			text = str(int(business.stats[key]))
67: 		stats[STATS[key]] = text
68: 		_stat_labels[key].text = "%s: %s" % [STATS[key], text]
69: 	var address := NONE
70: 	if has and typeof(business.get("address")) == TYPE_DICTIONARY:
71: 		var a: Dictionary = business.address
72: 		address = "%s, %s %s %s, %s" % [a.get("line1", ""), a.get("suburb", ""), a.get("region", ""), a.get("postcode", ""), a.get("country", "")]
73: 	_shown = {
74: 		"nav": NAV.duplicate(),
75: 		"stats": stats,
76: 		"business_name": String(business.get("name", NONE)) if has else NONE,
77: 		"address": address,
78: 		"currency": String(business.get("currency", NONE)) if has else NONE,
79: 		"time_zone": String(business.get("timeZone", NONE)) if has else NONE,
80: 		"stage": String(state.get("stage", NONE)),
81: 		"revision": str(int(state.get("revision", 0))) if state.has("revision") else NONE,
82: 	}
83: 	_info.text = "Business: %s\nAddress: %s\nCurrency: %s   Time zone: %s\nService: stage %s, revision %s   (simulation; source: service)" % [
84: 		_shown.business_name, _shown.address, _shown.currency, _shown.time_zone, _shown.stage, _shown.revision]
85: 
86: 
87: ## Exactly what the HUD shows right now.
88: func displayed() -> Dictionary:
89: 	return _shown.duplicate(true)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file NUL --script res://harness/scene_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file NUL --script res://harness/material_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_completion.py client/harness/runs/l1-home-base.json receipts/L1/l1-home-base.record.json receipts/L1/l1-home-base.service-evidence.json --attempts-before=0 --client-exit=0' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 225ms:
ACCEPTED

 succeeded in 561ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

checked res://assets/materials/concrete_floor.tres
checked res://assets/materials/beige_wall.tres
checked res://assets/materials/equipment_paint.tres (untextured)
checked <control: good in-memory material>
FAIL: <control: ARM map in the albedo slot>: albedo slot holds res://assets/textures/beige_wall_001_arm_1k.jpg, expected res://assets/textures/beige_wall_001_diff_1k.jpg
checked <control: ARM map in the albedo slot>
control ARM map in the albedo slot: caught
FAIL: <control: normal mapping off>: normal mapping disabled
checked <control: normal mapping off>
control normal mapping off: caught
FAIL: <control: normal map from another asset>: normal slot holds res://assets/textures/anti_slip_concrete_nor_gl_1k.jpg, expected res://assets/textures/beige_wall_001_nor_gl_1k.jpg
checked <control: normal map from another asset>
control normal map from another asset: caught
FAIL: <control: wrong UV scale>: uv1_scale[0]=1.000000, expected 1/3.00 m = 0.333333
FAIL: <control: wrong UV scale>: uv1_scale[1]=1.000000, expected 1/3.00 m = 0.333333
FAIL: <control: wrong UV scale>: uv1_scale[2]=1.000000, expected 1/3.00 m = 0.333333
checked <control: wrong UV scale>
control wrong UV scale: caught
FAIL: <control: triplanar on>: triplanar on; kit UVs are authored in metres
checked <control: triplanar on>
control triplanar on: caught
FAIL: <control: tiling off>: texture_repeat off; tiling disabled
checked <control: tiling off>
control tiling off: caught
FAIL: <control: empty ORM slot>: orm slot is empty
checked <control: empty ORM slot>
control empty ORM slot: caught
FAIL: <control: normal_scale 0>: normal_scale 0.000000, expected 1 (the publisher's normal map as shipped)
checked <control: normal_scale 0>
control normal_scale 0: caught
FAIL: <control: untextured material with a texture>: untextured material has a texture in its albedo_texture slot
checked <control: untextured material with a texture> (untextured)
control untextured material with a texture: caught
FAIL: <control: normal map Y inverted on import>: normal import process/normal_map_invert_y is true, expected false
control normal map Y inverted on import: caught
FAIL: <control: roughness channel remapped on import>: normal import process/channel_remap/green is 2, expected 1
control roughness channel remapped on import: caught
FAIL: <control: mipmaps off on import>: normal import mipmaps/generate is false, expected true
control mipmaps off on import: caught
MATERIAL AUDIT: PASS (3 materials)
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

 succeeded in 942ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

SCENE AUDIT: 55 meshes, 1032 triangles on screen (budget 150000)
FAIL: <control: placeholder cube>: @MeshInstance3D@146: mesh  is not from the audited kit or equipment files (placeholder?)
control placeholder cube: caught
FAIL: <control: floor with the wall material>: floor_2x2: floor_2x2.glb surface 0 has the wrong material res://assets/materials/beige_wall.tres, expected res://assets/materials/concrete_floor.tres
control floor with the wall material: caught
FAIL: <control: unaudited material on a wall>: wall_2: wall_2.glb surface 0 material  is not an audited material
control unaudited material on a wall: caught
FAIL: <control: no material on a post>: corner_post: corner_post.glb surface 0 material <none> is not an audited material
control no material on a post: caught
FAIL: <control: office anchor removed>: area office missing
control office anchor removed: caught
FAIL: <control: kit mesh with no geometry>: corner_post: corner_post.glb has no geometry
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
control kit mesh with no geometry: caught
FAIL: <control: UVs at half scale>: UV edge 1.5000 != 3.0000 m (UVs not in metres)
control UVs at half scale: caught
SCENE AUDIT: PASS
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import io,base64,struct
from PIL import Image,ImageDraw
p='receipts/L1/run.avi'
data=open(p,'rb').read(); frames=[]; pos=12
while pos+8<=len(data):
 tag=data[pos:pos+4]; size=struct.unpack_from('<I',data,pos+4)[0]
 if tag==b'LIST' and data[pos+8:pos+12]==b'movi':
  inner=pos+12; end=min(pos+8+size,len(data))
  while inner+8<=end:
   sub=data[inner:inner+4]; n=struct.unpack_from('<I',data,inner+4)[0]
   if sub[2:4] in (b'dc',b'db'): frames.append(data[inner+8:inner+8+n])
   inner+=8+n+(n&1)
 pos+=8+size+(size&1)
indices=[0,15,30,45,60,75,90,105,120,160,220,280]
canvas=Image.new('RGB',(1440,1160),'white'); draw=ImageDraw.Draw(canvas)
for j,n in enumerate(indices):
 im=Image.open(io.BytesIO(frames[n])).convert('RGB'); im.thumbnail((480,270))
 x=(j%3)*480; y=(j//3)*290; canvas.paste(im,(x,y)); draw.text((x+5,y+271),str(n)+' / '+str(round(n/30,2))+' s',fill='black')
b=io.BytesIO(); canvas.save(b,format='JPEG',quality=55); print(base64.b64encode(b.getvalue()).decode())
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 574ms:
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UoosF2eV+VJ/zzf/AL5NPiik81P3b/eH8J9a9Rop2FdiUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUvbNJkUnJLcai2FFGRRkc80uePcOV9gooyKMijnj3DlfYKKAQTjPNFNNPYTTW4UUUUwCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooOAOaNw96lziilFsKKNw96MjnnpRzx7hySCijcPejcPejnj3DkkFFG5cgZ5PSimpJ7Caa3CiiimIKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKGO0D1NKUuVXHFXdgopu4+tG4+tZ+1XYv2bHUU0uQMk0u4kKfYUe1XYPZsWim7j60bj60e1XYPZsdRUbTFHjXqWYCpauM+YmUeUSiiiqJCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiilHXnpQ9AGueQKbSlgTkgUZHoK427u51JWVhKYjbnk9FwtSZ9hTUCqh2qBljn3oAWilyPQUFgOoAoArLJvvlUdFBH6VbqvGYEkTYFJLHoc0v2pf7rVrTkluZTTexPRUH2pf7rUfal/umteePcjlZPRUH2pf7rVMpDKCOhpqSewmmtxaKKKYgooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKWkpc4BPpSbsrgld2GMcvj04pKXI9BRu9hXI9TqEpkbb/MPbdtH4f8A66kz7CkTaIxsUAHJoAKKXPsKCwHUAUAVlkL3ygfdXI/SrdV0eFZE2BCS38Jzg0v2pf7rVrTkluZzTexPRUH2pP7rUfal/utWvPHuZ8rJ6Kg+1L/dapkcOgYd6aknsJprcWiiimIKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKAFHJqNzl/YcCnk7VJ79BTN3vWFV62Nqa0uFFAcN0bP0NLk+prI0Ibg/IEHVztFTN94+lIGIkQZ5zS5PrQAlFLk+ppryBBl3Cj1JxQBTLGS5D/AMKsAK0T1NUvt0LKTBNHIQwB2sDj61JLcssrLtBwfWtKclHcznG+xYoqr9rb+6Pzo+1t/cH51r7SJnyMtUVV+1t/dH50fa2/uD86PaRDkZaooByAR0NFWSFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABQTgfWihulTNXiyo7jDgjBAxSKFUfKABVHULmaBtqw74yuSfSrFnL51pHJjGR0rlOgsZ9hSDAAAAAFFR3DtHBI6jLKpIFAEufYUyRElQq6hlPasez1eeXVYrOaKICRWbcpPYA/wBa2qSd1dD8iGC0t7c/uYUTnPHrVY9TV+oTaD/nofyq4xctiG0tyrRVr7IP+eh/Kj7IP+eh/Kn7ORPOirV21bMeP7ppn2Qf89D+VSQweUxO4nI6Yq4QkncUpJolooorYyCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigApGPGMDFLSNUVPhKh8QxgpGGAxSqAowAAKzL68lhkdDAWRSCGzWhE/mRI4/iUGuY6CTPsKQYAAAAAGBRUV1K0Ns8iruZRkCkBNn2FMkjSVCrqCp7Vk2Wryz6olnLCikxs+5WPbHH61sUJ3V0BDBaW9scwwonOePWqzfeP1q/UJtMnPmfpVKLlsJtLcq0Va+yf9NP0pPsn/TT9Kr2ciedFarVm3DL+NH2T/pp+lOitzG4bfn2xVRhJO5MpJonooorcyCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigBGY9MDA9qQnIwQPypWrNu9QjgkeFw271Fcs17zOiL0NBQF+6qj8KXcfb8qgtJVntkkXODxzU1SULnnOBnpnFG4+35UlUr3UFs3CmKSUkZwmP60m7bjL276flTZFWRdrorD0IqlpupxaiZxErr5LBG3dzjPFXqYiNLeGPOyGNc+iioLg5nY8VbqvJbyO5ZduD6mmk3sJtIr0VN9ll/2Pzo+yy/7H50+SXYnmRDRU32WX/Y/P/61H2WX/Y/P/wCtRyS7BzIntW3RY7rU1V7eKSNyW24I7GrFdEL21MZWvoFFFFUIKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKAIZYDIRlgMe1JBb+RHsRhtyT0qeip5Ilc7GbG/vD8qGRipG4c+1Popezj2DnkVFsVWdJsjegIB2+tWNjf3h+VPoo9nHsHPIaFbPJH5U6iiqUUthNt7hRRRTEFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFBGRRRQ1cNivLbGUnLDBGMYp0UJiiWNWBCjAyKmoqPZxK55DNreq/lSPGWQruHPXipKKPZxDnkU009UuVnBXeoK529jVna3qv5U+ij2cQ55DQrZ5I/KnUUVSilsJyb3CiiimIKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooARulUrmISN/qywIwflq9RUSpqTuWptKxRsImt4WjYNgMSuR2q1u9m/I1JRU+yQ/aMjz7H8qq3kAnZTsYkDGQKvUUnRTVmP2rRk6RYfYHucK+JWDcj0GK0t3s35GpKKfskL2jI8+x/I1IOlFFVGCiTKfMFFFFWSFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUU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ooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigDmvGW0JYlwSm9twHXHFYX2rTcMfsjgsScZyAfTr0rd8YsEWxYqGCyElT0PTiud+2W4OWtA755ZyOec9MenFJjiOE2m8ZtpB64b3+vpVGQoSdgI57+lXPtlsAAbGMHaATnnPrUFzLDI/7mEIuMenPGT+eakogoq3b3ixwrHJAswXJGffH8sH86ebu3Z4iLFFwSSAfv8cDp60AUaK0PttqG50+PA7E96ouysflULzQA2ijGKKACiijr0oAKKKKACiiigAoo69KKACu48If8gY/9dW/pXD13HhD/AJAx/wCurf0qkTI3aKKKYgooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooA5rxltCWJcEpvbcB1xxWF9q03DH7I4LEnGcgH069K3fGLBFsWKhgshJU9D04rnftluDlrQO+eWcjnnPTHpxSY4jhNpvGbaQeuG9/r6VRkKEnYCOe/pVz7ZbAAGxjB2gE55z61BcywyP+5hCLjHpzxk/nmpKIKKt294scKxyQLMFyRn3x/LB/Onm7t2eIixRcEkgH7/ABwOnrQBRorQ+22obnT48DsT3qi7Kx+VQvNADaKMYooAKKKOvSgAooooAKKKKACijr0ooAK7jwh/yBj/ANdW/pXD13HhD/kDH/rq39KpEyN2iiimIKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKAOa8YuY1sXHVXJH6VzzaozEH7NB1yRtzu69fz/SvR7zQvtyqt1arKEOVyw4/Wqv/CI2n/QPT/vv/wCvSdn1Gro4F9RLoym3hBYAEgc9e1EepbERGtomVRjkdeMZ+td9/wAIjaf9A9P++/8A69H/AAiNp/0D0/77/wDr0tO47vscBeXyXLrtt0SNSTjAyc+9JDfmKIR+RC6jH3lyTyf8a9A/4RG0/wCgen/ff/16P+ERtP8AoHp/33/9ejTuF32OC/tQ97aAnuSvWq1xcG4csY0QkY+UY9f8f0r0b/hEbT/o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ZWZ9Qt4lYhUVpXwev8IB9jkn/gNZOiTStNYs88kjXdm086u5YJIGToD937zjA/u+1bwRRI0gUb2AUn1Azj+Z/Ooks7VGdktoVaRg7kIAWYHIJ9SDzQBk6JK6zolwHMs8TTLJ9qaVSAwzweF+8MYzxmrGi39xeiRbryllVUfbGCMBs45yQw4OGB554FX4bW3geR4YIonkOXZEALH3x1ogtbe23/Z4Iod5y3loF3H1OKAJqKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAqagFeFImleNpH2oFcpvbBIXcOQDjqK5pLq5awunkuZhNZ2zSQhZWw0glkG0n+MDYi5PUHPeusmgiuIjFPEksZ6q6hgfwNRtZWreTutoT5H+qzGP3f+76dO1ADZWZ9Qt4lYhUVpXwev8ACAfY5J/4DVWzEkev6hG1xLKhghkCu3CEtKMKOg4UD8Oa0giiRpAo3sApPqBnH8z+dNaCJnLtEhY7csVGTtOV/IkkehoAw9EnlaaxZ55JDdWbTzq7lgkgZOgP3fvOMD+77Vb0W/uL0SLdeUsqqj7YwRgNnHOSGHBwwPPPAq/FbQQPI8MEUbyHLsiAFj6n1ogtbe23/Z4Iod5y3loF3H1OKAJqKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooA8wi8Va7Mz7bxRhioAhU/0p58Sa+Dg3y/9+F/wrAtbtbWVmyQ6yFgcZq7/AG++MeZzjGdvNdKULHM3O5pr4j8QPnbehsDJxbrwPypv/CS69/z/AC/9+F/wrO/t5jIX3DJTYfk4xmh9eZ1ZSRhgVOE7cf4U7QFeZeHirXfOMf25OFznyU/wqU+IvEKjLXmB05t1/wAK5wXMf2hn52lcdK0f7fcgAsCAMfc/ClaA25mj/wAJLr3H+nLz/wBMF/wpknijXkjZvtynAzjyE/wqidfc5+YDPcJVS91JbpWLH5tu0YXFO0BXmbkfiTxBJHvW8BAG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AooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAoopaAFVS3SjHuPzpsrbRsHU9TUY6Vg6rvobKmrakuPcfnRj3H51HRS9qw9miTHuPzox7j86joo9qw9miTHuPzox7j86joo9qw9miTHuPzpdhxnIx9aip8nyhV9OTR7WQ/ZoXHuPzox7j86joo9qxezRJj3H50Y9x+dR0Ue1YezRJj3H50Y9x+dR0Ue1YezRJj3H50uPcfnUVQXUnlxcfebgUe1kHs0XGUr1ptLnKo3qopK2i7q7MpKzsFFFFUIKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAUDJ4o2n0oY7Ez3PSoweKylUs7I0jC6uyTafSjafSo6Kn2rK9miTafSjafSo6KPasPZok2n0pdp9KhJwKfIfnI9OKPasPZodtPpRtPpUdFHtWHs0SbT6UbT6VHRR7Vh7NEm0+lG04zio6ZazGVph/CMYpqq2xOmkiaiiitjIKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKAClLeWuf4j0pRgAs3QVA7F2JNY1J9Eawj1Y0nJpy9KbSr1rE1H0UUUAFFFFABRRRQA6MbnFI7bnJp6fLGzfgKioAWiiigAooooAKKKKACs65k8yU46DgVcuZPLiJHU8Cs0DJA9aANmE7rWE/7OKWmWnNkg7qSP1p9dNP4TCe4UUUVZAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFKMck9BSUkhwAv4monKyKgrsNw9D+dLuHofzpg6UVhzy7m3JHsP3D0P50bh6H86ZQTgZNHPLuHJHsP3Ltzg9cdaNw9D+dRpnykJ6n5vzpaOeXcOSPYfuHofzo3D0P50yijnl3Dkj2HF1VSSOB707IIBHQjNUr2TEYQdW/lVqLmGP8A3BWlOTb1InFJaDqKKK2MgooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigApQMn270lJK21do6nrUzlyoqMbsY7b2z27UL0ptKtcp0DqKKKACiiigAXmVR6fMfwo6nNNi5Mr/RB/WnCgAooooAKKKKAIbmTy4jj7x4FR6af3kg9VqK4bzZwq9uBU2njbOR6hh/KmhMuUUUV1nMFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFKoyaByaV5AnygAnHNROfKXCNyKV9xwPujpUdTZX+4tGV/uLXMbkNKOtS5X+4tGV/uLQA2inbh/cWl3j+4tADKKdvH9xaN4/uLQA2inbx/cWnxkFwNgoAbL8qKv41D/y0HuDU7uCfug49abuXOdi5FADaKdvH9xaN4/uLQA2inbx/cWl3j+4tADKKfvH9xaTeP7i0AZt3JvlwOi8VGqkSJnvg1peVD/zxSnFYywYxISKAG2RzbyD0c1LSwPHh1RQNvJAorek9LGNRdRKKKK1MwooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAcoyfYVEQzMSR1p0h2gL3PJptc1SV2bwVkKFOOlG0+lNyM4yKWoLF2n0qOdHaIqikluOKfQp/eIPfP5UAOZSDgDgcCk2n0pDyc0UALtPpRtPpSUhZV6kD6mgCm8MssjsUYADjNX41KwxgjBAxUBuIcNtljYr1CsCaaLhxbRNgEknOfrVQdncmSui1RVT7U/otH2p/Ra39pEy5GW6Kqfan9Fo+1P6LS9pEORluiqn2p/RafDcF32sAM9MU1UT0E4NFiiiirJCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKUDJxQAoIUFj0FML7uSq5+lJM2TtHQfzpq9K5Zy5nc6IqyHZ/2V/Kjd/sr+VN3DJHcU1pFTGe9SUS7vZfyo3ey/lTQcjNFADt3sv5UbvZfyptI3TA6k4FAEhYKigKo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KKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooA5nxkodLFSwUM7Ak9B0rC+wWWGIvkIySvQEjt+PSt7xiEK2IkJCeYdxHUDjNc6IbHq1wy5ONqAnHPqR6c0mOIosLY4xfRc+ox3x6/jVJ0CEgMG5xxVwQaeVH+lSZK5wV6H06frUNzFBE+2KUvxknHfg4/z6VJRXoq3Atk8Kid2jfnJXJz0x/WnNDYbo9t05Uk78rjaMcdvWgClRV8QaduAN3J9dntVJwgPyMTz6UANooooAKKKKACiiigAooooAKKKKACu48If8gY/9dW/pXD13HhD/AJAx/wCurf0qkTI3aKKKYgooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooA5nxkodLFSwUM7Ak9B0rC+wWWGIvkIySvQEjt+PSt7xiEK2IkJCeYdxHUDjNc6IbHq1wy5ONqAnHPqR6c0mOIosLY4xfRc+ox3x6/jVJ0CEgMG5xxVwQaeVH+lSZK5wV6H06frUNzFBE+2KUvxknHfg4/z6VJRXoq3Atk8Kid2jfnJXJz0x/WnNDYbo9t05Uk78rjaMcdvWgClRV8QaduAN3J9dntVJwgPyMTz6UANooooAKKKKACiiigAooooAKKKKACu48If8gY/9dW/pXD13HhD/kDH/rq39KpEyN2iiimIKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKAOa8YlQtiXGVDnI9RxXPOdMJGFn5PJ6Y69B+VdprOkLqyRK0zReWSchc5zWT/wAIdH/z+v8A9+x/jSauNOxgOdOKMVEwYgbQegOef6UR/wBnFEEnmq2PmI9cfyzW/wD8IdH/AM/r/wDfsf40f8IdH/z+v/37H+NFh3MOQaZHcKE8x4/mDHOR04x+NIj6YpyY5m2kYBPBHvW7/wAIdH/z+v8A9+x/jR/wh0f/AD+v/wB+x/jRYLmGV06SKZkZ45APlDdCfoKjjOn+UvmLPv4zg8dP8eK6D/hDo/8An9f/AL9j/Gj/AIQ6P/n9f/v2P8aLBcwidMOeJxnnioZGs/KlEaPvJGwt26Z/r+ldH/wh0f8Az+v/AN+x/jR/wh0f/P6//fsf40WC5z8Z08RL5gkL7RkL604HTMk4mAPAB5x71vf8IdH/AM/r/wDfsf40f8IdH/z+v/37H+NFguYROlk4AnA5+tRr9g81i/miMqCoHJBzyDXQ/wDCHR/8/r/9+x/jR/wh0f8Az+v/AN+x/jRYLmAf7NHTzzk9+wpp+wecuPO8rb83ruxXQ/8ACHR/8/r/APfsf40f8IdH/wA/r/8Afsf40WC5gk6YHO1Z9o6ZOc8/4Uyb7D5DeT5nmdt314/Suh/4Q6P/AJ/X/wC/Y/xo/wCEOj/5/X/79j/GiwXOSruPCH/IGP8A11b+lVP+EOj/AOf1/wDv2P8AGtvSdOXTLP7OshkG4tuIx1oSsJu5dooopiCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigDmvGJULYlxlQ5yPUcVzznTCRhZ+TyemOvQflXaazpC6skStM0XlknIXOc1k/8IdH/AM/r/wDfsf40mrjTsYDnTijFRMGIG0HoDnn+lEf9nFEEnmq2PmI9cfyzW/8A8IdH/wA/r/8Afsf40f8ACHR/8/r/APfsf40WHcw5BpkdwoTzHj+YMc5HTjH40iPpinJjmbaRgE8Ee9bv/CHR/wDP6/8A37H+NH/CHR/8/r/9+x/jRYLmGV06SKZkZ45APlDdCfoKjjOn+UvmLPv4zg8dP8eK6D/hDo/+f1/+/Y/xo/4Q6P8A5/X/AO/Y/wAaLBcwidMOeJxnnioZGs/KlEaPvJGwt26Z/r+ldH/wh0f/AD+v/wB+x/jR/wAIdH/z+v8A9+x/jRYLnPxnTxEvmCQvtGQvrTgdMyTiYA8AHnHvW9/wh0f/AD+v/wB+x/jR/wAIdH/z+v8A9+x/jRYLmETpZOAJwOfrUa/YPNYv5ojKgqByQc8g10P/AAh0f/P6/wD37H+NH/CHR/8AP6//AH7H+NFguYB/s0dPPOT37Cmn7B5y487ytvzeu7FdD/wh0f8Az+v/AN+x/jR/wh0f/P6//fsf40WC5gk6YHO1Z9o6ZOc8/wCFMm+w+Q3k+Z5nbd9eP0rof+EOj/5/X/79j/Gj/hDo/wDn9f8A79j/ABosFzkq7jwh/wAgY/8AXVv6VU/4Q6P/AJ/X/wC/Y/xrb0nTl0yz+zrIZBuLbiMdaErCbuXaKKKYgooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooA5rxiVC2JcZUOcj1HFc850wkYWfk8npjr0H5V2ms6QurJErTNF5ZJyFznNZP/CHR/8AP6//AH7H+NJq407GA504oxUTBiBtB6A55/pRH/ZxRBJ5qtj5iPXH8s1v/wDCHR/8/r/9+x/jR/wh0f8Az+v/AN+x/jRYdzDkGmR3ChPMeP5gxzkdOMfjSI+mKcmOZtpGATwR71u/8IdH/wA/r/8Afsf40f8ACHR/8/r/APfsf40WC5hldOkimZGeOQD5Q3Qn6Co4zp/lL5iz7+M4PHT/AB4roP8AhDo/+f1/+/Y/xo/4Q6P/AJ/X/wC/Y/xosFzCJ0w54nGeeKhkaz8qURo+8kbC3bpn+v6V0f8Awh0f/P6//fsf40f8IdH/AM/r/wDfsf40WC5z8Z08RL5gkL7RkL604HTMk4mAPAB5x71vf8IdH/z+v/37H+NH/CHR/wDP6/8A37H+NFguYROlk4AnA5+tRr9g81i/miMqCoHJBzyDXQ/8IdH/AM/r/wDfsf40f8IdH/z+v/37H+NFguYB/s0dPPOT37Cmn7B5y487ytvzeu7FdD/wh0f/AD+v/wB+x/jR/wAIdH/z+v8A9+x/jRYLmCTpgc7Vn2jpk5zz/hTJvsPkN5PmeZ23fXj9K6H/AIQ6P/n9f/v2P8aP+EOj/wCf1/8Av2P8aLBc5Ku48If8gY/9dW/pVT/hDo/+f1/+/Y/xrb0nTl0yz+zrIZBuLbiMdaErCbuXaKKKYgooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooA6C6uEtbd5pMlVHQclj0AHuTgD61gwa5dP5YuXt7VgZPNPkPIq7ZWQcgjAwvJPH0rfnt4bmPy7iGOaPOdsihhn6Gs1fD9rHA8EMk0NvKX82KPaFkDMWIIxwOSOMHGBnisTU0JZmW6t4UAJfczZ7KB298lf1qta3Vy+rXlrOsSxxRxyRbMk4ZnHzE/7gPA4z3q2IR9qackklAgHpySfz4/IVH9kX7ZLcrI6ySJGjYxjCMxHbvuIPt0xQBS0fUXvmPmzRZKl1iEDoQM4zuJw3bOB1qzpupR6lCZYYpUTgguBhgfTBP4g4I7gUW2nJb3AmM88zKhjj81gfLUkEgEAE9BycngUlhpsdjJNIsssryhQzSEZwucdAMnk8nJPc0AXqKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAoatfNZRQBMCSeURKSjOB8pYnavJ4U8DvWc2tXRtpZkFuVtbf7RPwx8wbnGF5+U4jY85wSBWxd2q3Spl3jeN96SJjcpwRkZBHQkcjvVJtCtigQSzqrKVmww/fgsWIbjuWbpj7xoAvSzMt1bwoAS+5mz2UDt75K/rVS3u7ptVa2nWLYY2kwgOYxuwoY5wdwyegxtPWrohH2ppySSUCAenJJ/Pj8hVW1002sszreXLmZ/MYOE65HfbnGBt69PzoAr6ZqVxdS23nrF5d5bm5hCAgooK8NknJw688d6tabqUepQmWGKVE4ILgYYH0wT+IOCO4FJZ6XDZyh0klcIhjiVyMRITnauAOOB1z0FFhpsdjJNIsssryhQzSEZwucdAMnk8nJPc0AXqKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAr3rSR2zSRzRQ7AWZ5ULqFA54BH86xxq14n2ZbqWC3Z4fOlJtnYKC3AOG+TA6knGa2bu2S7gMMhYIxBYL/EAQcH2OMH2qG+05L0sJJ50jdPLkjRhtkX0OQcd+Rg80ATSzMt1bwoAS+5mz2UDt75K/rVS3u7ptVa2nWLYY2kwgOYxuwoY5wdwyegxtPWrohH2ppySSUCAenJJ/Pj8hVW1002sszreXLmZ/MYOE65HfbnGBt69PzoAg0fUXvmPmzRZKl1iEDoQM4zuJw3bOB1qzpupR6lCZYYpUTgguBhgfTBP4g4I7gUW2nJb3AmM88zKhjj81gfLUkEgEAE9Byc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ooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigApaVePmPAFMMzMeOBWcqlnYuMLq4tFJvb1o3t61PtfIr2fmLRSb29aN7etHtfIPZ+YtFJvb1o3t60e18g9n5i0Um9vWje3rR7XyD2fmLS03e3rUkTHknoBR7XyD2fmNpKDIx5zSb29aPa+Qez8xaKTe3rRvb1o9r5B7PzFopN7etG9vWj2vkHs/MWik3t60b29aPa+Qez8xaKTe3rRvb1o9r5B7PzHUlEE/mSSR91Gc0dauE+YmUeUKKKKsgKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiinKuevAHU0N21YJXAISM0bT7fnUUkm4gLwooFc/tWbezRLtPt+dG0+351FRR7Vh7NEu0+350bT7fnUVFHtWHs0S7T7fnRtPt+dRUUe1YezRLtPt+dG0+351FRR7Vh7NEu0+350oRj6VDUjfJCB3aj2rD2aF2n2/Ojafb86ioo9qw9miXafb86Np9vzqKij2rD2aJdp9vzo2n2/OoqKPasPZol2n2/Ojafb86ioo9qw9miXafb86Np9vzqKij2rD2aJQhPp+dIRg4qC2m3XrIPu4P51PjHFaQm5PUmcUloJRRRWhmFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRTlXPXgDqaG7asErgEJGaNp9vzqKSTcQF4UUCuf2rNvZol2n2/Ojafb86ioo9qw9miXafb86Np9vzqKij2rD2aJdp9vzo2n2/OoqKPasPZol2n2/Ojafb86ioo9qw9miXafb86UIx9KhqRvkhA7tR7Vh7NC7T7fnRtPt+dRUUe1YezRLtPt+dG0+351FRR7Vh7NEu0+350bT7fnUVFHtWHs0S7T7fnRtPt+dRUUe1YezRLtPt+dG0+351FRR7Vh7NEoQn0/OkIwcVBbTbr1kH3cH86nxjitITcnqTOKS0EooorQzCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigApyjPJ4A6mhV3H2qOWTd8q/dH61nOdtEXCN9WNlk3nA4UdBTV60lA61zm5JRQKKACiiigAooooAKKKKACpH+SEDu1NQbnAolbdIfQcUANFFAooAKKKKACiiigAooooAKZK/lxs3pT6pXsmWCA9OTQA/TWP2ps9WU1ePBNZlgcXcfvkfpWo/wB41rS3M6mw2iiitzEKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKcqljgUN2AFXcajlkz8q/dH60ssgxsTp3PrUNc058x0RjYKeKZTlqCh1FFFABRRRQAUUUUAFFFFADkXc4FEzbn9hxT4/kjZ/wAqhoAWiiigAooooAKKKKACiiigAqOeTy4i3ftUlUbyTdIEHRf50AJYNi8TPfIrUf7xrHt223EZ9GFbMn3q1p/EZ1NhlFFFbmIUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUU5VLHAobsAKu41HLJn5V+6P1pZZBjYnTufWoa5pz5jojGwU8UynLUFDqKKKACiiigAooooAKKKKAHIu5wKJm3P7Dinx/JGz/lUNAC0UUUAFFFFABRRRQAUUUUAFRzyeXEW79qkqjeSbpAg6L/OgBLBsXiZ75Faj/eNY9u224jPowrZk+9WtP4jOpsMooorcxCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKAClUFjgUAEnApJZAg2L17monPlLjG4k0gxsTp3PrUNJS1zG4UUUUAPWlpimn0AFFFFABRRRQAUUUAZOKAJY/kjZ/yqDPrU0x2qqCq0wzC+PSgCUUUinKqfUUtABRRRQAUUUUAFFFFADXYIhY9AKy2YsxY9TzVu9k6Rj6mqdAEtvlZo37bwK2JB81Y4OIFP8At/0rZk5Cn1rSn8RE9iOiiiugwCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKUDJwKAADJwKSWQKNide5pZHEY2r949TVauac+bRG8I2ClooqCwpR1pKKAJBRSA0tABRRRQAUUUUAFAGTgUVJCMsSegoAJjgKgqEkAgHuac7bnJqGXho29GoAmooooAKKKKACiiigAooooAbK/lxsx7VlE5JJ6mrV7JlggPTk1WAJBPYUAKqnaX/ukVuSchT6isYf8ezf7wrWjO61jb/ZFXB+8iZ7CUUUV0nOFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUoGTgUAAGTgUksgUbE69zSyOIxtX7x6mq1c0582iN4RsFLRRUFhSjrSUUASCikBpaACiiigAooooAKAMnAoqSEZYk9BQATHAVBUJIBAPc0523OTUMvDRt6NQBNRRRQAUUUUAFFFFABRRRQA2V/LjZj2rKJyST1NWr2TLBAenJqsASCewoAVVO0v/AHSK3JOQp9RWMP8Aj2b/AHhWtGd1rG3+yKuD95Ez2EooorpOcKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigApyruOKSldhEvq5qJy5UVCN2PICqQGwT3qDyR/wA9FpgOeTyetOrmbvudCVhfJH/PRaPJH/PRaSigBfJH/PRaPJH/AD0WkooAURAH/WLTtg/vrTKKAH7B/fFGwf31plFAD9g/vrRsH99aZRQA/YP760+OMA7s5qGpT+7h9zQAkiBnJ3gU0xAgjevNNooAWOIJGqmRSQMU7YP760yigB+wf31o2D++tMooAfsH99aNg/vrTKKAH7B/fWjYP760yigCvJYs7ljMmTS/Yf3W3zU3ZyTU9FAEH2HMaoZVxuycVf2YjAz90dapXEnlxE9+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Hs5D9oh1FN8l8f65vyFJ5L/893/If4UvZyD2iH0U3yXz/rn/ACFHkvn/AFz/AJCj2cg9oh1FM8l8/wCvf8hS+S+f9c/5Cn7OQe0Q40Uwwuf+W7j8B/hUu33pezkHtIjaqXQCyBj1I4qz5TZJ85semBUbWm85aVyfwp+zkHOio2A2f0pGCkZI4PY1aFgoP+sc0fYFznzHo9nIXOjMs4fs+qIRnY4IBP06Vt1AtiquGEj5ByOlS+S+f9c/0wKPZyHzodRTTC5/5bOPwFHkvj/XP+Q/wo9nIPaIdRTfJf8A57P+QoEL/wDPZz+ApezkHtEOopohcdZnP4D/AAoEL/8APZ/yFP2cg9ohW+6fpSjoKjaB2/5eHA9MD/CpttL2cg9ohR0ooorpMAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigBGZV+8wH1OKTzI/+eif99Cub8ZKzpZIgyzOwA9TxXMNZXKyFDC+4deOB+NDdgSuel+ZH/z0T/voUeZH/wA9E/76FeZ/Y7kZ/cS8f7JqKSOSNtsiMpHYjFK47HqPmR/89E/76FHmR/8APRP++hXllFFwsep+ZH/z0T/voUeZH/z0T/voV5ZRRcLHqfmR/wDPRP8AvoUeZH/z0T/voV5ZRRcLHqfmR/8APRP++hR5kf8Az0T/AL6FeWUUXCx6n5kf/PRP++hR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EZ1T/nin/fwUf8Izqn/PFP8Av4KLMLox6dF/rU/3h/Otb/hGdU/54p/38FOj8NaoJFJhQAEE/vBTSYm0d3RRRTEFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAOVsMB68U6VyvA70kY+amTH959BXPU+I3p7Cb2/vGje39402isyx29v7xo3t/eNNooAdvb+8aN7f3jTaKAHb2/vGje39402igB29v7xo3t/eNNooAdvb+8aN7f3jTaKAHb2/vGje39402igB29v7xpkkrJGzZPApapXc247FPA60AX7W480lDyygZNOkdtxAOMVQ0xsXJHqpq9N9/60AJvb+8aN7f3jTaKAHb2/vGje39402igB29v7xo3t/eNNooAdvb+8aN7f3jTaKAHb2/vGje39402igB29v7xo3t/eNNooAdvb+8aN7f3jTaR3VF3McCgB29hyWNVvtrCTdn92vbu1V57hpMqvC/zqCgDcgm8+AOAAe496SqOmS7JTGej9PrWg4w31rWk9bGdRaXGUUUVuYkcz7346DpUdFFcZ1Cg4+lPHpUdOB7UAPopAfzpaACiiigAooooAKKKKACiiigAooooAKKKKACpIR8xPoKjqaEfKT6mgCOc5f6Cmihzl2PvSCgBaKKKACiiigAooooAKKKKACiiigAooooAKKKKACoriXyk4+8elPdgilm6Cs2WQyuWP4UAMJycnrVvTW23OP7ykVUqW2bZcxt/tCmBsSDkGmVLIPlqKuim7xOea1CiiirJCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiilAJOBQAYooeXbhEPTqab5j4+8ax9r5GvsxaKTe3940eY/940e18g9l5i0tN8x/wC8aPMb+8aPa+Qez8xaKTzH/vGje3940e18g9n5i0UnmN/eNHmN/eNHtfIPZ+YtLim+Y/8AeNSb2WLJPJ6Ue18g9n5jaSk8x/7xo3v/AHjR7XyD2fmLS03zG/vGjzH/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jlQczM7+zT/z3P8A3z/9ej+zT/z3P/fP/wBetGijlQczM7+zD/z3P/fP/wBeo30qZvu3YX/tn/8AXrVoo5UF2ZEOjyxyBnvWcf3Sn/16sf2f/wBNf/Hf/r1fop8qC7KH9n/9Nf8Ax3/69RnSuf8AXf8Ajv8A9etOimtNhPXczP7K/wCm3/jn/wBej+yv+m3/AI5/9etOiq5mLlRmf2V/02/8c/8Ar0f2V/02/wDHP/r1p0UczDlRmf2V/wBNv/HP/r0f2V/02/8AHP8A69adFHMw5UZn9lf9Nv8Axz/69H9lf9Nv/HP/AK9adFHMw5UZn9lf9Nv/ABz/AOvR/ZX/AE2/8c/+vWnRRzMOVGZ/ZX/Tb/xz/wCvR/ZX/Tb/AMc/+vWnRRzMOVBRRRUjCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooA//9k=

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys,json,hashlib,copy,types
sys.path.insert(0,'tools')
import check_completion as cc
rh=types.ModuleType('run_harness'); sys.modules['run_harness']=rh
import run_level as rl
spec=json.load(open('client/harness/runs/l1-home-base.json')); rec=json.load(open('receipts/L1/l1-home-base.record.json')); ev=json.load(open('receipts/L1/l1-home-base.service-evidence.json')); summary=json.load(open('receipts/L1/level-run.json'))
print('display:',rl.check_display(spec,rec))
print('film:',rl.check_film(spec,'receipts/L1/run.avi','receipts/L1/checkpoints'))
print('film sha matches:',hashlib.sha256(open('receipts/L1/run.avi','rb').read()).hexdigest()==summary['avi_sha256'])
print('actions/assertions:',rec['actions_run'],rec['assertions_run'],rec['assertions_passed'])
print('attempts:',[(a['seq'],a.get('status'),a.get('code'),a.get('reason')) for a in ev['attempts']])
print('state unchanged US/missing/second:',all(cc._eq(ev['attempts'][1]['state'],x['state']) for x in ev['attempts'][2:]))
for field,value in [('business_name','Wrong Name'),('stats',{'Reputation':'999'}),('bonus','99')]:
 f=copy.deepcopy(rec); f['display']['wide'][field]=value; print('control',field,rl.check_display(spec,f))
f=copy.deepcopy(rec); del f['display']['wide']; print('control missing snapshot',rl.check_display(spec,f))
print('record displays:',json.dumps(rec['display']))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 2375ms:
display: []
film: []
film sha matches: True
actions/assertions: 4 30 30
attempts: [(1, 200, None, None), (2, 200, None, None), (3, 400, 'invalid-address', 'country-outside-au-nz'), (4, 400, 'invalid-command', None), (5, 409, 'invalid-stage', None)]
state unchanged US/missing/second: True
control business_name ['checkpoint wide: display business_name = "Wrong Name", service holds "Fictional Restorers Pty Ltd"']
control stats ['checkpoint wide: display stats = {"Reputation": "999"}, service holds {"Reputation": "0", "Business Credits": "0", "Capability": "0", "Industry Contribution": "0"}']
control bonus ['checkpoint wide: display shows bonus, which the service does not hold']
control missing snapshot ['checkpoint wide: no display snapshot']
record displays: {"equipment-bay": {"address": "12 Fictional Road, Fortitude Valley QLD 4006, AU", "area_labels": {"dispatch": "Dispatch", "drying-storage": "Drying storage", "equipment-bay": "Equipment bay", "office": "Office", "vehicle-area": "Vehicle area"}, "business_name": "Fictional Restorers Pty Ltd", "currency": "AUD", "nav": ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"], "revision": "1", "stage": "briefing", "stats": {"Business Credits": "0", "Capability": "0", "Industry Contribution": "0", "Reputation": "0"}, "time_zone": "Australia/Brisbane"}, "office": {"address": "12 Fictional Road, Fortitude Valley QLD 4006, AU", "area_labels": {"dispatch": "Dispatch", "drying-storage": "Drying storage", "equipment-bay": "Equipment bay", "office": "Office", "vehicle-area": "Vehicle area"}, "business_name": "Fictional Restorers Pty Ltd", "currency": "AUD", "nav": ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"], "revision": "1", "stage": "briefing", "stats": {"Business Credits": "0", "Capability": "0", "Industry Contribution": "0", "Reputation": "0"}, "time_zone": "Australia/Brisbane"}, "wide": {"address": "12 Fictional Road, Fortitude Valley QLD 4006, AU", "area_labels": {"dispatch": "Dispatch", "drying-storage": "Drying storage", "equipment-bay": "Equipment bay", "office": "Office", "vehicle-area": "Vehicle area"}, "business_name": "Fictional Restorers Pty Ltd", "currency": "AUD", "nav": ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"], "revision": "1", "stage": "briefing", "stats": {"Business Credits": "0", "Capability": "0", "Industry Contribution": "0", "Reputation": "0"}, "time_zone": "Australia/Brisbane"}}

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg -n 'client_commit|service_commit|actions_run|assertions_run|assertions_passed|display|country-outside-au-nz|invalid-address|l1-abroad|timeZone|homeBase' receipts/L1/level-run.json receipts/L1/l1-home-base.record.json receipts/L1/l1-home-base.service-evidence.json; "'$reviewLine=0; Get-Content -Encoding UTF8 -LiteralPath '"'client/levels/l1_home_base/home_base.gd' | ForEach-Object { "'$reviewLine++; '"'{0}: {1}' -f "'$reviewLine,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 204ms:
receipts/L1/l1-home-base.service-evidence.json:1:{"ok":true,"events":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}],"audit":[],"attempts":[{"seq":1,"kind":"control","actor":null,"input":"briefing","control":"goto","outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":0,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":null,"homeBase":null,"history":[]}},{"seq":2,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"12 Fictional Road","postcode":"4006","region":"QLD","suburb":"Fortitude Valley"},"expectedRevision":0,"id":"l1-create","name":"Fictional Restorers Pty Ltd","type":"create-business"},"control":null,"outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":3,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"US","line1":"1 Example Street","postcode":"97477","region":"OR","suburb":"Springfield"},"expectedRevision":1,"id":"l1-abroad","name":"Offshore Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-address","reason":"country-outside-au-nz","status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":4,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"3 Fictional Lane","region":"QLD","suburb":"Newmarket"},"expectedRevision":1,"id":"l1-missing","name":"Incomplete Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-command","reason":null,"status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":5,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"NZ","line1":"9 Fictional Street","postcode":"1011","region":"Auckland","suburb":"Ponsonby"},"expectedRevision":1,"id":"l1-second","name":"Second Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-stage","reason":null,"status":409,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}],"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}
receipts/L1/l1-home-base.record.json:2:  "actions_run": 4,
receipts/L1/l1-home-base.record.json:3:  "assertions_passed": 30,
receipts/L1/l1-home-base.record.json:4:  "assertions_run": 30,
receipts/L1/l1-home-base.record.json:33:      "id": "l1-abroad",
receipts/L1/l1-home-base.record.json:64:  "display": {
receipts/L1/l1-home-base.record.json:170:      "timeZone": "Australia/Brisbane"
receipts/L1/l1-home-base.record.json:188:    "homeBase": {
receipts/L1/l1-home-base.record.json:237:      "code": "invalid-address",
receipts/L1/l1-home-base.record.json:238:      "reason": "country-outside-au-nz",
receipts/L1/l1-home-base.record.json:270:        "path": "homeBase"
receipts/L1/l1-home-base.record.json:333:        "path": "business.timeZone"
receipts/L1/l1-home-base.record.json:420:        "path": "homeBase.areas"
receipts/L1/l1-home-base.record.json:452:      "actual": "invalid-address",
receipts/L1/l1-home-base.record.json:455:        "equals": "invalid-address",
receipts/L1/l1-home-base.record.json:461:      "actual": "country-outside-au-nz",
receipts/L1/l1-home-base.record.json:464:        "equals": "country-outside-au-nz",
receipts/L1/l1-home-base.record.json:576:      "homeBase": null,
receipts/L1/l1-home-base.record.json:610:        "timeZone": "Australia/Brisbane"
receipts/L1/l1-home-base.record.json:628:      "homeBase": {
receipts/L1/l1-home-base.record.json:685:        "timeZone": "Australia/Brisbane"
receipts/L1/l1-home-base.record.json:703:      "homeBase": {
receipts/L1/l1-home-base.record.json:760:        "timeZone": "Australia/Brisbane"
receipts/L1/l1-home-base.record.json:778:      "homeBase": {
receipts/L1/l1-home-base.record.json:835:        "timeZone": "Australia/Brisbane"
receipts/L1/l1-home-base.record.json:853:      "homeBase": {
receipts/L1/level-run.json:2:  "client_commit": "98ad4dd20905a049f5c1fcaae3b839fcd0862858",
receipts/L1/level-run.json:3:  "service_commit": "1d982737c588ca561573a736f0063a2cd6dacb3a",
receipts/L1/level-run.json:25:    "display shows a business name the service never held": true,
receipts/L1/level-run.json:26:    "display shows a stat value the service never held": true,
receipts/L1/level-run.json:27:    "display shows a field the service does not hold": true,
receipts/L1/level-run.json:28:    "checkpoint without a display snapshot": true,
1: class_name RWHomeBase
2: extends Node3D
3: ## L1 home base (UNI-2953). Builds the owner's home base from the audited room kit and materials, shows the state
4: ## the service holds (and nothing else), and plays the owner camera: a wide shot that tilts and zooms to the building.
5: ## Rules live in the service; this scene renders. The scene audit (harness/scene_audit.gd) walks build_world().
6: 
7: const KIT := "res://assets/kit/"
8: const EQUIPMENT := "res://assets/equipment/"
9: const MATERIALS := {
10: 	"floor": "res://assets/materials/concrete_floor.tres",
11: 	"wall": "res://assets/materials/beige_wall.tres",
12: 	"equipment": "res://assets/materials/equipment_paint.tres",
13: }
14: ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
15: const KIND := {
16: 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
17: 	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
18: }
19: ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
20: ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
21: ## vehicle area an open slab east of the bay (x 8..14).
22: const AREAS := {
23: 	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
24: 	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
25: 	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
26: 	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
27: 	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [9, 3], [11, 3], [13, 3]], "anchor": [11, 2]},
28: }
29: ## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
30: const WALLS := [
31: 	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
32: 	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
33: 	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
34: 	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
35: 	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
36: 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
37: ]
38: const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
39: ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
40: const EQUIPMENT_PLACES := [
41: 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
42: 	["dehumidifier.glb", 4.8, 5.2, 0], ["dehumidifier.glb", 5.4, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
43: ]
44: ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
45: const VIEWS := {
46: 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
47: 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
48: 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
49: 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
50: }
51: const TILT_ZOOM_S := 3.0
52: const VIEW_MOVE_S := 1.0
53: const REFRESH_S := 1.0
54: 
55: signal camera_arrived
56: 
57: var _client: RWServiceClient
58: var _hud: RWHud
59: var _cam: Camera3D
60: var _labels := {}
61: var _from: Array = []
62: var _to: Array = []
63: var _t := 0.0
64: var _dur := 0.0
65: var _moving := false
66: 
67: 
68: func _ready() -> void:
69: 	add_child(build_world())
70: 	var env := WorldEnvironment.new()
71: 	env.environment = load("res://assets/environment/training_room_env.tres")
72: 	add_child(env)
73: 	var sun := DirectionalLight3D.new()
74: 	sun.rotation_degrees = Vector3(-55, 35, 0)
75: 	sun.shadow_enabled = true
76: 	add_child(sun)
77: 	_cam = Camera3D.new()
78: 	add_child(_cam)
79: 	_cam.make_current()
80: 	_set_pose(VIEWS["wide-start"])
81: 	_hud = RWHud.new()
82: 	add_child(_hud)
83: 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
84: 	_client = RWServiceClient.new(url)
85: 	add_child(_client)
86: 	_client.state_changed.connect(_show)
87: 	var timer := Timer.new()
88: 	timer.wait_time = REFRESH_S
89: 	timer.autostart = true
90: 	timer.timeout.connect(func() -> void: _client.refresh())
91: 	add_child(timer)
92: 	await refresh()
93: 	await show_view("wide", TILT_ZOOM_S)
94: 
95: 
96: ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
97: func build_world() -> Node3D:
98: 	var world := Node3D.new()
99: 	world.name = "World"
100: 	for id in AREAS:
101: 		var area := Node3D.new()
102: 		area.name = "area_" + id  # ":" is not allowed in a node name
103: 		var anchor: Array = AREAS[id]["anchor"]
104: 		area.position = Vector3(anchor[0], 0, anchor[1])
105: 		world.add_child(area)
106: 		for cell in AREAS[id]["floors"]:
107: 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
108: 		var label := Label3D.new()
109: 		label.name = "label_" + id
110: 		label.text = ""
111: 		label.font_size = 64
112: 		label.pixel_size = 0.005
113: 		label.outline_size = 12
114: 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
115: 		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
116: 		world.add_child(label)
117: 	for w in WALLS:
118: 		world.add_child(_place(w[0], w[1], w[2], w[3]))
119: 	for p in POSTS:
120: 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
121: 	for e in EQUIPMENT_PLACES:
122: 		world.add_child(_place(e[0], e[1], e[2], e[3]))
123: 	return world
124: 
125: 
126: ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
127: func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
128: 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
129: 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
130: 	piece.position = Vector3(x, 0, z)
131: 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
132: 	var mat: Material = load(MATERIALS[KIND[file]])
133: 	for mi in _meshes(piece, []):
134: 		for i in mi.mesh.get_surface_count():
135: 			mi.set_surface_override_material(i, mat)
136: 	return piece
137: 
138: 
139: static func _meshes(node: Node, out: Array) -> Array:
140: 	if node is MeshInstance3D:
141: 		out.append(node)
142: 	for child in node.get_children():
143: 		_meshes(child, out)
144: 	return out
145: 
146: 
147: ## Reads the service and renders what it returned.
148: func refresh() -> Dictionary:
149: 	return await _client.refresh()
150: 
151: 
152: func _show(state: Dictionary) -> void:
153: 	_hud.show_state(state)
154: 	var areas: Array = []
155: 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
156: 		areas = state.homeBase.get("areas", [])
157: 	for id in AREAS:
158: 		var text := ""
159: 		for a in areas:
160: 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
161: 				text = String(a.get("label", ""))
162: 		var label: Label3D = get_node_or_null("World/label_" + id)
163: 		if label != null:
164: 			label.text = text
165: 
166: 
167: ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
168: func displayed_state() -> Dictionary:
169: 	var shown := _hud.displayed()
170: 	var labels := {}
171: 	for id in AREAS:
172: 		var label: Label3D = get_node_or_null("World/label_" + id)
173: 		labels[id] = label.text if label != null else ""
174: 	shown["area_labels"] = labels
175: 	return shown
176: 
177: 
178: ## Moves the owner camera to a named view over `seconds`, then returns.
179: func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
180: 	if not VIEWS.has(view):
181: 		push_error("unknown camera view: " + view)
182: 		return
183: 	_from = [_cam.position, _target(), _cam.fov]
184: 	_to = VIEWS[view]
185: 	_t = 0.0
186: 	_dur = maxf(seconds, 0.001)
187: 	_moving = true
188: 	await camera_arrived
189: 
190: 
191: ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
192: func camera_ready() -> void:
193: 	if _moving:
194: 		await camera_arrived
195: 
196: 
197: func _process(delta: float) -> void:
198: 	if not _moving:
199: 		return
200: 	_t = minf(_t + delta, _dur)
201: 	var k := smoothstep(0.0, 1.0, _t / _dur)
202: 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
203: 	if _t >= _dur:
204: 		_moving = false
205: 		camera_arrived.emit()
206: 
207: 
208: func _set_pose(pose: Array) -> void:
209: 	_cam.position = pose[0]
210: 	_cam.look_at(pose[1])
211: 	_cam.fov = pose[2]
212: 	set_meta("look_target", pose[1])
213: 
214: 
215: func _target() -> Vector3:
216: 	return get_meta("look_target", Vector3.ZERO)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git cat-file -e '98ad4dd20905a049f5c1fcaae3b839fcd0862858:client/levels/l1_home_base/home_base.gd'; git diff --stat 98ad4dd20905a049f5c1fcaae3b839fcd0862858 HEAD -- docs/checks/L1-exact-checks.md docs/HANDOFF.md client/levels/l1_home_base/home_base.gd client/ui/hud.gd client/debug/run_executor.gd client/harness/scene_audit.gd client/harness/material_audit.gd client/harness/runs/l1-home-base.json tools/run_level.py; git rev-parse HEAD" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 195ms:
fatal: path 'client/levels/l1_home_base/home_base.gd' exists on disk, but not in '98ad4dd20905a049f5c1fcaae3b839fcd0862858'
 client/debug/run_executor.gd            |  40 +++-
 client/harness/material_audit.gd        |  48 ++++-
 client/harness/runs/l1-home-base.json   |  54 +++++
 client/harness/scene_audit.gd           | 191 ++++++++++++++++++
 client/levels/l1_home_base/home_base.gd | 216 ++++++++++++++++++++
 client/ui/hud.gd                        |  89 +++++++++
 docs/HANDOFF.md                         |  22 ++-
 docs/checks/L1-exact-checks.md          |   4 +-
 tools/run_level.py                      | 337 ++++++++++++++++++++++++++++++++
 9 files changed, 990 insertions(+), 11 deletions(-)
7814ce60843534c5238da6fa79f920c51520c13f

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewLine=0; Get-Content -Encoding UTF8 -LiteralPath '"'client/assets/ASSET_LOG.md' | ForEach-Object { "'$reviewLine++; '"'{0}: {1}' -f "'$reviewLine,$_ }; $reviewLine=0; Get-Content -Encoding UTF8 -LiteralPath '"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts' | ForEach-Object { "'$reviewLine++; '"'{0}: {1}' -f "'$reviewLine,$_ }; $reviewLine=0; Get-Content -Encoding UTF8 -LiteralPath '"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts' | ForEach-Object { "'$reviewLine++; if($reviewLine -ge 65 -and $reviewLine -le 200){'"'{0}: {1}' -f "'$reviewLine,$_} }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 220ms:
1: # Asset log (Phase 5, UNI-2952)
2: 
3: Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.
4: 
5: | Asset | Source | Licence | Check |
6: |---|---|---|---|
7: | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
8: | client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
9: | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
10: | client/assets/environment/training_room_env.tres | written by hand | project-owned | loads as Environment in headless Godot |
11: 
12: | client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
13: | client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
14: | client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
15: | client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |
16: 
17: Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 212 triangles derived from the GLB files by tools/check_kit.py (inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; they carry no UVs or textures yet.
18: 
19: Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.
20: 
21: gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.
22: 
23: Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.
24: 
25: Founder OK per texture file: PENDING. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend. Each is listed in textures-manifest.json with `founder_ok: pending` until the founder says yes or no per file.
26: 
27: L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000). Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side (its faces are likely inside-out in tools/build_equipment.py); not changed here because the equipment files are the reviewed Phase 5 artefacts.
28: 
29: Not done yet: founder OK per texture file (see above); equipment from "included free inference" (these props are procedural stand-ins); dehumidifier face orientation (above).
1: // @vitest-environment node
2: import { readFileSync } from 'node:fs'
3: import { dirname, join } from 'node:path'
4: import { fileURLToPath } from 'node:url'
5: import { describe, expect, it } from 'vitest'
6: import { createWorld, reduceWorld, type WorldState } from '../scenario'
7: import { WorldService } from '../service/world-service'
8: import { generate, schemaSha256 } from './gen-gdscript'
9: 
10: const schemaText = readFileSync(join(dirname(fileURLToPath(import.meta.url)), 'world.schema.json'), 'utf8')
11: const defs = JSON.parse(schemaText).$defs
12: 
13: function statesForEveryStage(): WorldState[] {
14:   const service = new WorldService('test')
15:   return (['briefing', 'consequence', 'reflected', 'complete'] as const).map(stage => {
16:     service.testGoto(stage)
17:     return service.current
18:   })
19: }
20: 
21: describe('world.schema.json matches the reducer it describes', () => {
22:   it('WorldState required keys are exactly the keys the reducer produces', () => {
23:     for (const state of statesForEveryStage()) {
24:       expect(Object.keys(state).sort()).toEqual([...defs.WorldState.required].sort())
25:     }
26:   })
27: 
28:   it('every stage the reducer reaches is in the Stage enum, and every enum value is reachable', () => {
29:     expect(statesForEveryStage().map(s => s.stage)).toEqual(defs.Stage.enum)
30:   })
31: 
32:   it('every result code the reducer returns is in the ResultCode enum', () => {
33:     const world = createWorld()
34:     const codes = new Set<string>()
35:     const abroad = { id: 'b', expectedRevision: 0, type: 'create-business', name: 'Fictional Restorers',
36:       address: { line1: '1 Example St', suburb: 'Springfield', region: 'OR', postcode: '97477', country: 'US' } }
37:     for (const input of [null, { id: 'a', expectedRevision: 1, type: 'reflect' }, { id: 'a', expectedRevision: 0, type: 'reflect' }, abroad]) {
38:       const result = reduceWorld(world, input)
39:       if (!result.ok) codes.add(result.code)
40:     }
41:     const accepted = reduceWorld(world, { id: 'a', expectedRevision: 0, type: 'decide', choice: 'seek-support' })
42:     if (accepted.ok) {
43:       const conflict = reduceWorld(accepted.state, { id: 'a', expectedRevision: 0, type: 'decide', choice: 'rush-response' })
44:       if (!conflict.ok) codes.add(conflict.code)
45:     }
46:     expect([...codes].sort()).toEqual([...defs.ResultCode.enum].sort())
47:   })
48: 
49:   it('service-level codes and denial reasons match what the service returns', () => {
50:     const service = new WorldService('live', [{ id: 'local-test-identity', roles: ['technician'] }, { id: 'o', roles: ['owner'] }])
51:     const unknown = service.handle({ id: 'a', expectedRevision: 0, type: 'reflect' }, 'nobody')
52:     const missing = service.handle({ id: 'a', expectedRevision: 0, type: 'reflect' }, 'o')
53:     expect(defs.ServiceCode.enum).toEqual([unknown.ok ? '' : unknown.code])
54:     expect(defs.DenialReason.enum).toEqual([unknown, missing].map(r => (r as { reason: string }).reason))
55:   })
56: 
57:   it('every address refusal reason the reducer returns is in the AddressReason enum, and each is reachable', () => {
58:     const base = { line1: '12 Fictional Rd', suburb: 'Fortitude Valley', region: 'QLD', postcode: '4006', country: 'AU' }
59:     const reasons = [{ ...base, country: 'US' }, { ...base, region: 'XX' }, { ...base, postcode: '40060' }].map(address => {
60:       const result = reduceWorld(createWorld(), { id: 'b', expectedRevision: 0, type: 'create-business', name: 'Fictional Restorers', address })
61:       return !result.ok && result.code === 'invalid-address' ? result.reason : undefined
62:     })
63:     expect(reasons).toEqual(defs.AddressReason.enum)
64:   })
65: 
66:   it('a created business carries a listed country, currency and the five listed areas in order', () => {
67:     const address = { line1: '12 Fictional Rd', suburb: 'Fortitude Valley', region: 'QLD', postcode: '4006', country: 'AU' }
68:     const result = reduceWorld(createWorld(), { id: 'b', expectedRevision: 0, type: 'create-business', name: 'Fictional Restorers', address })
69:     expect(result.ok).toBe(true)
70:     if (!result.ok) return
71:     expect(defs.Country.enum).toContain(result.state.business?.address.country)
72:     expect(defs.Currency.enum).toContain(result.state.business?.currency)
73:     expect(result.state.homeBase?.areas.map(a => a.id)).toEqual(defs.AreaId.enum)
74:     expect(Object.keys(result.state.business?.stats ?? {})).toEqual(defs.Business.properties.stats.required)
75:   })
76: 
77:   it('both consequence kinds are produced and listed', () => {
78:     const kinds = (['seek-support', 'rush-response'] as const).map(choice => {
79:       const result = reduceWorld(createWorld(), { id: 'a', expectedRevision: 0, type: 'decide', choice })
80:       return result.ok ? result.state.consequence?.kind : undefined
81:     })
82:     expect(kinds).toEqual(defs.ConsequenceKind.enum)
83:   })
84: })
85: 
86: describe('GDScript generation', () => {
87:   it('embeds the schema hash and is deterministic', () => {
88:     const a = generate(schemaText)
89:     expect(a).toContain(`const SCHEMA_SHA256 := "${schemaSha256(schemaText)}"`)
90:     expect(generate(schemaText)).toBe(a)
91:   })
92: 
93:   it('hash ignores CRLF vs LF', () => {
94:     expect(schemaSha256('a\r\nb')).toBe(schemaSha256('a\nb'))
95:   })
96: })
65: }
66: 
67: export type WorldResult =
68:   | { ok: true; state: WorldState; replayed: boolean }
69:   | { ok: false; code: 'invalid-command' | 'id-conflict' | 'stale-revision' | 'invalid-stage'; state: WorldState }
70:   | { ok: false; code: 'invalid-address'; reason: AddressReason; state: WorldState }
71: 
72: /** Australian states and territories with their time zones (zone names; the client shows the name, not an offset). */
73: const AU_REGIONS: Readonly<Record<string, string>> = Object.freeze({
74:   ACT: 'Australia/Sydney', NSW: 'Australia/Sydney', NT: 'Australia/Darwin', QLD: 'Australia/Brisbane',
75:   SA: 'Australia/Adelaide', TAS: 'Australia/Hobart', VIC: 'Australia/Melbourne', WA: 'Australia/Perth',
76: })
77: /** New Zealand regions. All on Pacific/Auckland (the Chatham Islands are not a region and are out of scope). */
78: const NZ_REGIONS: readonly string[] = Object.freeze([
79:   'Northland', 'Auckland', 'Waikato', 'Bay of Plenty', 'Gisborne', "Hawke's Bay", 'Taranaki', 'Manawatu-Whanganui',
80:   'Wellington', 'Tasman', 'Nelson', 'Marlborough', 'West Coast', 'Canterbury', 'Otago', 'Southland',
81: ])
82: const POSTCODE = /^\d{4}$/
83: 
84: /** The five home-base areas every business starts with (L1 ACC-1b). Fixed by the service, rendered by the client. */
85: export const HOME_BASE_AREAS: HomeBase['areas'] = Object.freeze([
86:   Object.freeze({ id: 'office' as AreaId, label: 'Office' }),
87:   Object.freeze({ id: 'dispatch' as AreaId, label: 'Dispatch' }),
88:   Object.freeze({ id: 'equipment-bay' as AreaId, label: 'Equipment bay' }),
89:   Object.freeze({ id: 'vehicle-area' as AreaId, label: 'Vehicle area' }),
90:   Object.freeze({ id: 'drying-storage' as AreaId, label: 'Drying storage' }),
91: ])
92: 
93: function freezeWorld(state: WorldState): WorldState {
94:   Object.freeze(state.warehouse)
95:   Object.freeze(state.progression)
96:   if (state.consequence) Object.freeze(state.consequence)
97:   if (state.business) {
98:     Object.freeze(state.business.address)
99:     Object.freeze(state.business.stats)
100:     Object.freeze(state.business)
101:   }
102:   if (state.homeBase) Object.freeze(state.homeBase)
103:   state.history.forEach(Object.freeze)
104:   Object.freeze(state.history)
105:   return Object.freeze(state)
106: }
107: 
108: export function createWorld(): WorldState {
109:   return freezeWorld({
110:     schemaVersion: 1,
111:     scenarioVersion: 'capacity-pressure-v1',
112:     source: 'simulation',
113:     role: 'technician',
114:     stage: 'briefing',
115:     revision: 0,
116:     warehouse: { name: 'Fictional training warehouse', availableCapacity: 100 },
117:     consequence: null,
118:     progression: { reflections: 0, completedScenarios: 0 },
119:     professionalEvidence: 'not-assessed',
120:     business: null,
121:     homeBase: null,
122:     history: [],
123:   })
124: }
125: 
126: function text(value: unknown, max: number): value is string {
127:   return typeof value === 'string' && value.trim().length > 0 && value.length <= max && value.trim() === value
128: }
129: 
130: /** Shape only: five text fields, exact key set. Whether the address is allowed is decided by addressReason. */
131: function parseAddress(value: unknown): Address | null {
132:   if (!value || typeof value !== 'object' || Array.isArray(value)) return null
133:   const a = value as Record<string, unknown>
134:   if (Object.keys(a).sort().join(',') !== 'country,line1,postcode,region,suburb') return null
135:   if (!text(a.line1, 120) || !text(a.suburb, 80) || !text(a.region, 40) || !text(a.postcode, 10) || !text(a.country, 2)) return null
136:   return { line1: a.line1, suburb: a.suburb, region: a.region, postcode: a.postcode, country: a.country as Country }
137: }
138: 
139: /** Why an address is refused, or null when it is an Australian or New Zealand address the service accepts. */
140: export function addressReason(address: Address): AddressReason | null {
141:   if (address.country !== 'AU' && address.country !== 'NZ') return 'country-outside-au-nz'
142:   const known = address.country === 'AU' ? address.region in AU_REGIONS : NZ_REGIONS.includes(address.region)
143:   if (!known) return 'region-unknown'
144:   if (!POSTCODE.test(address.postcode)) return 'postcode-invalid'
145:   return null
146: }
147: 
148: function timeZoneFor(address: Address): string {
149:   return address.country === 'AU' ? AU_REGIONS[address.region] : 'Pacific/Auckland'
150: }
151: 
152: function parseCommand(value: unknown): WorldCommand | null {
153:   if (!value || typeof value !== 'object' || Array.isArray(value)) return null
154:   const command = value as Record<string, unknown>
155:   if (typeof command.id !== 'string' || !/^[a-zA-Z0-9_-]{1,64}$/.test(command.id)) return null
156:   if (!Number.isSafeInteger(command.expectedRevision) || (command.expectedRevision as number) < 0) return null
157:   const keys = Object.keys(command).sort().join(',')
158:   const common = { id: command.id, expectedRevision: command.expectedRevision as number }
159:   if (command.type === 'decide' && keys === 'choice,expectedRevision,id,type' &&
160:       (command.choice === 'seek-support' || command.choice === 'rush-response')) {
161:     return { ...common, type: 'decide', choice: command.choice }
162:   }
163:   if (keys === 'expectedRevision,id,type' && (command.type === 'reflect' || command.type === 'complete')) {
164:     return { ...common, type: command.type }
165:   }
166:   if (command.type === 'create-business' && keys === 'address,expectedRevision,id,name,type' && text(command.name, 80)) {
167:     const address = parseAddress(command.address)
168:     if (address) return { ...common, type: 'create-business', name: command.name, address }
169:   }
170:   return null
171: }
172: 
173: /** Parsed commands have a fixed key order, so their JSON text is a canonical form. */
174: function sameCommand(a: WorldCommand, b: WorldCommand): boolean {
175:   return JSON.stringify(a) === JSON.stringify(b)
176: }
177: 
178: /** State is produced in-process by this module, not deserialised from a client. */
179: export function reduceWorld(state: WorldState, input: unknown): WorldResult {
180:   const command = parseCommand(input)
181:   if (!command) return { ok: false, code: 'invalid-command', state }
182:   const previous = state.history.find(event => event.id === command.id)
183:   if (previous) {
184:     return sameCommand(previous, command)
185:       ? { ok: true, state, replayed: true }
186:       : { ok: false, code: 'id-conflict', state }
187:   }
188:   if (command.expectedRevision !== state.revision) return { ok: false, code: 'stale-revision', state }
189: 
190:   let next: WorldState
191:   if (command.type === 'decide' && state.stage === 'briefing') {
192:     const supported = command.choice === 'seek-support'
193:     next = {
194:       ...state,
195:       stage: 'consequence',
196:       warehouse: { ...state.warehouse, availableCapacity: supported ? 60 : 20 },
197:       consequence: supported
198:         ? { kind: 'support-requested', summary: 'The fictional response waits for qualified support. Capacity is reserved and the customer receives an honest delay.' }
199:         : { kind: 'work-stopped', summary: 'The fictional response is stopped because site risks and support were not confirmed. Rework consumes capacity; rushing did not complete the job.' },
200:     }

codex
The completion record is accepted against the service attempt log, all seven scene controls and twelve material controls reject their named defects, and the film hash matches. Decoded frames show the opening tilt and zoom. I also found that the film receipt names a client commit that does not contain the L1 scene.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys,json,types,io,os,struct,builtins
from unittest.mock import patch
sys.path.insert(0,'tools'); sys.modules['run_harness']=types.ModuleType('run_harness')
import run_level as rl
spec=json.load(open('client/harness/runs/l1-home-base.json')); rec=json.load(open('receipts/L1/l1-home-base.record.json'))
vfs={}; real_open=builtins.open; real_isfile=os.path.isfile
class Writer(io.BytesIO):
 def __init__(self,path): super().__init__(); self.path=path
 def close(self):
  if not self.closed: vfs[self.path]=self.getvalue()
  super().close()
def vopen(path,mode='r',*args,**kwargs):
 path=os.fspath(path)
 if 'w' in mode: return Writer(path)
 if path in vfs: return io.BytesIO(vfs[path])
 return real_open(path,mode,*args,**kwargs)
def cp(src,dst):
 for name in ['wide.png','office.png','equipment-bay.png']:
  vfs[os.path.join(dst,name)]=real_open(os.path.join(src,name),'rb').read()
def remove(path): del vfs[path]
with patch('builtins.open',vopen),patch.object(rl.shutil,'copytree',cp),patch.object(rl.os,'remove',remove),patch.object(rl.os.path,'isfile',lambda p:p in vfs or real_isfile(p)):
 print('nine controls (all writes in memory):',json.dumps(rl.controls(spec,rec,'receipts/L1/run.avi','receipts/L1/checkpoints','memory-only')))
 header=bytearray(56); struct.pack_into('<I',header,16,60)
 avih=b'avih'+struct.pack('<I',56)+header
 hdrl=b'LIST'+struct.pack('<I',len(avih)+4)+b'hdrl'+avih
 chunks=(b'00dc'+struct.pack('<I',0))*60
 movi=b'LIST'+struct.pack('<I',len(chunks)+4)+b'movi'+chunks
 body=b'AVI '+hdrl+movi
 vfs['memory-only/empty.avi']=b'RIFF'+struct.pack('<I',len(body))+body
 print('undecodable empty-payload AVI:',rl.avi_frames('memory-only/empty.avi'),rl.check_film(spec,'memory-only/empty.avi','receipts/L1/checkpoints'))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewLine=0; Get-Content -Encoding UTF8 -LiteralPath '"'client/harness/material_audit.gd' | ForEach-Object { "'$reviewLine++; if($reviewLine -ge 100 -and $reviewLine -le 140){'"'{0}: {1}' -f "'$reviewLine,$_} }; $reviewLine=0; Get-Content -Encoding UTF8 -LiteralPath '"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts' | ForEach-Object { "'$reviewLine++; if(($reviewLine -ge 90 -and $reviewLine -le 118) -or ($reviewLine -ge 315 -and $reviewLine -le 348)){'"'{0}: {1}' -f "'$reviewLine,$_} }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 186ms:
100: 		var want := 1.0 / size_m
101: 		for i in 3:
102: 			if abs(m.uv1_scale[i] - want) > 0.001:
103: 				_fail("%s: uv1_scale[%d]=%f, expected 1/%.2f m = %f" % [path, i, m.uv1_scale[i], size_m, want])
104: 	if m.uv1_triplanar:
105: 		_fail("%s: triplanar on; kit UVs are authored in metres" % path)
106: 	if m.texture_repeat == false:
107: 		_fail("%s: texture_repeat off; tiling disabled" % path)
108: 	if absf(m.normal_scale - 1.0) > 0.001:
109: 		_fail("%s: normal_scale %f, expected 1 (the publisher's normal map as shipped)" % [path, m.normal_scale])
110: 	print("checked ", path)
111: 
112: 
113: func _audit_untextured(path: String, mat) -> void:
114: 	if not (mat is ORMMaterial3D):
115: 		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
116: 		return
117: 	var m: ORMMaterial3D = mat
118: 	for slot in ["albedo_texture", "orm_texture", "normal_texture"]:
119: 		if m.get(slot) != null:
120: 			_fail("%s: untextured material has a texture in its %s slot" % [path, slot])
121: 	if m.roughness < 0.0 or m.roughness > 1.0:
122: 		_fail("%s: roughness %f outside 0..1" % [path, m.roughness])
123: 	if m.uv1_triplanar:
124: 		_fail("%s: triplanar on" % path)
125: 	print("checked ", path, " (untextured)")
126: 
127: 
128: func _control(label: String, mat: ORMMaterial3D, asset: String, needle: String) -> void:
129: 	var before := fails.size()
130: 	_audit("<control: %s>" % label, mat, asset)
131: 	var found := false
132: 	for i in range(before, fails.size()):
133: 		if fails[i].contains(needle):
134: 			found = true
135: 	fails.resize(before)
136: 	if found:
137: 		print("control %s: caught" % label)
138: 	else:
139: 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
140: 
90:     service.handle(decide('a', 0, 'rush-response'), 'intruder')
91:     expect(service.handle(decide('a', 0), LOCAL_TEST_IDENTITY.id)).toMatchObject({ ok: true, replayed: false })
92:   })
93: 
94:   it('L1: create-business needs the owner role; a technician-only identity is denied and audited, the owner is accepted', () => {
95:     const technician = { id: 'fixture-technician-only', roles: ['technician'] }
96:     const service = new WorldService('live', [LOCAL_TEST_IDENTITY, technician])
97:     const address = { line1: '12 Fictional Rd', suburb: 'Fortitude Valley', region: 'QLD', postcode: '4006', country: 'AU' }
98:     const create = { id: 'b', expectedRevision: 0, type: 'create-business', name: 'Fictional Restorers', address }
99:     expect(service.handle(create, technician.id)).toMatchObject({ ok: false, code: 'permission-denied', reason: 'missing-role' })
100:     expect(service.audit).toEqual([{ seq: 1, actor: technician.id, commandId: 'b', reason: 'missing-role' }])
101:     expect(service.current.business).toBeNull()
102:     expect(service.handle(create, ME)).toMatchObject({ ok: true })
103:     expect(service.current.business?.currency).toBe('AUD')
104:     // The technician role still governs the scenario commands, for both identities.
105:     expect(service.handle(decide('a', 1), technician.id)).toMatchObject({ ok: true })
106:   })
107: 
108:   it('L1 NEG-1: a refused address is logged as an attempt with its reason, status 400, and changes nothing', () => {
109:     const service = new WorldService('test')
110:     const abroad = { id: 'b', expectedRevision: 0, type: 'create-business', name: 'Fictional Restorers',
111:       address: { line1: '1 Example St', suburb: 'Springfield', region: 'OR', postcode: '97477', country: 'US' } }
112:     expect(service.handle(abroad, ME)).toEqual({ ok: false, code: 'invalid-address', reason: 'country-outside-au-nz', state: service.current })
113:     expect(service.attempts.map(a => [a.outcome, a.code, a.reason, a.status])).toEqual([['rejected', 'invalid-address', 'country-outside-au-nz', 400]])
114:     expect(service.events).toEqual([])
115:     expect(service.rebuild().state).toEqual(service.current)
116:   })
117: })
118: 
315:     expect(running.service.current.stage).toBe('consequence')
316:     expect(running.service.attempts.map(a => [a.kind, a.control, a.input, a.outcome, a.code, a.status])).toEqual([
317:       ['control', 'goto', 'consequence', 'accepted', null, 200],
318:       ['control', 'reset', null, 'rejected', 'invalid-command', 400],
319:       ['control', 'fixture', null, 'rejected', 'invalid-command', 400],
320:       ['control', 'goto', null, 'rejected', 'invalid-command', 400],
321:       ['control', 'goto', null, 'rejected', 'invalid-command', 413],
322:     ])
323:     expect(() => new WorldService('live').recordControlTransportReject('reset', 400)).toThrow(PrivilegedControlRefused)
324:   })
325: 
326:   it('refuses a body holding a number JSON cannot carry (1e400 parses to Infinity), so no evidence is lost on the way out (review P7 finding 2)', async () => {
327:     running = await startWorldServer({ mode: 'test' })
328:     const overflow = '{"id":"o","expectedRevision":0,"type":"decide","choice":"seek-support","availableCapacity":1e400}'
329:     expect((await post('/command', overflow)).status).toBe(400)
330:     expect((await post('/test/goto', '{"stage":1e999}')).status).toBe(400)
331:     expect(running.service.current.revision).toBe(0)
332:     const evidence = await (await fetch(`${running.url}/test/evidence`)).json()
333:     expect(evidence.attempts.map((a: { kind: string; control: string | null; input: unknown; outcome: string; status: number }) =>
334:       [a.kind, a.control, a.input, a.outcome, a.status])).toEqual([
335:       ['command', null, null, 'rejected', 400],
336:       ['control', 'goto', null, 'rejected', 400],
337:     ])
338:     // The attempt log survives a JSON round trip unchanged: nothing in it was Infinity or NaN.
339:     expect(JSON.parse(JSON.stringify(running.service.attempts))).toEqual(running.service.attempts.map(a => JSON.parse(JSON.stringify(a))))
340:   })
341: 
342:   it('refuses integers beyond 2^53 and deeply nested bodies as logged attempts, never a 500 with no log (review P8 attempt)', async () => {
343:     running = await startWorldServer({ mode: 'test' })
344:     const body = (capacity: string) => `{"id":"o","expectedRevision":0,"type":"decide","choice":"seek-support","availableCapacity":${capacity}}`
345:     // Two different literals that parse to the same double must not both be accepted: the evidence could not tell them apart.
346:     expect((await post('/command', body('1000000000000000100'))).status).toBe(400)
347:     expect((await post('/command', body('1000000000000000128'))).status).toBe(400)
348:     expect((await post('/command', body('9007199254740993'))).status).toBe(400)

 succeeded in 12894ms:
nine controls (all writes in memory): [["display shows a business name the service never held", true], ["display shows a stat value the service never held", true], ["display shows a field the service does not hold", true], ["checkpoint without a display snapshot", true], ["missing checkpoint frame", true], ["blank checkpoint frame", true], ["checkpoint frame at the wrong resolution", true], ["film truncated to its header", true], ["film that is not an AVI", true]]
undecodable empty-payload AVI: (60, 60) []

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import io,struct,hashlib
from PIL import Image
b=open('receipts/L1/run.avi','rb').read(); pos=12; nav=set(); stats=set(); n=0; sizes=set(); blanks=0
while pos+8<=len(b):
 tag=b[pos:pos+4]; size=struct.unpack_from('<I',b,pos+4)[0]
 if tag==b'LIST' and b[pos+8:pos+12]==b'movi':
  p=pos+12; end=min(pos+8+size,len(b))
  while p+8<=end:
   sub=b[p:p+4]; s=struct.unpack_from('<I',b,p+4)[0]
   if sub[2:4] in (b'dc',b'db'):
    im=Image.open(io.BytesIO(b[p+8:p+8+s])).convert('RGB'); im.load(); n+=1; sizes.add(im.size)
    nav.add(hashlib.sha256(im.crop((0,0,1920,48)).tobytes()).hexdigest())
    stats.add(hashlib.sha256(im.crop((0,48,1920,80)).tobytes()).hexdigest())
    blanks+=len(im.getcolors(201) or [0]*202)<=200
   p+=8+s+(s&1)
 pos+=8+size+(size&1)
print('decoded film:',n,'frames; sizes:',sizes,'blank frames:',blanks,'nav pixel variants:',len(nav),'stats pixel variants:',len(stats))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 2664ms:
decoded film: 281 frames; sizes: {(1920, 1080)} blank frames: 0 nav pixel variants: 18 stats pixel variants: 39

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git rev-parse HEAD' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 145ms:
7814ce60843534c5238da6fa79f920c51520c13f

codex
1. **BLOCKING — invalid AU regions can corrupt state and escape the attempt log.** Input: a fresh service receives an owner’s `create-business` command with country `AU`, region `toString`, and postcode `4006`. Expected: `invalid-address/region-unknown`, unchanged state, logged rejection. Actual, reproduced: inherited-property membership accepts the region; the service commits revision 1, then throws `DataCloneError`, leaving zero attempts. `constructor` behaves similarly; `__proto__` succeeds with an object-valued time zone. See [scenario.ts:142](<D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:142>) and [world-service.ts:171](<D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:171>). Use own-property membership and add these regression cases.

2. **BLOCKING — an unaudited rendered material can pass.** Input: an audited floor retains its correct surface material but receives an unaudited `material_override`. Expected: scene audit rejection. Actual, by inspection: the audit reads only `get_surface_override_material`, ignoring the instance override that determines rendering. See [scene_audit.gd:69](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:69>). Check effective materials and add this control.

3. **BLOCKING — procedural placeholders can impersonate audited assets.** Input: add a nonempty, metre-UV procedural cube as an `ArrayMesh`, give it the unused resource path `res://assets/kit/floor_2x2.glb::forged`, and apply the floor material. Expected: placeholder rejection. Actual, by inspection: provenance is accepted from the path string; geometry is never compared with the audited asset. See [scene_audit.gd:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:59>). The existing empty-mesh control itself demonstrates path reassignment at line 169.

4. **BLOCKING — HUD snapshots can disagree with displayed text.** Input: service Reputation is `0`, but the HUD label displays `Reputation: 999`. Expected: RUL-1 rejection. Actual, by inspection: `displayed()` returns cached `_shown`, still reporting `0`; the display comparison therefore accepts that snapshot. Navigation and the service panel have the same separation. See [hud.gd:73](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/ui/hud.gd:73>) and [hud.gd:89](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/ui/hud.gd:89>). Current frames match service state, but snapshots alone do not prove what appeared onscreen.

5. **BLOCKING — schema parity does not prove every enum value is reachable.** Input: append unreachable `US` and `USD` values to the Country and Currency enums. Expected: parity tests fail. Actual: the tested AU/AUD membership assertions still pass; removing NZ/NZD also escapes them. See [schema.test.ts:66](<D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts:66>). Compare complete reachable sets with the enums, including both country paths.

6. **BLOCKING — filmed evidence does not identify the reviewed client code.** Input: evaluate the receipt against this HEAD. Expected: evidence identifies the client implementation filmed. Actual: [level-run.json:2](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/L1/level-run.json:2>) names `98ad4dd20905a049f5c1fcaae3b839fcd0862858`; Git confirms that commit lacks `home_base.gd`. The reviewed HEAD contains substantial subsequent L1 changes. This fails the exact-code evidence requirement in [BRIEF.md:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:59>). Refilm committed code with matching identities.

7. **NOTE — ACC-1a and NEG-1’s recorded cases are supported.** Input: the four declared commands. Expected: AU profile accepted with AUD/Brisbane; US address refused with a reason; missing postcode refused; second business refused. Actual: independently rechecked completion is `ACCEPTED`; the service evidence records those outcomes and fully unchanged state after all three refusals. The US reason is service-owned, not merely client-reported. See [service-evidence.json:1](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/L1/l1-home-base.service-evidence.json:1>). Extra currency, time-zone, stats, and home-base command fields are rejected by the exact key check at [scenario.ts:166](<D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:166>).

8. **NOTE — address validation establishes format, not postal correctness.** Input: `AU/QLD/0000`, or Fortitude Valley with region `NSW` and postcode `4006`. Expected for geographically valid addresses: refusal. Actual: accepted because validation checks country, recognized region, and four digits independently. See [scenario.ts:140](<D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:140>). This is consistent with the stated format policy, but broader address-validity claims are unsupported.

9. **NOTE — ACC-1b, ACC-1c, and ACC-1d have direct visual support.** Input: the saved frames and film. Expected: five labelled areas at the wide checkpoint, an opening tilt and zoom, and the named nav/header. Actual: [wide.png](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/L1/checkpoints/wide.png>) shows all five labelled areas as rooms/slab; all three PNGs show the six exact nav labels and four separate stats. Decoded film frames show the opening camera move rather than a cut. The interpolation code corroborates the film at [home_base.gd:197](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:197>); snapshots do not independently prove camera motion.

10. **NOTE — completion counts, evidence binding, and existing controls pass.** Input: the recorded run and each planted control. Expected: four actions, thirty assertions, three ordered checkpoints, and each defect rejected for its own reason. Actual: all counts and checkpoints match; all nine run controls were independently exercised using memory-only writes; seven scene controls and twelve material controls passed in Godot. The 281 film frames decode at 1920×1080 without blank frames, and the film SHA matches the receipt. Binding occurs at [check_completion.py:186](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:186>) before [run_level.py:305](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:305>) compares display snapshots. The thirty assertions themselves are state/response checks; visual acceptance still requires reviewing the film.

11. **NOTE — the film checker accepts undecodable frame payloads.** Input: an in-memory AVI declaring sixty frames with sixty empty video chunks, alongside the valid checkpoint PNGs. Expected: rejection as unusable film. Actual, reproduced: frame counts are `(60, 60)` and `check_film()` returns no problems. See [run_level.py:82](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:82>) and [run_level.py:222](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:222>). The actual saved film was independently decoded successfully.

12. **NOTE — physical UV scaling escapes the audit.** Input: scale an audited kit instance by two while retaining its mesh UVs. Expected: rejection of doubled physical texture scale. Actual, by inspection: UV edges are compared with local vertices, ignoring instance transforms. See [scene_audit.gd:106](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:106>). The existing half-scale UV-array control does reject its intended defect.

13. **NOTE — principal service tests are meaningful, but one serialization assertion cannot establish its claim.** Input: valid, refused, malformed, duplicate-business, replay, and technician-only commands. Expected: matching service outcomes. Actual: tests and independent probes cover these branches. However, [world-service.test.ts:339](<D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:339>) compares two equally JSON-transformed copies; both lose the same nonserializable data. Compare the round trip directly with the original attempts.

14. **NOTE — remaining documentation overstates or contradicts evidence.** Input: an equipment material with an emission texture. Expected under “every texture slot empty”: rejection. Actual, by inspection: only albedo, ORM, and normal slots are checked at [material_audit.gd:118](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:118>), unlike [ASSET_LOG.md:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:14>). The log also still says texture approval is pending, contradicting [HANDOFF.md:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:5>). Performance is correctly record-only; the dark dehumidifier and procedural stand-ins are disclosed. Reviewed evidence contains fictional business/test identity data and reports no spend, credentials, or publishing; those historical claims were not independently audited. No tracked files were changed.

VERDICT: BLOCKED
REVIEWED-HEAD: 7814ce60843534c5238da6fa79f920c51520c13f
tokens used
102,772
1. **BLOCKING — invalid AU regions can corrupt state and escape the attempt log.** Input: a fresh service receives an owner’s `create-business` command with country `AU`, region `toString`, and postcode `4006`. Expected: `invalid-address/region-unknown`, unchanged state, logged rejection. Actual, reproduced: inherited-property membership accepts the region; the service commits revision 1, then throws `DataCloneError`, leaving zero attempts. `constructor` behaves similarly; `__proto__` succeeds with an object-valued time zone. See [scenario.ts:142](<D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:142>) and [world-service.ts:171](<D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:171>). Use own-property membership and add these regression cases.

2. **BLOCKING — an unaudited rendered material can pass.** Input: an audited floor retains its correct surface material but receives an unaudited `material_override`. Expected: scene audit rejection. Actual, by inspection: the audit reads only `get_surface_override_material`, ignoring the instance override that determines rendering. See [scene_audit.gd:69](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:69>). Check effective materials and add this control.

3. **BLOCKING — procedural placeholders can impersonate audited assets.** Input: add a nonempty, metre-UV procedural cube as an `ArrayMesh`, give it the unused resource path `res://assets/kit/floor_2x2.glb::forged`, and apply the floor material. Expected: placeholder rejection. Actual, by inspection: provenance is accepted from the path string; geometry is never compared with the audited asset. See [scene_audit.gd:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:59>). The existing empty-mesh control itself demonstrates path reassignment at line 169.

4. **BLOCKING — HUD snapshots can disagree with displayed text.** Input: service Reputation is `0`, but the HUD label displays `Reputation: 999`. Expected: RUL-1 rejection. Actual, by inspection: `displayed()` returns cached `_shown`, still reporting `0`; the display comparison therefore accepts that snapshot. Navigation and the service panel have the same separation. See [hud.gd:73](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/ui/hud.gd:73>) and [hud.gd:89](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/ui/hud.gd:89>). Current frames match service state, but snapshots alone do not prove what appeared onscreen.

5. **BLOCKING — schema parity does not prove every enum value is reachable.** Input: append unreachable `US` and `USD` values to the Country and Currency enums. Expected: parity tests fail. Actual: the tested AU/AUD membership assertions still pass; removing NZ/NZD also escapes them. See [schema.test.ts:66](<D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts:66>). Compare complete reachable sets with the enums, including both country paths.

6. **BLOCKING — filmed evidence does not identify the reviewed client code.** Input: evaluate the receipt against this HEAD. Expected: evidence identifies the client implementation filmed. Actual: [level-run.json:2](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/L1/level-run.json:2>) names `98ad4dd20905a049f5c1fcaae3b839fcd0862858`; Git confirms that commit lacks `home_base.gd`. The reviewed HEAD contains substantial subsequent L1 changes. This fails the exact-code evidence requirement in [BRIEF.md:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:59>). Refilm committed code with matching identities.

7. **NOTE — ACC-1a and NEG-1’s recorded cases are supported.** Input: the four declared commands. Expected: AU profile accepted with AUD/Brisbane; US address refused with a reason; missing postcode refused; second business refused. Actual: independently rechecked completion is `ACCEPTED`; the service evidence records those outcomes and fully unchanged state after all three refusals. The US reason is service-owned, not merely client-reported. See [service-evidence.json:1](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/L1/l1-home-base.service-evidence.json:1>). Extra currency, time-zone, stats, and home-base command fields are rejected by the exact key check at [scenario.ts:166](<D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:166>).

8. **NOTE — address validation establishes format, not postal correctness.** Input: `AU/QLD/0000`, or Fortitude Valley with region `NSW` and postcode `4006`. Expected for geographically valid addresses: refusal. Actual: accepted because validation checks country, recognized region, and four digits independently. See [scenario.ts:140](<D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:140>). This is consistent with the stated format policy, but broader address-validity claims are unsupported.

9. **NOTE — ACC-1b, ACC-1c, and ACC-1d have direct visual support.** Input: the saved frames and film. Expected: five labelled areas at the wide checkpoint, an opening tilt and zoom, and the named nav/header. Actual: [wide.png](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/L1/checkpoints/wide.png>) shows all five labelled areas as rooms/slab; all three PNGs show the six exact nav labels and four separate stats. Decoded film frames show the opening camera move rather than a cut. The interpolation code corroborates the film at [home_base.gd:197](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:197>); snapshots do not independently prove camera motion.

10. **NOTE — completion counts, evidence binding, and existing controls pass.** Input: the recorded run and each planted control. Expected: four actions, thirty assertions, three ordered checkpoints, and each defect rejected for its own reason. Actual: all counts and checkpoints match; all nine run controls were independently exercised using memory-only writes; seven scene controls and twelve material controls passed in Godot. The 281 film frames decode at 1920×1080 without blank frames, and the film SHA matches the receipt. Binding occurs at [check_completion.py:186](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:186>) before [run_level.py:305](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:305>) compares display snapshots. The thirty assertions themselves are state/response checks; visual acceptance still requires reviewing the film.

11. **NOTE — the film checker accepts undecodable frame payloads.** Input: an in-memory AVI declaring sixty frames with sixty empty video chunks, alongside the valid checkpoint PNGs. Expected: rejection as unusable film. Actual, reproduced: frame counts are `(60, 60)` and `check_film()` returns no problems. See [run_level.py:82](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:82>) and [run_level.py:222](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:222>). The actual saved film was independently decoded successfully.

12. **NOTE — physical UV scaling escapes the audit.** Input: scale an audited kit instance by two while retaining its mesh UVs. Expected: rejection of doubled physical texture scale. Actual, by inspection: UV edges are compared with local vertices, ignoring instance transforms. See [scene_audit.gd:106](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:106>). The existing half-scale UV-array control does reject its intended defect.

13. **NOTE — principal service tests are meaningful, but one serialization assertion cannot establish its claim.** Input: valid, refused, malformed, duplicate-business, replay, and technician-only commands. Expected: matching service outcomes. Actual: tests and independent probes cover these branches. However, [world-service.test.ts:339](<D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:339>) compares two equally JSON-transformed copies; both lose the same nonserializable data. Compare the round trip directly with the original attempts.

14. **NOTE — remaining documentation overstates or contradicts evidence.** Input: an equipment material with an emission texture. Expected under “every texture slot empty”: rejection. Actual, by inspection: only albedo, ORM, and normal slots are checked at [material_audit.gd:118](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:118>), unlike [ASSET_LOG.md:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:14>). The log also still says texture approval is pending, contradicting [HANDOFF.md:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:5>). Performance is correctly record-only; the dark dehumidifier and procedural stand-ins are disclosed. Reviewed evidence contains fictional business/test identity data and reports no spend, credentials, or publishing; those historical claims were not independently audited. No tracked files were changed.

VERDICT: BLOCKED
REVIEWED-HEAD: 7814ce60843534c5238da6fa79f920c51520c13f

REVIEWED-HEAD: 7814ce60843534c5238da6fa79f920c51520c13f
