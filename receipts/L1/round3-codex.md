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
session id: 01a12b0d-6aee-7991-aeb2-cfcd38a05222
--------
user
Read docs/checks/L1-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the review prompt and repository guidance, then carry out the required checks.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/L1-REVIEW-PROMPT.md'; Get-Content -LiteralPath 'AGENTS.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 270ms:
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

You are an independent reviewer. L1 "Business profile and home base" is the first level. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit 29974287; read apps/web/src/lib/restoration-world). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders, captures input, sends commands and owns no rule.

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
Get-Content : Cannot find path 'AGENTS.md' because it does not exist.
At line:2 char:61
+ ... ocs/checks/L1-REVIEW-PROMPT.md'; Get-Content -LiteralPath 'AGENTS.md'
+                                      ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : ObjectNotFound: (AGENTS.md:String) [Get-Content], ItemNotFoundException
    + FullyQualifiedErrorId : PathNotFound,Microsoft.PowerShell.Commands.GetContentCommand
 

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Location; git rev-parse HEAD; rg --files --hidden -g SKILL.md 'C:/Users/Disaster Recovery 4/.codex/skills/code-review' 'C:/Users/Disaster Recovery 4/.agents/skills/code-review'; Get-Content -LiteralPath 'docs/checks/L1-exact-checks.md'; Get-Content -LiteralPath 'docs/LEVEL_MANIFEST.md'; Get-Content -LiteralPath 'docs/BRIEF.md'; Get-Content -LiteralPath 'docs/HANDOFF.md' -TotalCount 180" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 250ms:

95fbc62593ebe9433a42df4ef49ff4c6446af499
rg: C:/Users/Disaster Recovery 4/.agents/skills/code-review: The system cannot find the file specified. (os error 2)
C:/Users/Disaster Recovery 4/.codex/skills/code-review\SKILL.md
Path                                             
----                                             
C:\Users\Disaster Recovery 4\restoration-world-r0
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
- Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit 29974287 on top of 36e1e6d7, 1d982737 and 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 117 vitest tests and strict tsc pass, exit 0 (106 at 1d982737; rounds 1 and 2 added the region regression, enum reachability and frozen-event cases).
- Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 8 gdUnit tests pass (three new: create_business wire shape; HUD shows only service values; HUD snapshot reads the labels, not a cache).
- Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs ten controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (size and sha256 recorded in level-run.json for the current film) stays on disk and is gitignored.
- Audits: client/harness/scene_audit.gd (new): every mesh from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 7 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
- Phase 4 gate: 14/14 PASS including 6 controls (receipts/phase4/, re-run after the round 1 fixes; the receipts name the client commit they were run on).
- Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
- Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
- Cross-vendor review round 1 (receipts/L1/round1-codex.md, REVIEWED-HEAD 7814ce6): `VERDICT: BLOCKED`, six BLOCKING findings: (1) AU region membership used `in` on a plain object, so `toString`/`constructor`/`__proto__` pass as regions, the service commits revision 1 and then throws with no attempt logged (scenario.ts:142, world-service.ts:171); (2) scene audit ignores `material_override` (scene_audit.gd:69); (3) a procedural ArrayMesh given an audited resource path passes as kit (scene_audit.gd:59); (4) HUD `displayed()` returns the cached `_shown`, not the label text (hud.gd:73/89); (5) schema parity tests check AU/AUD membership, not the complete reachable sets (schema.test.ts:66); (6) level-run.json names client 98ad4dd (dirty tree at filming), not the reviewed code (BRIEF.md:59). Notes (not blocking): address check is format only; film checker does not decode frame payloads; instance scale escapes the UV check; world-service.test.ts:339 compares two JSON copies; material audit checks three texture slots while ASSET_LOG says every slot; ASSET_LOG still said texture approval pending. Round 2 follows the fixes.
- Round 1 fixes (client commit after dfafee6; service 36e1e6d7): (1) addressReason uses Object.hasOwn; regression cases for toString/constructor/__proto__/hasOwnProperty/valueOf in scenario.test.ts and world-service.test.ts (refused region-unknown, logged 400, nothing committed; they fail with the old check). (2) scene_audit.gd fails any instance with material_override or material_overlay; control: material_override on a floor. (3) scene_audit.gd loads every audited .glb from disk, hashes each surface's arrays and requires every placed surface to match one of its file's hashes; control: a BoxMesh ArrayMesh given the path floor_2x2.glb::forged and the floor material. (4) hud.gd displayed() reads the nav buttons, stat labels and the service-panel value labels back from the controls (the service panel is now a two-column grid of labels); gdUnit test test_hud_displayed_reads_the_labels_not_a_cache edits a label behind the HUD's back and expects the snapshot to follow it; 8/8 tests pass. (5) schema.test.ts compares the complete Country and Currency sets produced by the AU and NZ paths with the enums. (6) run_level.py records client_tree_clean and service_tree_clean (porcelain status, receipts and .claude/done excluded) beside the commit hashes, and receipts/L1 is re-filmed on committed code so level-run.json names the reviewed client commit with a clean tree. Notes fixed too: film frame chunks must carry JPEG images (control: sixty empty chunks); instance scale is a scene-audit finding (control: floor scaled by two); the untextured material check covers every texture slot; world-service.test.ts:339 compares with the original attempts; ASSET_LOG records the founder's texture OK. Scene audit: 55 meshes, 1,032 triangles, 10 controls caught; material audit 12 controls caught. Not re-done: receipts/L1/l1-bench.json (record-only) was recorded on the pre-round-1 player build; the Phase 4 gate re-exports the player and records its own benchmark.
- Cross-vendor review round 2 (receipts/L1/round2-codex.md, REVIEWED-HEAD eb1b569): `VERDICT: BLOCKED`, two BLOCKING findings: (1) the scene audit accepts a material by its resource path, so a ShaderMaterial that takes over the canonical floor path passes (scene_audit.gd:82); it must compare the attached material with the one on disk. (2) schema parity has no whole-set reachability test for CommandType, Choice and ServiceMode (schema.test.ts:21). Notes: film check accepts JPEG markers with no image between them; accepted events are mutable in process through service.events (scenario.ts:103); the scale check skips the World root (scene_audit.gd:149); HANDOFF counts in the first bullets were stale (now corrected). All six round 1 findings were confirmed resolved: 55 meshes, 1,032 triangles, 10 scene controls and 12 material controls caught; 4 actions, 30 assertions, 10 run controls; 281 frames decode; the film hash matches. Round 3 follows the fixes.
- Round 2 fixes (client commit after e54b929; service 29974287): (1) scene_audit.gd loads each audited material from disk past the resource cache (CACHE_MODE_IGNORE) and requires the attached material to equal it property by property, resources compared by path; control: a ShaderMaterial that takes over the floor path, caught. (2) schema.test.ts proves CommandType, Choice and ServiceMode are exactly the accepted sets (an extra enum value fails). Notes: frame chunks must hold a JPEG with a frame header and a scan, at least 1 KiB (control: bare markers, caught); the scale check includes the World root (control: root scaled by two, caught); accepted events are frozen through their address (tests assert the TypeError). Scene audit: 12 controls caught; filmed run: 11 controls.
- Founder goal set this part: growth, expansion and realism. Plan written at docs/REALISM-GROWTH-PLAN.md (draft v0.1; free lighting pass first, then L2; decisions D1 to D4 listed there). The `/spm` skill is user-invoked only, so the plan was written as ordinary work.

Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.

Founder decisions open: sending commits to the remote (unchanged from Session 4; a review binds to the exact commit, and the service branch now carries 1d982737, 36e1e6d7 and 29974287 unpushed). Next: L2 (technician claim) and L3 (workforce) both list L1 as their only prerequisite; write their exact checks and show them before building.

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
 succeeded in 175ms:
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
I’m using the code-review skill for this QA review. I’ll check the service rules, scene audits, and evidence binding in parallel, using the brief’s required test cases and verdict format.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -Encoding UTF8 -LiteralPath 'docs/HANDOFF.md' -TotalCount 70; Get-Content -Encoding UTF8 -LiteralPath 'docs/BRIEF.md'; Get-ChildItem -LiteralPath 'receipts/L1' -Recurse | Select-Object FullName,Length; Get-Content -Encoding UTF8 -LiteralPath 'client/levels/l1_home_base/home_base.gd'; Get-Content -Encoding UTF8 -LiteralPath 'client/ui/hud.gd'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 296ms:
# HANDOFF - Restoration World

## Session 5, part 2: L1 built (read this first)

Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).

L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
- Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit 29974287 on top of 36e1e6d7, 1d982737 and 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 117 vitest tests and strict tsc pass, exit 0 (106 at 1d982737; rounds 1 and 2 added the region regression, enum reachability and frozen-event cases).
- Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 8 gdUnit tests pass (three new: create_business wire shape; HUD shows only service values; HUD snapshot reads the labels, not a cache).
- Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs ten controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (size and sha256 recorded in level-run.json for the current film) stays on disk and is gitignored.
- Audits: client/harness/scene_audit.gd (new): every mesh from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 7 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
- Phase 4 gate: 14/14 PASS including 6 controls (receipts/phase4/, re-run after the round 1 fixes; the receipts name the client commit they were run on).
- Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
- Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
- Cross-vendor review round 1 (receipts/L1/round1-codex.md, REVIEWED-HEAD 7814ce6): `VERDICT: BLOCKED`, six BLOCKING findings: (1) AU region membership used `in` on a plain object, so `toString`/`constructor`/`__proto__` pass as regions, the service commits revision 1 and then throws with no attempt logged (scenario.ts:142, world-service.ts:171); (2) scene audit ignores `material_override` (scene_audit.gd:69); (3) a procedural ArrayMesh given an audited resource path passes as kit (scene_audit.gd:59); (4) HUD `displayed()` returns the cached `_shown`, not the label text (hud.gd:73/89); (5) schema parity tests check AU/AUD membership, not the complete reachable sets (schema.test.ts:66); (6) level-run.json names client 98ad4dd (dirty tree at filming), not the reviewed code (BRIEF.md:59). Notes (not blocking): address check is format only; film checker does not decode frame payloads; instance scale escapes the UV check; world-service.test.ts:339 compares two JSON copies; material audit checks three texture slots while ASSET_LOG says every slot; ASSET_LOG still said texture approval pending. Round 2 follows the fixes.
- Round 1 fixes (client commit after dfafee6; service 36e1e6d7): (1) addressReason uses Object.hasOwn; regression cases for toString/constructor/__proto__/hasOwnProperty/valueOf in scenario.test.ts and world-service.test.ts (refused region-unknown, logged 400, nothing committed; they fail with the old check). (2) scene_audit.gd fails any instance with material_override or material_overlay; control: material_override on a floor. (3) scene_audit.gd loads every audited .glb from disk, hashes each surface's arrays and requires every placed surface to match one of its file's hashes; control: a BoxMesh ArrayMesh given the path floor_2x2.glb::forged and the floor material. (4) hud.gd displayed() reads the nav buttons, stat labels and the service-panel value labels back from the controls (the service panel is now a two-column grid of labels); gdUnit test test_hud_displayed_reads_the_labels_not_a_cache edits a label behind the HUD's back and expects the snapshot to follow it; 8/8 tests pass. (5) schema.test.ts compares the complete Country and Currency sets produced by the AU and NZ paths with the enums. (6) run_level.py records client_tree_clean and service_tree_clean (porcelain status, receipts and .claude/done excluded) beside the commit hashes, and receipts/L1 is re-filmed on committed code so level-run.json names the reviewed client commit with a clean tree. Notes fixed too: film frame chunks must carry JPEG images (control: sixty empty chunks); instance scale is a scene-audit finding (control: floor scaled by two); the untextured material check covers every texture slot; world-service.test.ts:339 compares with the original attempts; ASSET_LOG records the founder's texture OK. Scene audit: 55 meshes, 1,032 triangles, 10 controls caught; material audit 12 controls caught. Not re-done: receipts/L1/l1-bench.json (record-only) was recorded on the pre-round-1 player build; the Phase 4 gate re-exports the player and records its own benchmark.
- Cross-vendor review round 2 (receipts/L1/round2-codex.md, REVIEWED-HEAD eb1b569): `VERDICT: BLOCKED`, two BLOCKING findings: (1) the scene audit accepts a material by its resource path, so a ShaderMaterial that takes over the canonical floor path passes (scene_audit.gd:82); it must compare the attached material with the one on disk. (2) schema parity has no whole-set reachability test for CommandType, Choice and ServiceMode (schema.test.ts:21). Notes: film check accepts JPEG markers with no image between them; accepted events are mutable in process through service.events (scenario.ts:103); the scale check skips the World root (scene_audit.gd:149); HANDOFF counts in the first bullets were stale (now corrected). All six round 1 findings were confirmed resolved: 55 meshes, 1,032 triangles, 10 scene controls and 12 material controls caught; 4 actions, 30 assertions, 10 run controls; 281 frames decode; the film hash matches. Round 3 follows the fixes.
- Round 2 fixes (client commit after e54b929; service 29974287): (1) scene_audit.gd loads each audited material from disk past the resource cache (CACHE_MODE_IGNORE) and requires the attached material to equal it property by property, resources compared by path; control: a ShaderMaterial that takes over the floor path, caught. (2) schema.test.ts proves CommandType, Choice and ServiceMode are exactly the accepted sets (an extra enum value fails). Notes: frame chunks must hold a JPEG with a frame header and a scan, at least 1 KiB (control: bare markers, caught); the scale check includes the World root (control: root scaled by two, caught); accepted events are frozen through their address (tests assert the TypeError). Scene audit: 12 controls caught; filmed run: 11 controls.
- Founder goal set this part: growth, expansion and realism. Plan written at docs/REALISM-GROWTH-PLAN.md (draft v0.1; free lighting pass first, then L2; decisions D1 to D4 listed there). The `/spm` skill is user-invoked only, so the plan was written as ordinary work.

Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.

Founder decisions open: sending commits to the remote (unchanged from Session 4; a review binds to the exact commit, and the service branch now carries 1d982737, 36e1e6d7 and 29974287 unpushed). Next: L2 (technician claim) and L3 (workforce) both list L1 as their only prerequisite; write their exact checks and show them before building.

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

# RESTORATION WORLD - BRIEF v1.4 (Godot 4.7 client, staged build)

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
4. Level manifest: levels 1-22 structure approved; exact checks written before each level is built.
5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
7. Engine: Godot 4.7.
8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
9. Identity: one local test identity. Real identity model not decided; levels 23-24 blocked.
10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.

## OPEN (blocking)
- Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
- Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
- Approval of listed GAP rows (gate G3). The LEVEL_MANIFEST.md v0.5 onboarding change is ratified (gate G2).

## ROUND 0 / ROUND 1 / ROUND 2 - CROSS-VENDOR REVIEW GATE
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
- Ladder: LEARNED  REMEMBERED  SIMULATED  DEMONSTRATED  VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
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
3. Identity: levels 23-24 wait for the identity ruling.
4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
6. A blocking review finding not cleared in three rounds.
7. Governance not in place (see GOVERNANCE.md): no protected action runs.

FullName                                                                                         Length  
--------                                                                                         ------  
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\checkpoints                                
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\l1-bench.json                      1124    
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\l1-home-base.record.json           20725   
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\l1-home-base.service-evidence.json 7679    
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\level-run.json                     1379    
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\round1-codex.md                    431897  
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\round2-codex.md                    866215  
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\round3-codex.md                    0       
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\run.avi                            36455988
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\checkpoints\equipment-bay.png      2147994 
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\checkpoints\office.png             1640258 
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\L1\checkpoints\wide.png               897780  
class_name RWHomeBase
extends Node3D
## L1 home base (UNI-2953). Builds the owner's home base from the audited room kit and materials, shows the state
## the service holds (and nothing else), and plays the owner camera: a wide shot that tilts and zooms to the building.
## Rules live in the service; this scene renders. The scene audit (harness/scene_audit.gd) walks build_world().

const KIT := "res://assets/kit/"
const EQUIPMENT := "res://assets/equipment/"
const MATERIALS := {
	"floor": "res://assets/materials/concrete_floor.tres",
	"wall": "res://assets/materials/beige_wall.tres",
	"equipment": "res://assets/materials/equipment_paint.tres",
}
## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
const KIND := {
	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
}
## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
## vehicle area an open slab east of the bay (x 8..14).
const AREAS := {
	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [9, 3], [11, 3], [13, 3]], "anchor": [11, 2]},
}
## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
const WALLS := [
	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
]
const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
const EQUIPMENT_PLACES := [
	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
	["dehumidifier.glb", 4.8, 5.2, 0], ["dehumidifier.glb", 5.4, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
]
## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
const VIEWS := {
	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
}
const TILT_ZOOM_S := 3.0
const VIEW_MOVE_S := 1.0
const REFRESH_S := 1.0

signal camera_arrived

var _client: RWServiceClient
var _hud: RWHud
var _cam: Camera3D
var _labels := {}
var _from: Array = []
var _to: Array = []
var _t := 0.0
var _dur := 0.0
var _moving := false


func _ready() -> void:
	add_child(build_world())
	var env := WorldEnvironment.new()
	env.environment = load("res://assets/environment/training_room_env.tres")
	add_child(env)
	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-55, 35, 0)
	sun.shadow_enabled = true
	add_child(sun)
	_cam = Camera3D.new()
	add_child(_cam)
	_cam.make_current()
	_set_pose(VIEWS["wide-start"])
	_hud = RWHud.new()
	add_child(_hud)
	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
	_client = RWServiceClient.new(url)
	add_child(_client)
	_client.state_changed.connect(_show)
	var timer := Timer.new()
	timer.wait_time = REFRESH_S
	timer.autostart = true
	timer.timeout.connect(func() -> void: _client.refresh())
	add_child(timer)
	await refresh()
	await show_view("wide", TILT_ZOOM_S)


## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
func build_world() -> Node3D:
	var world := Node3D.new()
	world.name = "World"
	for id in AREAS:
		var area := Node3D.new()
		area.name = "area_" + id  # ":" is not allowed in a node name
		var anchor: Array = AREAS[id]["anchor"]
		area.position = Vector3(anchor[0], 0, anchor[1])
		world.add_child(area)
		for cell in AREAS[id]["floors"]:
			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
		var label := Label3D.new()
		label.name = "label_" + id
		label.text = ""
		label.font_size = 64
		label.pixel_size = 0.005
		label.outline_size = 12
		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
		world.add_child(label)
	for w in WALLS:
		world.add_child(_place(w[0], w[1], w[2], w[3]))
	for p in POSTS:
		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
	for e in EQUIPMENT_PLACES:
		world.add_child(_place(e[0], e[1], e[2], e[3]))
	return world


## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
	piece.position = Vector3(x, 0, z)
	piece.rotation_degrees = Vector3(0, rot_deg, 0)
	var mat: Material = load(MATERIALS[KIND[file]])
	for mi in _meshes(piece, []):
		for i in mi.mesh.get_surface_count():
			mi.set_surface_override_material(i, mat)
	return piece


static func _meshes(node: Node, out: Array) -> Array:
	if node is MeshInstance3D:
		out.append(node)
	for child in node.get_children():
		_meshes(child, out)
	return out


## Reads the service and renders what it returned.
func refresh() -> Dictionary:
	return await _client.refresh()


func _show(state: Dictionary) -> void:
	_hud.show_state(state)
	var areas: Array = []
	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
		areas = state.homeBase.get("areas", [])
	for id in AREAS:
		var text := ""
		for a in areas:
			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
				text = String(a.get("label", ""))
		var label: Label3D = get_node_or_null("World/label_" + id)
		if label != null:
			label.text = text


## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
func displayed_state() -> Dictionary:
	var shown := _hud.displayed()
	var labels := {}
	for id in AREAS:
		var label: Label3D = get_node_or_null("World/label_" + id)
		labels[id] = label.text if label != null else ""
	shown["area_labels"] = labels
	return shown


## Moves the owner camera to a named view over `seconds`, then returns.
func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
	if not VIEWS.has(view):
		push_error("unknown camera view: " + view)
		return
	_from = [_cam.position, _target(), _cam.fov]
	_to = VIEWS[view]
	_t = 0.0
	_dur = maxf(seconds, 0.001)
	_moving = true
	await camera_arrived


## Returns once the opening tilt-and-zoom (or any camera move) has finished.
func camera_ready() -> void:
	if _moving:
		await camera_arrived


func _process(delta: float) -> void:
	if not _moving:
		return
	_t = minf(_t + delta, _dur)
	var k := smoothstep(0.0, 1.0, _t / _dur)
	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
	if _t >= _dur:
		_moving = false
		camera_arrived.emit()


func _set_pose(pose: Array) -> void:
	_cam.position = pose[0]
	_cam.look_at(pose[1])
	_cam.fov = pose[2]
	set_meta("look_target", pose[1])


func _target() -> Vector3:
	return get_meta("look_target", Vector3.ZERO)
class_name RWHud
extends CanvasLayer
## L1 HUD (UNI-2953): six-item top nav and four-stat header. BRIEF: Reputation, Business Credits, Capability and
## Industry Contribution are four separate simulation values, never combined. The HUD shows only values the service
## holds; anything the service has not provided is shown as NONE. displayed() returns exactly what is on screen so a
## checker can compare it with the service state (L1 RUL-1).

const NAV: Array[String] = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
const STATS := {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
const NONE := "-"
const THEME := preload("res://assets/theme/hud_theme.tres")

var _nav_buttons: Array[Button] = []
var _stat_labels := {}
## Value labels of the service panel, by field; displayed() reads their text, never a cache (review L1 round 1, finding 4).
var _values := {}
const FIELDS := {"business_name": "Business", "address": "Address", "currency": "Currency", "time_zone": "Time zone", "stage": "Stage", "revision": "Revision"}


func _init() -> void:
	layer = 10
	var top := PanelContainer.new()
	top.theme = THEME
	top.set_anchors_preset(Control.PRESET_TOP_WIDE)
	top.offset_bottom = 96
	add_child(top)
	var column := VBoxContainer.new()
	top.add_child(column)
	var nav := HBoxContainer.new()
	nav.add_theme_constant_override("separation", 8)
	column.add_child(nav)
	for item in NAV:
		var b := Button.new()
		b.text = item
		b.focus_mode = Control.FOCUS_NONE
		nav.add_child(b)
		_nav_buttons.append(b)
	var stats := HBoxContainer.new()
	stats.add_theme_constant_override("separation", 24)
	column.add_child(stats)
	for key in STATS:
		var l := Label.new()
		stats.add_child(l)
		_stat_labels[key] = l
	var tag := Label.new()
	tag.text = "(simulation)"
	stats.add_child(tag)
	var bottom := PanelContainer.new()
	bottom.theme = THEME
	bottom.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	bottom.offset_left = 16
	bottom.offset_top = -236
	bottom.offset_bottom = -16
	bottom.offset_right = 720
	add_child(bottom)
	var grid := GridContainer.new()
	grid.columns = 2
	grid.add_theme_constant_override("h_separation", 12)
	bottom.add_child(grid)
	for field in FIELDS:
		var key := Label.new()
		key.text = FIELDS[field] + ":"
		grid.add_child(key)
		var value := Label.new()
		grid.add_child(value)
		_values[field] = value
	var note := Label.new()
	note.text = "(simulation; source: service)"
	grid.add_child(note)
	show_state({})


## Renders the state the service returned. Nothing here is computed; missing values are shown as NONE.
func show_state(state: Dictionary) -> void:
	var business: Variant = state.get("business")
	var has := typeof(business) == TYPE_DICTIONARY
	for key in STATS:
		var text: String = NONE
		if has and typeof(business.get("stats")) == TYPE_DICTIONARY and business.stats.has(key):
			text = str(int(business.stats[key]))
		_stat_labels[key].text = "%s: %s" % [STATS[key], text]
	var address := NONE
	if has and typeof(business.get("address")) == TYPE_DICTIONARY:
		var a: Dictionary = business.address
		address = "%s, %s %s %s, %s" % [a.get("line1", ""), a.get("suburb", ""), a.get("region", ""), a.get("postcode", ""), a.get("country", "")]
	_values.business_name.text = String(business.get("name", NONE)) if has else NONE
	_values.address.text = address
	_values.currency.text = String(business.get("currency", NONE)) if has else NONE
	_values.time_zone.text = String(business.get("timeZone", NONE)) if has else NONE
	_values.stage.text = String(state.get("stage", NONE))
	_values.revision.text = str(int(state.get("revision", 0))) if state.has("revision") else NONE


## Exactly what the HUD shows right now, read back from the controls' text (not from the state that was given to show_state).
func displayed() -> Dictionary:
	var nav: Array = []
	for b in _nav_buttons:
		nav.append(b.text)
	var stats := {}
	for key in STATS:
		var text: String = _stat_labels[key].text
		var prefix: String = STATS[key] + ": "
		stats[STATS[key]] = text.substr(prefix.length()) if text.begins_with(prefix) else text
	var shown := {"nav": nav, "stats": stats}
	for field in FIELDS:
		shown[field] = _values[field].text
	return shown



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -Encoding UTF8 -LiteralPath 'receipts/L1/level-run.json'; Get-Content -Encoding UTF8 -LiteralPath 'receipts/phase4/phase4-check.txt'; Get-Content -Encoding UTF8 -LiteralPath 'client/tests/test_rw_types.gd'; Get-Content -Encoding UTF8 -LiteralPath 'client/core/rw_types.gd'; Get-Content -Encoding UTF8 -LiteralPath 'tools/run_level.py'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 215ms:
{
  "client_commit": "cd43e93b56f55ec86bb1bceb0e92a761109bedb0",
  "client_tree_clean": true,
  "service_commit": "2997428753d722a1f35592b3f266112314ffdfb6",
  "service_tree_clean": true,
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
    281,
    281
  ],
  "avi_sha256": "1ca788bbd5a07bfe279337321352f5338a64deb0aa8d7db702b252c279d8032b",
  "avi_bytes": 36455988,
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
    "film that is not an AVI": true,
    "film whose frame chunks hold no images": true,
    "film whose frame chunks hold bare JPEG markers": true
  },
  "verdict": "PASS"
}
PASS service_tests_and_typecheck
deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m10:57:53 pm[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m10:57:53 pm[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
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
 PASSED[0m[38;2;100;149;237m 3ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 41ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (8/8)[0m
[38;2;233;150;122mTotal execution time: 41ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_48/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_48/index.html[0m
[38;2;233;150;122mExit code: 0[0m
Run dispose test resources

PASS control_gdunit_reports_failure
n hook 'GdUnitHtmlTestReporter' installed.[0m
[38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
[38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 2ms[0m
  [38;2;0;206;209m[1m[4mReport:[0m
  [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
 [38;2;30;144;255m3[0m
 but was
 [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 6ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (1/1)[0m
[38;2;233;150;122mTotal execution time: 6ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_49/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_49/index.html[0m
[38;2;178;34;34mExit code: 100[0m
Run dispose test resources

PASS completion_checker_unit_tests
....................................
----------------------------------------------------------------------
Ran 36 tests in 0.210s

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
frames=13793 avg_fps=459.7 1%low=121.0 p99=6.60ms max=70.43ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json

PASS control_missing_bench_scene_refused
BENCH FAILED TO RUN 4 {
  "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
  "scene": "res://harness/does_not_exist.tscn"
}

PHASE 4 CHECK: PASS
extends GdUnitTestSuite
## Client-side unit tests. The client owns no rules, so these test wire-shape helpers only.


func test_decide_builds_exact_wire_shape() -> void:
	var c := RWTypes.decide("a1", 3, RWTypes.CHOICE_SEEK_SUPPORT)
	assert_dict(c).is_equal({"id": "a1", "expectedRevision": 3, "type": "decide", "choice": "seek-support"})


func test_reflect_and_complete_have_no_extra_keys() -> void:
	assert_array(RWTypes.reflect("r", 1).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
	assert_array(RWTypes.complete("c", 2).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])


func test_is_world_state_accepts_exact_keys_only() -> void:
	var s := {}
	for k in RWTypes.WORLD_STATE_KEYS:
		s[k] = null
	s["stage"] = RWTypes.STAGE_BRIEFING
	assert_bool(RWTypes.is_world_state(s)).is_true()
	var extra := s.duplicate()
	extra["score"] = 99
	assert_bool(RWTypes.is_world_state(extra)).is_false()
	var missing := s.duplicate()
	missing.erase("revision")
	assert_bool(RWTypes.is_world_state(missing)).is_false()
	var bad_stage := s.duplicate()
	bad_stage["stage"] = "teleported"
	assert_bool(RWTypes.is_world_state(bad_stage)).is_false()
	assert_bool(RWTypes.is_world_state("not a dict")).is_false()


func test_schema_hash_is_present() -> void:
	assert_int(RWTypes.SCHEMA_SHA256.length()).is_equal(64)


func test_service_client_does_not_accept_non_state() -> void:
	var client := auto_free(RWServiceClient.new()) as RWServiceClient
	assert_dict(client.state).is_empty()
	assert_int(client.revision()).is_equal(0)


func test_create_business_builds_exact_wire_shape() -> void:
	var address := {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"}
	var c := RWTypes.create_business("b1", 0, "Fictional Restorers Pty Ltd", address)
	assert_dict(c).is_equal({"id": "b1", "expectedRevision": 0, "type": "create-business", "name": "Fictional Restorers Pty Ltd", "address": address})


func test_hud_displayed_reads_the_labels_not_a_cache() -> void:
	var hud := auto_free(RWHud.new()) as RWHud
	hud.show_state({"stage": "briefing", "revision": 1, "business": {"name": "Fictional Restorers Pty Ltd", "currency": "AUD",
		"stats": {"reputation": 0, "businessCredits": 0, "capability": 0, "industryContribution": 0}}})
	assert_str(hud.displayed().stats["Reputation"]).is_equal("0")
	# Change what is on screen behind the HUD's back: the snapshot must follow the label, not the state it was given.
	hud._stat_labels["reputation"].text = "Reputation: 999"
	hud._values["currency"].text = "USD"
	hud._nav_buttons[0].text = "Elsewhere"
	var shown: Dictionary = hud.displayed()
	assert_str(shown.stats["Reputation"]).is_equal("999")
	assert_str(shown.currency).is_equal("USD")
	assert_str(shown.nav[0]).is_equal("Elsewhere")


func test_hud_shows_only_values_the_service_holds() -> void:
	var hud := auto_free(RWHud.new()) as RWHud
	var shown: Dictionary = hud.displayed()
	assert_array(shown.nav).is_equal(["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"])
	assert_dict(shown.stats).is_equal({"Reputation": "-", "Business Credits": "-", "Capability": "-", "Industry Contribution": "-"})
	assert_str(shown.business_name).is_equal("-")
	hud.show_state({"stage": "briefing", "revision": 1, "business": {
		"name": "Fictional Restorers Pty Ltd", "currency": "AUD", "timeZone": "Australia/Brisbane",
		"address": {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"},
		"stats": {"reputation": 0, "businessCredits": 0, "capability": 0, "industryContribution": 0}}})
	shown = hud.displayed()
	assert_str(shown.business_name).is_equal("Fictional Restorers Pty Ltd")
	assert_str(shown.address).is_equal("12 Fictional Road, Fortitude Valley QLD 4006, AU")
	assert_str(shown.currency).is_equal("AUD")
	assert_str(shown.time_zone).is_equal("Australia/Brisbane")
	assert_dict(shown.stats).is_equal({"Reputation": "0", "Business Credits": "0", "Capability": "0", "Industry Contribution": "0"})
	assert_str(shown.revision).is_equal("1")
# GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.
# Values only. Rules live in the service (scenario.ts); the client owns none.
class_name RWTypes
extends RefCounted

const SCHEMA_SHA256 := "0fd147396bcd93d3171ca776c1f51ed46c69cc16cb3f48fdbb412d51801bdda8"
const SCHEMA_VERSION := 1
const ACTOR_HEADER := "x-rw-actor"
const LOCAL_TEST_IDENTITY_ID := "local-test-identity"

const STAGE_BRIEFING := "briefing"
const STAGE_CONSEQUENCE := "consequence"
const STAGE_REFLECTED := "reflected"
const STAGE_COMPLETE := "complete"
const STAGE_ALL: Array[String] = ["briefing", "consequence", "reflected", "complete"]

const CHOICE_SEEK_SUPPORT := "seek-support"
const CHOICE_RUSH_RESPONSE := "rush-response"
const CHOICE_ALL: Array[String] = ["seek-support", "rush-response"]

const COMMANDTYPE_DECIDE := "decide"
const COMMANDTYPE_REFLECT := "reflect"
const COMMANDTYPE_COMPLETE := "complete"
const COMMANDTYPE_CREATE_BUSINESS := "create-business"
const COMMANDTYPE_ALL: Array[String] = ["decide", "reflect", "complete", "create-business"]

const RESULTCODE_INVALID_COMMAND := "invalid-command"
const RESULTCODE_ID_CONFLICT := "id-conflict"
const RESULTCODE_STALE_REVISION := "stale-revision"
const RESULTCODE_INVALID_STAGE := "invalid-stage"
const RESULTCODE_INVALID_ADDRESS := "invalid-address"
const RESULTCODE_ALL: Array[String] = ["invalid-command", "id-conflict", "stale-revision", "invalid-stage", "invalid-address"]

const SERVICECODE_PERMISSION_DENIED := "permission-denied"
const SERVICECODE_ALL: Array[String] = ["permission-denied"]

const DENIALREASON_UNKNOWN_ACTOR := "unknown-actor"
const DENIALREASON_MISSING_ROLE := "missing-role"
const DENIALREASON_ALL: Array[String] = ["unknown-actor", "missing-role"]

const ADDRESSREASON_COUNTRY_OUTSIDE_AU_NZ := "country-outside-au-nz"
const ADDRESSREASON_REGION_UNKNOWN := "region-unknown"
const ADDRESSREASON_POSTCODE_INVALID := "postcode-invalid"
const ADDRESSREASON_ALL: Array[String] = ["country-outside-au-nz", "region-unknown", "postcode-invalid"]

const CONSEQUENCEKIND_SUPPORT_REQUESTED := "support-requested"
const CONSEQUENCEKIND_WORK_STOPPED := "work-stopped"
const CONSEQUENCEKIND_ALL: Array[String] = ["support-requested", "work-stopped"]

const SERVICEMODE_LIVE := "live"
const SERVICEMODE_TEST := "test"
const SERVICEMODE_ALL: Array[String] = ["live", "test"]

const COUNTRY_AU := "AU"
const COUNTRY_NZ := "NZ"
const COUNTRY_ALL: Array[String] = ["AU", "NZ"]

const CURRENCY_AUD := "AUD"
const CURRENCY_NZD := "NZD"
const CURRENCY_ALL: Array[String] = ["AUD", "NZD"]

const AREAID_OFFICE := "office"
const AREAID_DISPATCH := "dispatch"
const AREAID_EQUIPMENT_BAY := "equipment-bay"
const AREAID_VEHICLE_AREA := "vehicle-area"
const AREAID_DRYING_STORAGE := "drying-storage"
const AREAID_ALL: Array[String] = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]

const WORLD_STATE_KEYS: Array[String] = ["schemaVersion", "scenarioVersion", "source", "role", "stage", "revision", "warehouse", "consequence", "progression", "professionalEvidence", "business", "homeBase", "history"]

static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:
	assert(CHOICE_ALL.has(choice))
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}

static func reflect(id: String, expected_revision: int) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}

static func complete(id: String, expected_revision: int) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}

## address: {"line1", "suburb", "region", "postcode", "country"}. The service decides whether it is allowed.
static func create_business(id: String, expected_revision: int, name: String, address: Dictionary) -> Dictionary:
	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_CREATE_BUSINESS, "name": name, "address": address}

## True when a state dictionary from the service has exactly the schema keys.
static func is_world_state(value: Variant) -> bool:
	if typeof(value) != TYPE_DICTIONARY:
		return false
	var keys: Array = (value as Dictionary).keys()
	if keys.size() != WORLD_STATE_KEYS.size():
		return false
	for key in WORLD_STATE_KEYS:
		if not (value as Dictionary).has(key):
			return false
	return STAGE_ALL.has(String((value as Dictionary)["stage"]))
"""Filmed level run (L1 onward): one scripted run against the ISOLATED TEST service, recorded with Godot's Movie Maker.

Unlike tools/run_harness.py (headless, Phase 4), the client runs in a window so the film and the checkpoint frames exist:
  <out>/run.avi                         Movie Maker recording of the whole run (record-keeping only; never a performance measure)
  <out>/checkpoints/<name>.png          the frame at each checkpoint, after the camera moved to the checkpoint's view
  <out>/<run>.record.json               the client's completion record (now with a "display" snapshot per checkpoint)
  <out>/<run>.service-evidence.json     the service's own attempt log, fetched by this tool
  <out>/level-run.json                  the verdict and every reason

ACCEPTED requires all of: check_completion accepts the record against the service attempt log (as in Phase 4); run.avi
exists and declares at least MIN_FRAMES frames; every checkpoint PNG exists at the run resolution and is not blank; and at
every checkpoint what the scene DISPLAYED equals what the SERVICE held (L1 RUL-1): the display snapshot is compared, field
for field, with the recorded state after that checkpoint's action, which check_completion has already bound to the
service's attempt log. Controls then prove each new check can fail: a display snapshot with a value the service never held,
a missing frame, a blank frame, a film with no frames. Each must be rejected for its own reason.

Usage: python tools/run_level.py client/harness/runs/l1-home-base.json [--service-dir D:\\ug-wt-rw-service] [--out receipts/L1]
exit 0 = ACCEPTED and every control behaved, 1 = otherwise
"""
import argparse
import copy
import hashlib
import json
import os
import shutil
import struct
import subprocess
import sys

import zlib

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))
import check_completion  # noqa: E402
import run_harness as rh  # noqa: E402

WIDTH, HEIGHT, FPS = 1920, 1080, 30
MIN_FRAMES = 60           # two seconds of film at FPS
MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
NONE = "-"
NAV = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
STATS = {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
AREAS = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]


def run_client_filmed(run_file, record, service_url, out):
    cp_dir = os.path.join(out, "checkpoints")
    shutil.rmtree(cp_dir, ignore_errors=True)
    os.makedirs(cp_dir)
    avi = os.path.join(out, "run.avi")
    if os.path.exists(avi):
        os.remove(avi)
    args = [rh.GODOT, "--path", rh.CLIENT, "--write-movie", avi, "--fixed-fps", str(FPS), "--resolution", f"{WIDTH}x{HEIGHT}", "--",
            f"--rw-run={run_file}", f"--rw-record={record}", f"--rw-test-service={service_url}", f"--rw-service={service_url}",
            f"--rw-checkpoints={cp_dir}"]
    return subprocess.run(args, capture_output=True, text=True, timeout=600), avi, cp_dir


def avi_frames(path):
    """(declared, present, jpeg): dwTotalFrames from the AVI main header, the video frame chunks actually present in the
    movi list, and how many of those carry a JPEG image: start marker, a frame header (SOF0/1/2), a scan (SOS) and the end marker,
    at least 1 KiB (Movie Maker writes MJPEG; an empty payload, or bare markers with nothing between them, is not a frame).
    None if the file is not an AVI with a main header. A header alone proves nothing: a film cut after its
    header still declares every frame, so the chunks are counted."""
    try:
        with open(path, "rb") as f:
            data = f.read()
    except OSError:
        return None
    if len(data) < 12 or data[:4] != b"RIFF" or data[8:12] != b"AVI ":
        return None
    declared, present, jpeg, pos = None, 0, 0, 12
    while pos + 8 <= len(data):
        tag, size = data[pos:pos + 4], struct.unpack("<I", data[pos + 4:pos + 8])[0]
        if tag == b"LIST":
            kind = data[pos + 8:pos + 12]
            if kind == b"hdrl" and data[pos + 12:pos + 16] == b"avih":
                declared = struct.unpack("<I", data[pos + 36:pos + 40])[0]
            if kind == b"movi":
                inner = pos + 12
                end = min(pos + 8 + size, len(data))
                while inner + 8 <= end:
                    sub, sub_size = data[inner:inner + 4], struct.unpack("<I", data[inner + 4:inner + 8])[0]
                    if sub[2:4] in (b"dc", b"db") and inner + 8 + sub_size <= len(data):
                        present += 1
                        payload = data[inner + 8:inner + 8 + sub_size]
                        if (sub_size >= 1024 and payload[:2] == b"\xff\xd8" and payload.rstrip(b"\x00")[-2:] == b"\xff\xd9"
                                and any(m in payload for m in (b"\xff\xc0", b"\xff\xc1", b"\xff\xc2")) and b"\xff\xda" in payload):
                            jpeg += 1
                    inner += 8 + sub_size + (sub_size & 1)
        pos += 8 + size + (size & 1)
    return None if declared is None else (declared, present, jpeg)


PNG_SIG = b"\x89PNG\r\n\x1a\n"
PNG_CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}  # colour type -> samples per pixel


def png_read(path):
    """(width, height, distinct colour count capped at MIN_COLOURS + 1) of an 8-bit non-interlaced PNG, read with the
    standard library only (the done gate runs this file without the user's site-packages, so no Pillow). Raises ValueError
    on anything that is not such a PNG. Counting stops as soon as more than MIN_COLOURS colours are seen."""
    with open(path, "rb") as f:
        data = f.read()
    if data[:8] != PNG_SIG:
        raise ValueError("not a PNG")
    pos, width, height, depth, ctype, interlace, idat = 8, 0, 0, 0, 0, 0, []
    while pos + 8 <= len(data):
        length, kind = struct.unpack(">I4s", data[pos:pos + 8])
        body = data[pos + 8:pos + 8 + length]
        if kind == b"IHDR":
            width, height, depth, ctype, _, _, interlace = struct.unpack(">IIBBBBB", body)
        elif kind == b"IDAT":
            idat.append(body)
        elif kind == b"IEND":
            break
        pos += 12 + length
    if depth != 8 or ctype not in PNG_CHANNELS or interlace != 0:
        raise ValueError(f"unsupported PNG (bit depth {depth}, colour type {ctype}, interlace {interlace})")
    bpp = PNG_CHANNELS[ctype]
    stride = width * bpp
    raw = zlib.decompress(b"".join(idat))
    if len(raw) != (stride + 1) * height:
        raise ValueError("PNG image data is truncated")
    prev = bytearray(stride)
    colours = set()
    for y in range(height):
        start = y * (stride + 1)
        ftype = raw[start]
        cur = bytearray(raw[start + 1:start + 1 + stride])
        if ftype == 1:
            for i in range(bpp, stride):
                cur[i] = (cur[i] + cur[i - bpp]) & 0xFF
        elif ftype == 2:
            for i in range(stride):
                cur[i] = (cur[i] + prev[i]) & 0xFF
        elif ftype == 3:
            for i in range(stride):
                cur[i] = (cur[i] + ((cur[i - bpp] if i >= bpp else 0) + prev[i]) // 2) & 0xFF
        elif ftype == 4:
            for i in range(stride):
                a = cur[i - bpp] if i >= bpp else 0
                b = prev[i]
                c = prev[i - bpp] if i >= bpp else 0
                pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
                pred = a if pa <= pb and pa <= pc else (b if pb <= pc else c)
                cur[i] = (cur[i] + pred) & 0xFF
        elif ftype != 0:
            raise ValueError(f"PNG row {y} has unknown filter type {ftype}")
        if len(colours) <= MIN_COLOURS:
            colours.update(bytes(cur[i:i + bpp]) for i in range(0, stride, bpp))
        prev = cur
    return width, height, len(colours)


def png_write_solid(path, width, height, rgb):
    """Writes a single-colour 8-bit RGB PNG (used by the controls; replaces Pillow's Image.new)."""
    def chunk(kind, body):
        return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body) & 0xFFFFFFFF)
    row = b"\x00" + bytes(rgb) * width
    png = PNG_SIG + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
    png += chunk(b"IDAT", zlib.compress(row * height)) + chunk(b"IEND", b"")
    with open(path, "wb") as f:
        f.write(png)


def png_check(path):
    """None if the frame is a real rendered frame at the run resolution; otherwise the reason."""
    if not os.path.isfile(path):
        return f"frame missing: {os.path.basename(path)}"
    try:
        width, height, colours = png_read(path)
    except (OSError, ValueError, zlib.error, struct.error) as e:
        return f"frame unreadable: {os.path.basename(path)} ({e})"
    if (width, height) != (WIDTH, HEIGHT):
        return f"frame {os.path.basename(path)} is {width}x{height}, expected {WIDTH}x{HEIGHT}"
    if colours <= MIN_COLOURS:
        return f"frame {os.path.basename(path)} is blank: {colours} distinct colours, a rendered frame has more than {MIN_COLOURS}"
    return None


def expected_display(state):
    """What the HUD and area labels must show for a service state: every value from the state, NONE where the state holds none."""
    business = state.get("business") if isinstance(state.get("business"), dict) else None
    stats = {label: (str(int(business["stats"][key])) if business and isinstance(business.get("stats"), dict) and key in business["stats"] else NONE)
             for key, label in STATS.items()}
    a = business.get("address") if business and isinstance(business.get("address"), dict) else None
    labels = {}
    areas = state.get("homeBase", {}).get("areas", []) if isinstance(state.get("homeBase"), dict) else []
    for area_id in AREAS:
        labels[area_id] = next((str(x.get("label", "")) for x in areas if isinstance(x, dict) and x.get("id") == area_id), "")
    return {
        "nav": NAV,
        "stats": stats,
        "business_name": str(business["name"]) if business else NONE,
        "address": f"{a['line1']}, {a['suburb']} {a['region']} {a['postcode']}, {a['country']}" if a else NONE,
        "currency": str(business["currency"]) if business else NONE,
        "time_zone": str(business["timeZone"]) if business else NONE,
        "stage": str(state.get("stage", NONE)),
        "revision": str(int(state["revision"])) if "revision" in state else NONE,
        "area_labels": labels,
    }


def check_display(spec, rec):
    """RUL-1: at every checkpoint the display equals the service state after that checkpoint's action."""
    problems = []
    display = rec.get("display")
    if not isinstance(display, dict):
        return ["record has no display snapshots"]
    for cp in spec.get("checkpoints", []):
        name = str(cp.get("name", ""))
        after = int(cp.get("after_action", 0))
        if name not in display:
            problems.append(f"checkpoint {name}: no display snapshot")
            continue
        want = expected_display(rec["states"][after])
        got = display[name]
        for key in want:
            if check_completion._norm(got.get(key)) != check_completion._norm(want[key]):
                problems.append(f"checkpoint {name}: display {key} = {json.dumps(got.get(key))}, service holds {json.dumps(want[key])}")
        for key in got:
            if key not in want:
                problems.append(f"checkpoint {name}: display shows {key}, which the service does not hold")
    return problems


def check_film(spec, avi, cp_dir):
    problems = []
    frames = avi_frames(avi) if os.path.isfile(avi) else None
    if frames is None:
        problems.append("run.avi missing or not an AVI with a main header")
    elif frames[0] < MIN_FRAMES:
        problems.append(f"run.avi declares {frames[0]} frames, fewer than {MIN_FRAMES}")
    elif frames[1] != frames[0]:
        problems.append(f"run.avi declares {frames[0]} frames but holds {frames[1]} frame chunks")
    elif frames[2] != frames[1]:
        problems.append(f"run.avi holds {frames[1]} frame chunks but only {frames[2]} carry a JPEG image (markers, frame header and scan)")
    for cp in spec.get("checkpoints", []):
        problem = png_check(os.path.join(cp_dir, f"{cp.get('name', '')}.png"))
        if problem:
            problems.append(problem)
    return problems


def controls(spec, rec, avi, cp_dir, tmp):
    """Each control plants one defect and must be rejected for that reason. Returns [(label, behaved)]."""
    out = []
    forged = copy.deepcopy(rec)
    first = str(spec["checkpoints"][0]["name"])
    forged["display"][first]["business_name"] = "A Name The Service Never Held"
    out.append(("display shows a business name the service never held", any("business_name" in p for p in check_display(spec, forged))))
    forged = copy.deepcopy(rec)
    forged["display"][first]["stats"]["Reputation"] = "50"
    out.append(("display shows a stat value the service never held", any("stats" in p for p in check_display(spec, forged))))
    forged = copy.deepcopy(rec)
    forged["display"][first]["bonus"] = "99"
    out.append(("display shows a field the service does not hold", any("does not hold" in p for p in check_display(spec, forged))))
    forged = copy.deepcopy(rec)
    del forged["display"][first]
    out.append(("checkpoint without a display snapshot", any("no display snapshot" in p for p in check_display(spec, forged))))

    ctl = os.path.join(tmp, "checkpoints")
    shutil.copytree(cp_dir, ctl)
    os.remove(os.path.join(ctl, f"{first}.png"))
    out.append(("missing checkpoint frame", any("frame missing" in p for p in check_film(spec, avi, ctl))))
    png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH, HEIGHT, (40, 40, 40))
    out.append(("blank checkpoint frame", any("is blank" in p for p in check_film(spec, avi, ctl))))
    png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH // 2, HEIGHT // 2, (40, 40, 40))
    out.append(("checkpoint frame at the wrong resolution", any("expected 1920x1080" in p for p in check_film(spec, avi, ctl))))
    truncated = os.path.join(tmp, "run.avi")
    with open(avi, "rb") as src, open(truncated, "wb") as dst:
        dst.write(src.read(8192))
    out.append(("film truncated to its header", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
    with open(truncated, "wb") as dst:
        dst.write(b"not a film")
    out.append(("film that is not an AVI", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
    # Declared frames with empty payloads (review L1 round 1, note 11): a complete-looking AVI that holds no images.
    movi = b"".join(b"00dc" + struct.pack("<I", 0) for _ in range(MIN_FRAMES))
    hdrl = b"avih" + struct.pack("<I", 56) + struct.pack("<IIIIII", 33333, 0, 0, 0, MIN_FRAMES, 0) + bytes(32)
    body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
    with open(truncated, "wb") as dst:
        dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
    out.append(("film whose frame chunks hold no images", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
    # Bare JPEG markers with nothing between them (review L1 round 2, note 9).
    bare = b"\xff\xd8\xff\xd9"
    movi = b"".join(b"00dc" + struct.pack("<I", len(bare)) + bare for _ in range(MIN_FRAMES))
    body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
    with open(truncated, "wb") as dst:
        dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
    out.append(("film whose frame chunks hold bare JPEG markers", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
    ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "L1"))
    ap.add_argument("run")
    a = ap.parse_args()
    a.out = os.path.abspath(os.path.expandvars(a.out))
    os.makedirs(a.out, exist_ok=True)
    run_file = os.path.abspath(a.run)
    name = os.path.splitext(os.path.basename(run_file))[0]
    with open(run_file, encoding="utf-8") as f:
        spec = json.load(f)
    summary = {"client_commit": rh.git_head(ROOT), "client_tree_clean": rh.tree_clean(ROOT),
               "service_commit": rh.git_head(a.service_dir), "service_tree_clean": rh.tree_clean(a.service_dir), "run": name,
               "film": {"fps": FPS, "resolution": f"{WIDTH}x{HEIGHT}", "note": "Movie Maker recording; record-keeping only, never a performance measure"}}

    proc, url = rh.start_service(a.service_dir, "test", 8788)
    try:
        record = os.path.join(a.out, f"{name}.record.json")
        if os.path.exists(record):
            os.remove(record)
        attempts_before = len(json.loads(rh.fetch_evidence(url))["attempts"])
        r, avi, cp_dir = run_client_filmed(run_file, record, url, a.out)
        evidence = os.path.join(a.out, f"{name}.service-evidence.json")
        with open(evidence, "wb") as f:
            f.write(rh.fetch_evidence(url))
    finally:
        rh.stop(proc)

    problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
                if os.path.exists(record) else ["no record written"])
    rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
    if not problems:
        problems += check_display(spec, rec)
    problems += check_film(spec, avi, cp_dir)
    # The film is kept on disk beside this summary, not in git (tens of MB); its hash and size bind it to this run.
    summary.update({"client_exit": r.returncode, "attempts_before": attempts_before, "problems": problems,
                    "avi_frames": avi_frames(avi) if os.path.isfile(avi) else None,
                    "avi_sha256": hashlib.sha256(open(avi, "rb").read()).hexdigest() if os.path.isfile(avi) else None,
                    "avi_bytes": os.path.getsize(avi) if os.path.isfile(avi) else None,
                    "checkpoints": {str(c.get("name")): os.path.join("checkpoints", f"{c.get('name')}.png") for c in spec.get("checkpoints", [])}})
    accepted = not problems
    print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
    if r.returncode != 0:
        print("client output (tail):", (r.stdout + r.stderr)[-1500:])

    ok_controls = True
    if accepted:
        tmp = os.path.join(a.out, "control")
        shutil.rmtree(tmp, ignore_errors=True)
        os.makedirs(tmp)
        results = controls(spec, rec, avi, cp_dir, tmp)
        summary["controls"] = {label: behaved for label, behaved in results}
        for label, behaved in results:
            print(("PASS control: " if behaved else "FAIL control: ") + label)
            ok_controls &= behaved
        shutil.rmtree(tmp, ignore_errors=True)
    summary["verdict"] = "PASS" if accepted and ok_controls else "FAIL"
    with open(os.path.join(a.out, "level-run.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=2)
    print("LEVEL RUN:", summary["verdict"])
    return 0 if summary["verdict"] == "PASS" else 1


if __name__ == "__main__":
    sys.exit(main())

codex
All three checkpoint images show the required nav labels and four stats. The wide view also shows all five labelled areas. I’m checking the film for continuous camera movement and testing whether the audits can reject forged resources.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import struct,json,io,hashlib
from pathlib import Path
from PIL import Image,ImageDraw
p=Path('receipts/L1/run.avi'); data=p.read_bytes(); payloads=[]; pos=12
while pos+8<=len(data):
 tag,size=data[pos:pos+4],struct.unpack('<I',data[pos+4:pos+8])[0]
 if tag==b'LIST' and data[pos+8:pos+12]==b'movi':
  inner=pos+12; end=min(pos+8+size,len(data))
  while inner+8<=end:
   sub,n=data[inner:inner+4],struct.unpack('<I',data[inner+4:inner+8])[0]
   if sub[2:4] in (b'dc',b'db'): payloads.append(data[inner+8:inner+8+n])
   inner+=8+n+(n&1)
 pos+=8+size+(size&1)
sizes={}; bad=[]
for i,b in enumerate(payloads):
 try:
  im=Image.open(io.BytesIO(b)); im.load(); sizes[str(im.size)]=sizes.get(str(im.size),0)+1
 except Exception as e: bad.append([i,str(e)])
indices=[0,5,15,30,45,60,75,90,110,140,180,260]
sheet=Image.new('RGB',(1920,1140),(10,10,10)); draw=ImageDraw.Draw(sheet)
for k,i in enumerate(indices):
 im=Image.open(io.BytesIO(payloads[i])); im.thumbnail((480,270)); x=(k%4)*480;y=(k//4)*380
 sheet.paste(im,(x,y+28)); draw.text((x+10,y+8),f'frame {i} / {i/30:.2f}s',fill='white')
buf=io.BytesIO();sheet.save(buf,format='JPEG',quality=88)
import base64
print(json.dumps({'frames':len(payloads),'sizes':sizes,'bad':bad,'sha256':hashlib.sha256(data).hexdigest(),'image':base64.b64encode(buf.getvalue()).decode()}))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 1867ms:
{"frames": 281, "sizes": {"(1920, 1080)": 281}, "bad": [], "sha256": "1ca788bbd5a07bfe279337321352f5338a64deb0aa8d7db702b252c279d8032b", "image": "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X0bRRyrsF33PnL/hkzTf+h3vP/AJf/iqP+GTNN/6He8/8Al/+Kr6Noo5V2C77nzl/wAMmab/ANDvef8AgEv/AMVR/wAMmab/ANDvef8AgEv/AMVX0bRRyrsF33PnL/hkzTf+h3vP/AJf/iqltv2UdMgvYZ28a3jiORX2/Y1GcHOM7q+iKKEkugXfcKKKKYBRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFNmkMUSgEbnPp0AqDzpP71efVzGFObg1ex20sDOpFSvuWaKredJ/epI7tjcTQA5KxhicdCW4/kaz/tWH8rNP7On3Raoqt5sn979KPOk/vUf2rD+Vh/Z0+6LNFZw1Mpr9tp3DGZHZuOgAJH8jWjXXhsSq6bStY5a9B0Wk2FFFFdJgFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRTZpDFEoBG5z6dAKg86T+9Xn1cxhTm4NXsdtLAzqRUr7lmiq3nSf3qSO7Y3E0AOSsYYnHQluP5Gs/wC1Yfys0/s6fdFqiq3myf3v0o86T+9R/asP5WH9nT7os0VnDUymv22ncMZkdm46AAkfyNaNdeGxKrptK1jlr0HRaTYUUUV0mAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFRzzMhSJGKnG44/SovOl/wCejfnXmVMzjCTio3sehTy9yipXtcs0VW86X/no3502K7leS4jEhIjCA+xOT/ID86j+1V/L+Jf9mv8AmLdFVvOl/wCejfnR50v/AD0b86P7VX8v4h/Zr/mLNFZh1SRfEVppyy5Mqu0gPOAFJH6itOuzC4lV02laxyYjD+xaV73Ciiiuo5wooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigApflEZdmCgED6mkqC8kxJHCP4eW+p/+tXJjcQ6NO8d2dWEoKrOz2JfNi/56foaPNi/56foaq0V5P8AaVby+49H6hSLXmxf89P0NKzxAKfNB3DI4NZl/ciz02a5xkovyj1PQfrVpkMYSInJjRUJ9wADR/aVby+4PqFIsebF/wA9P0NHmxf89P0NVaKP7SreX3B9QpFoSQmRUMyqWYKMgjJPanVympagD4q0yyjJIiuEeTB75GB+X866xhtcj0NehgMTOtzc/kcWMoQpJcglFFFeicIUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUoBZgB1PFJShtis+5QwHy5OOazrVFTg5voXSg5zUV1ILiOR7okMm1flHzjtTfJb+9H/32KhdZVgJjEbuBwpbGfxpLf7Q8ZNwkUTZ4CvuyK+UlJyd2fSJJKyJ/Jb+8n/fYqpp9peL9tubtURp5gEXzFPyKMDofc1Z2f7afnTYY5FtFErxiRmZyofOMngfkBSGSeS395P8AvsUeS395P++xTdn+2n51V1B76GxeTT7eG6nAO2J5dgP40AZ+maVqjeLl1S7WNAWddvmKdq7SB0PvXSVyWjv4wvruBte0zT9OEVwWxa3fmBk28Ekgc5J4+lUDdXasVNzMcHH3zXfhMX9XTTV7nDicN7azTsd5RXBfa7r/AJ+Zv++zR9rueQLmY/8AAzXZ/asf5Tl+oP8AmO9orgvtl1/z8zf99muw0m5N1pEMjHLAbW+orow2NjXk42sY18K6S5r3LtFFFdpyhRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUoBZgB1PFJShtis+5QwHy5OOazrVFTg5voXSg5zUV1ILiOR7okMm1flHzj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tVJ7pYbWSfbvEfBAPvV2dcqDXmPjPRdfm8RT3Wm609vC6KyW4yMnGDz7kV81jYctaSPews70Ys9Et5luLWOdQQHGcHtUlcr8PL26vPBEa3zu91bzSQSeZ94EHIz+BFdVXIzpTugo70V5x8S9H1TUdQtHtLvUIoPIZStlcPCwfPUlSM8H9KyrVfZQc7N26Lc0hDnko3t6no9FeN/AW48SzXPjNfElxfykajEbUXTswRDFyEyeBuByB3r2StpKzsZxd1cCMjBrldWI/tqY4HUD9BXVEZGM4+lB03T5/wB7NY20jt1Z4wSa6MLh3Xk4p2sYYisqUbtHDg84yKOM845ruP7I0r/oGWn/AH6X/Cj+yNK/6Btp/wB+lrt/suX8xx/2hHscRn0xSZHTj1ruP7I0r/oG2n/fpf8ACj+ydK/6Btp/36X/AAo/suX8wf2hH+UyfDN1kzWhI/56KP0P9K6Kq8NhY20vmW9nBC+MbkjCnH4VYr08PSdKmoSd7HBWqKpNySCiiitzIKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKADA9KMD0oooAMD0FGB6CiigAwPSjA9BRRQAYHpRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABgelGB6UUUAGB6CjA9BRRQAYHpRgegoooAMD0ooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigBNq/3R+VG1f7q/lS0UAJtX+6v5UbV/uj8qWigBNq/3R+VG1f7q/lS0UAJtUdFH5UtFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAjKGXBrMutCtryVZJ7i4LKMDawH9K1KKynQp1HeUbs0hWnBWi7GZZaHbWCyC1nnXzW3vkqcnGM9PQCrP2I/8AP1N/47/hVqio+qUf5UV9Zq/zMrCzIIP2mU/UL/hVW70SC9ZGnuLg7em0gf0rToo+qUf5UP6zV/mZkWPh6y06aeW0kmSScqZWypLYGBnj3q79jP8Az9Tf+O/4Vaoo+qUf5UH1mr/MyqLMgg/apj+C/wCFWQAAAKWirp0adN3grETqzmrSdwooorUzCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAoqpf6rpelRpJqmpWdijnCNczLGGPoNxGaof8Jh4R/6GrRP/A6L/wCKp2bJckt2bVFYv/CYeEf+hq0T/wADov8A4qj/AITDwj/0NWif+B0X/wAVRyvsHPHubVFYv/CYeEf+hq0T/wADov8A4qj/AITDwj/0NWif+B0X/wAVRyvsHPHubVFYv/CYeEf+hq0T/wADov8A4qj/AITDwj/0NWif+B0X/wAVRyvsHPHubVFYv/CYeEf+hq0T/wADov8A4qj/AITDwj/0NWif+B0X/wAVRyvsHPHubVFYv/CYeEf+hq0T/wADov8A4qj/AITDwj/0NWif+B0X/wAVRyvsHPHubVFYv/CYeEf+hq0T/wADov8A4qj/AITDwj/0NWif+B0X/wAVRyvsHPHubVFYv/CYeEf+hq0T/wADov8A4qj/AITDwj/0NWif+B0X/wAVRyvsHPHubVFYv/CYeEf+hq0T/wADov8A4qj/AITDwj/0NWif+B0X/wAVRyvsHPHubVFYv/CYeEf+hq0T/wADov8A4qj/AITDwj/0NWif+B0X/wAVRyvsHPHubVFYv/CYeEf+hq0T/wADov8A4qj/AITDwj/0NWif+B0X/wAVRyvsHPHubVFVLDVdL1WN5NL1KzvkQ4draZZAp9DtJxVukUnfYKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKqX+q6XpUaSapqVnYo5wjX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1R/w018b/wDodv8Aym2n/wAao+tQ7MPq8j9DqK/PH/hpr43/APQ7f+U20/8AjVH/AA018b/+h2/8ptp/8ao+tQ7MPq8j9DqK/PH/AIaa+N//AEO3/lNtP/jVH/DTXxv/AOh2/wDKbaf/ABqj61Dsw+ryP0Oor88f+Gmvjf8A9Dt/5TbT/wCNUf8ADTXxv/6Hb/ym2n/xqj61Dsw+ryP0Oor88f8Ahpr43/8AQ7f+U20/+NUf8NNfG/8A6Hb/AMptp/8AGqPrUOzD6vI/Q6ivzx/4aa+N/wD0O3/lNtP/AI1R/wANNfG//odv/Kbaf/GqPrUOzD6vI/Q6ivzx/wCGmvjf/wBDt/5TbT/41R/w018b/wDodv8Aym2n/wAao+tQ7MPq8jyWiiiuA7QooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACtZvDmoR+BYvFkrW8enz30mnwBpR5ksscaSSbU67VWWLJP/AD0XGecZNez/AA/+KFt4Z+Heg6VJ4nvLOfT5vFFwLdfNZIpLnRoreycAArkz+coP8G5i20NkgHjFFfSmi/E3wNZaN8Pv7Q8YteyaV4p8PatOtxDdPNZRwpO2oMV8sRAea8Z/dbnlAVnLPnbn6T8ZdDu/D+j2vjrWbrXbaLRLVtS06eOST7XfReIlmIYsNrSf2apQOTgJ+73D7tAHz3XWad8NfGep6LpesW+kxRadqq3b2d3eXkFrFKtrs89i8rqFVfMQZbAJOBkggdR8WvGmmeKF0GD+1NN1qSzmuZJrnTVv1JhkaPZEZb53kyPLchFXy0Mh27izY7WT4t+CdZ8GWdlppj8M6h9o1OOK31xDq9jY27wackMexLYfIRaFV+WUqY2Miv5u5QDwkaBqb+LIvDcC2tzqE06W0S2t3FPHJI5AULKjGMjJAyGwO54NWtP8G+JtU8Fat4usdKkk0TSdv2y9LoioWkjjAUMQXIaaIEICV8xScAg10upax4Wi+JWu6/4fa2htoNL22qQQmCO4vHgjt5ZIUIBjXzZJp0XA2qijAxgZPhLWtO0zwd48sL66MU2qaHHZ2Uexm82YanYzlcgEL+7gkbJwPlxnJAIBRh8Ha5N4PHif/iWw6cxkEZuNTtoZpfLxv8uF5BI+MgfKpyeBmna94I8T+GdLt9Q1rTlt4J2EYKXEUrROUDiOVUYtC5VgdkgVsZ44Nd3YeIPCUHwxbQtY1rw/qdvY2Wo2kVomjyi9muXZ2tbiC5aP5YhI0bkFomKq6tG3GerT4k+EbLxxrXiDTfFFp5vibxG2v4uLO626Sv2S9QQylArq5e/2iSAuY/KEi5IC0AfPNFdX8StS0vWPifqepaPq1xqtrMIW+2XAO+WTyUEh3GONnAcOA7oruAGYBmNcpQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAVrN4c1CPwLF4sla3j0+e+k0+ANKPMlljjSSTanXaqyxZJ/wCei4zzjJr2f4f/ABQtvDPw70HSpPE95Zz6fN4ouBbr5rJFJc6NFb2TgAFcmfzlB/g3MW2hskA8Yor6U0X4m+BrLRvh9/aHjFr2TSvFPh7Vp1uIbp5rKOFJ21BivliIDzXjP7rc8oCs5Z87c/SfjLod34f0e18dazda7bRaJatqWnTxySfa76LxEsxDFhtaT+zVKBycBP3e4fdoA+foYZri5jt7eJ5ZZGCJGilmdicAADqSe1dbN8LvG1vq8OnS6XaiSWKabzhqNs1vGsJxL5k4k8uIoSoZXZSpZQQCwz6D4k+KGj/8LK+H+vTX+m6+PD+s/wBpXM2nRX5LwCeF1hMl/I0hOInIjAEaGQ4LFmwXXizwXN4avfC0/iPRRearp95aS61pemT2tjApurK5t1khEKuZP9DlR5FjZiJY8s+wkAHks3hjXbfxovhOawZNYa5S0W2Lr80jkBQHztIOQQ2dpBBzjmrGmeCvEus+GbrX9O09JbG2ErOxuYkkcRIHlMcTMHlEaMrOUVtqnLYHNdTrXibRLn4larr+n3vmw6doNvplhK6FGvJYrKHTxMoPKnhpxnBGznBpvha90LR/hVq+oR+MtPh8TXMVxYW+nXUd2Ta2ske2YxFIWjMs6kxDc6hUL55ZSgBzNr4I8T3vg+XxPbacr6bGrybjcRLK6IQHkSEt5jopYBnVSq85IwcGveCPE/hnS7fUNa05beCdhGClxFK0TlA4jlVGLQuVYHZIFbGeODXf2Pifwnp/hnTrl/EcE17oXh3WPDSWEVvPnUGunvBHcxs0YURgXxYiQo48kfLyMdOnxJ8I2XjjWvEGm+KLTzfE3iNtfxcWd1t0lfsl6ghlKBXVy9/tEkBcx+UJFyQFoA+eaK6v4lalpesfE/U9S0fVrjVbWYQt9suAd8snkoJDuMcbOA4cB3RXcAMwDMa5SgAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigArWbw5qEfgWLxZK1vHp899Jp8AaUeZLLHGkkm1Ou1VliyT/wA9FxnnGTXs/wAP/ihbeGfh3oOlSeJ7yzn0+bxRcC3XzWSKS50aK3snAAK5M/nKD/BuYttDZIB4xRX0povxN8DWWjfD7+0PGLXsmleKfD2rTrcQ3TzWUcKTtqDFfLEQHmvGf3W55QFZyz525+k/GXQ7vw/o9r461m6122i0S1bUtOnjkk+130XiJZiGLDa0n9mqUDk4Cfu9w+7QB4BbW8l3ew2sTRLJM6xqZpViQEnA3OxCqOeSSAOpIrr2+FXjJXsgIdFkjvYriaG4i12wkg2QBTKzyrMUQDeo+YjJOBkg1vfF3xjYeK4dDtYdZ0rVbi0lunkvbGPUCFikMYjjaS9keU7fLdvLUBE3naWLNixa+M9Gg+IN5p+la3pdlodlojaFpV7q2mPd20gV1kaV4drMvnSedL80b4MoUpjJAB5wNA1N/FkXhuBbW51CadLaJbW7injkkcgKFlRjGRkgZDYHc8GrmmeCvEus+GbrX9O09JbG2ErOxuYkkcRIHlMcTMHlEaMrOUVtqnLYHNdHqWseFoviVruv+H2tobaDS9tqkEJgjuLx4I7eWSFCAY182SadFwNqoowMYEnha90LR/hVq+oR+MtPh8TXMVxYW+nXUd2Ta2ske2YxFIWjMs6kxDc6hUL55ZSgBy8Pg7XJvB48T/8AEth05jIIzcanbQzS+Xjf5cLyCR8ZA+VTk8DNO17wR4n8M6Xb6hrWnLbwTsIwUuIpWicoHEcqoxaFyrA7JArYzxwa7uw8QeEoPhi2haxrXh/U7exstRtIrRNHlF7Ncuzta3EFy0fyxCRo3ILRMVV1aNuM9WnxJ8I2XjjWvEGm+KLTzfE3iNtfxcWd1t0lfsl6ghlKBXVy9/tEkBcx+UJFyQFoA+eaK6v4lalpesfE/U9S0fVrjVbWYQt9suAd8snkoJDuMcbOA4cB3RXcAMwDMa5SgAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigArWbw5qEfgWLxZK1vHp899Jp8AaUeZLLHGkkm1Ou1VliyT/AM9FxnnGTXs/w/8AihbeGfh3oOlSeJ7yzn0+bxRcC3XzWSKS50aK3snAAK5M/nKD/BuYttDZIB4xRX0povxN8DWWjfD7+0PGLXsmleKfD2rTrcQ3TzWUcKTtqDFfLEQHmvGf3W55QFZyz525+k/GXQ7vw/o9r461m6122i0S1bUtOnjkk+130XiJZiGLDa0n9mqUDk4Cfu9w+7QB4FZ2d3qOo2+n2FvLc3VxIsMMESlnkdjhVUDqSSABXTP8NPGKaxFpv2Cyd5IpZ/tEWpWslqiRcSF7hZDFHtJUMGcEFlz94Z7zxn8SLC88a+CdTh8RWd3caJqj3z6po8F9JJDF5sLRqG1CRnZk8p3EYAjUucFtzY0NQ8ceBZPCF18PLPUNBsLa+tL/ADq+lWV6llDNNc6fOgZJVac5GmhWIUhfPAUFVoA8dm8Ma7b+NF8JzWDJrDXKWi2xdfmkcgKA+dpByCGztIIOcc1b0/wL4n1TwxL4gsdPikso45pQGu4UmlSFd0rxws4kkVFyWZFIUBiSNpx02teJtEufiVquv6fe+bDp2g2+mWEroUa8lisodPEyg8qeGnGcEbOcGpfBWteF/DvgrVbtvEcUd1qOi3um3mlSWTNdtM6yLA1rcCMrFCd8fmgyKWVZVIYMooA5K18EeJ73wfL4nttOV9NjV5NxuIlldEIDyJCW8x0UsAzqpVeckYODXvBHifwzpdvqGtactvBOwjBS4ilaJygcRyqjFoXKsDskCtjPHBrv7HxP4T0/wzp1y/iOCa90Lw7rHhpLCK3nzqDXT3gjuY2aMKIwL4sRIUceSPl5GOnT4k+EbLxxrXiDTfFFp5vibxG2v4uLO626Sv2S9QQylArq5e/2iSAuY/KEi5IC0AfPNFdX8StS0vWPifqepaPq1xqtrMIW+2XAO+WTyUEh3GONnAcOA7oruAGYBmNcpQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUV9BeGtKn8Sa1cWz3FxLdT37wxl7p0HXjJzx1611x+FWuhuLVymwSeZ/aeFxgHqX9/wAcHHSvVjlbkk+dK55Us1UW48jdj5Por6wi+FesvfzWU8MttcRWhvPLlvnJZAwXA2sfmJIwKiuPhhr1raz3M+nXSRQRmWVjfH5FAU8/P1wy8dTmq/sl/wDPxE/2sv5GfKlFe7LZxf8ACUzWpmuzAtuJAn2h+uceua7+4+EetwWqz7GkD5KKl++WUIr7hkjj5sepKsO1JZVLrNIbzWPSDfX7z5Kor6vb4V68qhjZzY2liTqBAAHU5L4I6HI45HrXN+KPDFz4esZ0vFure5EBmTF278ZI7MR1BGPah5S7NqaYLNo3S5HqfOlFfSvhrwi3iCzxbXMn2hII5Nkt1KplLMqAAg4B3OOpA5rYj+F2ty2kdytnP5ciCVCb9huQ8Bh8/Oew6mn/AGTLrNC/taPSDPlKivqfUfhxqml2FxfXlvKlvBt3yDUCfvHAGN+c98dQK5PSNLGoeJLzT/Pum/fxwwhrmQBS3vn1NL+yZaWmtf8AK41m0bN8j0/zseCUV9Z3Hwm12DVHsxbyzbcfvo75yjAgn5csCeAeMdjUZ+FXiDGRYTlchQ39o8EnOB9/rweOtP8Asl/8/EL+1l/z7Z8oUV9BeLdBn8P2NxFMbq3u4xG3F07jDYIOdxByDWzpfgyTVbNp7R5jiVYFV7uQF3KlsZzgYCkkkgcUv7JldrmXT8R/2tGyfK+v4W/zPmSivrBfhT4gYqPsMoJO3DamAVOM8/vOOo6+o9aYvwu11nI+w3AAGdx1A4I/2fn+b14p/wBlP/n4hf2sv+fbPlKivqDV/Ad5okQmv45hD5giEkd8zAsVD7eGznaQT6ZHrWB4T0RtdHkG5uDKZZvnkuZAFRAWJ4OThVPQEml/ZMrpc61/Qf8Aa0bN8j0t+J8/UV9Yv8J/EIlKR2M0o52smoH5segLg++CM1E3ww1pVJ+yyFhtIjXUSXYNuwwAfkHY3PtT/sl/8/EL+1l/Iz5Tor6xX4Va20ZZreRMAHadQYk5OABhzzk4x1rL1rwNfaCinVbe5g3O0Y23rPhlAJB2ucH5h1oWUNuymgebxSu4M+YqK9FOo6hk/wCn3X/f1v8AGj+0dQ/5/wC6/wC/rf41wexXf8P+Cej7SXb8f+AedUV6L/aOof8AP/df9/W/xo/tHUP+f+6/7+t/jR7Fd/w/4Ie0l2/H/gHnVFei/wBo6h/z/wB1/wB/W/xo/tHUP+f+6/7+t/jR7Fd/w/4Ie0l2/H/gHnVFei/2jqH/AD/3X/f1v8aP7R1D/n/uv+/rf40exXf8P+CHtJdvx/4B51RXov8AaOof8/8Adf8Af1v8aP7R1D/n/uv+/rf40exXf8P+CHtJdvx/4B51RXov9o6h/wA/91/39b/Gj+0dQ/5/7r/v63+NHsV3/D/gh7SXb8f+AedUV6L/AGjqH/P/AHX/AH9b/Gj+0dQ/5/7r/v63+NHsV3/D/gh7SXb8f+AedUV6L/aOof8AP/df9/W/xo/tHUP+f+6/7+t/jR7Fd/w/4Ie0l2/H/gHnVFei/wBo6h/z/wB1/wB/W/xo/tHUP+f+6/7+t/jR7Fd/w/4Ie0l2/H/gHnVFei/2jqH/AD/3X/f1v8aP7R1D/n/uv+/rf40exXf8P+CHtJdvx/4B51RXov8AaOof8/8Adf8Af1v8aP7R1D/n/uv+/rf40exXf8P+CHtJdvx/4B51RXov9o6h/wA/91/39b/Gj+0dQ/5/7r/v63+NHsV3/D/gh7SXb8f+AedUV6L/AGjqH/P/AHX/AH9b/Gj+0dQ/5/7r/v63+NHsV3/D/gh7SXb8f+AedUV6L/aOof8AP/df9/W/xo/tHUP+f+6/7+t/jR7Fd/w/4Ie0l2/H/gHnVFei/wBo6h/z/wB1/wB/W/xo/tHUP+f+6/7+t/jR7Fd/w/4Ie0l2/H/gHnVFei/2jqH/AD/3X/f1v8aP7R1D/n/uv+/rf40exXf8P+CHtJdvx/4B51RXov8AaOof8/8Adf8Af1v8aP7R1D/n/uv+/rf40exXf8P+CHtJdvx/4B51RXov9o6h/wA/91/39b/GrGn6lqK6xaEahdgidOfOb+8PemqCbtf8P+CJ1ZJXt+P/AADzKivoLw1pU/iTWri2e4uJbqe/eGMvdOg68ZOeOvWuuPwq10NxauU2CTzP7TwuMA9S/v8Ajg46V2RytySfOlc4ZZqotx5G7HyfRX1hF8K9Ze/msp4Zba4itDeeXLfOSyBguBtY/MSRgVFcfDDXrW1nuZ9OukigjMsrG+PyKAp5+frhl46nNV/ZL/5+In+1l/Iz5Uor3ZbOL/hKZrUzXZgW3EgT7Q/XOPXNd/cfCPW4LVZ9jSB8lFS/fLKEV9wyRx82PUlWHaksql1mkN5rHpBvr958lUV9Xt8K9eVQxs5sbSxJ1AgADqcl8EdDkccj1rm/FHhi58PWM6Xi3VvciAzJi7d+MkdmI6gjHtQ8pdm1NMFm0bpcj1PnSivpXw14RbxBZ4trmT7QkEcmyW6lUylmVAAQcA7nHUgc1sR/C7W5bSO5Wzn8uRBKhN+w3IeAw+fnPYdTT/smXWaF/a0ekGfKVFfU+o/DjVNLsLi+vLeVLeDbvkGoE/eOAMb85746gVyekaWNQ8SXmn+fdN+/jhhDXMgClvfPqaX9ky0tNa/5XGs2jZvken+djwSivrO4+E2uwao9mLeWbbj99HfOUYEE/LlgTwDxjsajPwq8QYyLCcrkKG/tHgk5wPv9eDx1p/2S/wDn4hf2sv8An2z5Qor6C8W6DP4fsbiKY3VvdxiNuLp3GGwQc7iDkGtnS/Bkmq2bT2jzHEqwKr3cgLuVLYznAwFJJJA4pf2TK7XMun4j/taNk+V9fwt/mfMlFfWC/CnxAxUfYZQSduG1MAqcZ5/ecdR19R60xfhdrrOR9huAAM7jqBwR/s/P83rxT/sp/wDPxC/tZf8APtnylRX1Bq/gO80SITX8cwh8wRCSO+ZgWKh9vDZztIJ9Mj1rA8J6I2ujyDc3BlMs3zyXMgCogLE8HJwqnoCTS/smV0uda/oP+1o2b5Hpb8T5+or6xf4T+IRKUjsZpRztZNQPzY9AXB98EZqJvhhrSqT9lkLDaRGuokuwbdhgA/IOxufan/ZL/wCfiF/ay/kZ8p0V9Yr8KtbaMs1vImADtOoMScnAAw55ycY61l614GvtBRTqtvcwbnaMbb1nwygEg7XOD8w60LKG3ZTQPN4pXcGfMVFeinUdQyf9Puv+/rf40f2jqH/P/df9/W/xrg9iu/4f8E9H2ku34/8AAPOqK9F/tHUP+f8Auv8Av63+NH9o6h/z/wB1/wB/W/xo9iu/4f8ABD2ku34/8A86or0X+0dQ/wCf+6/7+t/jR/aOof8AP/df9/W/xo9iu/4f8EPaS7fj/wAA86or0X+0dQ/5/wC6/wC/rf40f2jqH/P/AHX/AH9b/Gj2K7/h/wAEPaS7fj/wDzqivRf7R1D/AJ/7r/v63+NH9o6h/wA/91/39b/Gj2K7/h/wQ9pLt+P/AADzqivRf7R1D/n/ALr/AL+t/jR/aOof8/8Adf8Af1v8aPYrv+H/AAQ9pLt+P/APOqK9F/tHUP8An/uv+/rf40f2jqH/AD/3X/f1v8aPYrv+H/BD2ku34/8AAPOqK9F/tHUP+f8Auv8Av63+NH9o6h/z/wB1/wB/W/xo9iu/4f8ABD2ku34/8A86or0X+0dQ/wCf+6/7+t/jR/aOof8AP/df9/W/xo9iu/4f8EPaS7fj/wAA86or0X+0dQ/5/wC6/wC/rf40f2jqH/P/AHX/AH9b/Gj2K7/h/wAEPaS7fj/wDzqivRf7R1D/AJ/7r/v63+NH9o6h/wA/91/39b/Gj2K7/h/wQ9pLt+P/AADzqivRf7R1D/n/ALr/AL+t/jR/aOof8/8Adf8Af1v8aPYrv+H/AAQ9pLt+P/APOqK9F/tHUP8An/uv+/rf40f2jqH/AD/3X/f1v8aPYrv+H/BD2ku34/8AAPOqK9F/tHUP+f8Auv8Av63+NH9o6h/z/wB1/wB/W/xo9iu/4f8ABD2ku34/8A86or0X+0dQ/wCf+6/7+t/jR/aOof8AP/df9/W/xo9iu/4f8EPaS7fj/wAA86or0X+0dQ/5/wC6/wC/rf40f2jqH/P/AHX/AH9b/Gj2K7/h/wAEPaS7fj/wDzqivRf7R1D/AJ/7r/v63+NH9o6h/wA/91/39b/Gj2K7/h/wQ9pLt+P/AADzqivRf7R1D/n/ALr/AL+t/jVjT9S1FdYtCNQuwROnPnN/eHvTVBN2v+H/AAROrJK9vx/4B5lRX0F4a0qfxJrVxbPcXEt1PfvDGXunQdeMnPHXrXXH4Va6G4tXKbBJ5n9p4XGAepf3/HBx0rsjlbkk+dK5wyzVRbjyN2Pk+ivrCL4V6y9/NZTwy21xFaG88uW+clkDBcDax+YkjAqK4+GGvWtrPcz6ddJFBGZZWN8fkUBTz8/XDLx1Oar+yX/z8RP9rL+RnypRXuy2cX/CUzWpmuzAtuJAn2h+uceua7+4+EetwWqz7GkD5KKl++WUIr7hkjj5sepKsO1JZVLrNIbzWPSDfX7z5Kor6vb4V68qhjZzY2liTqBAAHU5L4I6HI45HrXN+KPDFz4esZ0vFure5EBmTF278ZI7MR1BGPah5S7NqaYLNo3S5HqfOlFfSvhrwi3iCzxbXMn2hII5Nkt1KplLMqAAg4B3OOpA5rYj+F2ty2kdytnP5ciCVCb9huQ8Bh8/Oew6mn/ZMus0L+1o9IM+UqK+p9R+HGqaXYXF9eW8qW8G3fINQJ+8cAY35z3x1Ark9I0sah4kvNP8+6b9/HDCGuZAFLe+fU0v7Jlpaa1/yuNZtGzfI9P87HglFfWdx8Jtdg1R7MW8s23H76O+cowIJ+XLAngHjHY1GfhV4gxkWE5XIUN/aPBJzgff68HjrT/sl/8APxC/tZf8+2fKFFfQXi3QZ/D9jcRTG6t7uMRtxdO4w2CDncQcg1s6X4Mk1Wzae0eY4lWBVe7kBdypbGc4GApJJIHFL+yZXa5l0/Ef9rRsnyvr+Fv8z5kor6wX4U+IGKj7DKCTtw2pgFTjPP7zjqOvqPWmL8LtdZyPsNwABncdQOCP9n5/m9eKf9lP/n4hf2sv+fbPlKivqDV/Ad5okQmv45hD5giEkd8zAsVD7eGznaQT6ZHrWB4T0RtdHkG5uDKZZvnkuZAFRAWJ4OThVPQEml/ZMrpc61/Qf9rRs3yPS34nz9RX1i/wn8QiUpHYzSjnayagfmx6AuD74IzUTfDDWlUn7LIWG0iNdRJdg27DAB+Qdjc+1P8Asl/8/EL+1l/Iz5Tor6xX4Va20ZZreRMAHadQYk5OABhzzk4x1rL1rwNfaCinVbe5g3O0Y23rPhlAJB2ucH5h1oWUNuymgebxSu4M+YqK9FOo6hk/6fdf9/W/xo/tHUP+f+6/7+t/jXB7Fd/w/wCCej7SXb8f+AedUV6L/aOof8/91/39b/Gj+0dQ/wCf+6/7+t/jR7Fd/wAP+CHtJdvx/wCAedUV6L/aOof8/wDdf9/W/wAaP7R1D/n/ALr/AL+t/jR7Fd/w/wCCHtJdvx/4B51RXov9o6h/z/3X/f1v8aP7R1D/AJ/7r/v63+NHsV3/AA/4Ie0l2/H/AIB51RXov9o6h/z/AN1/39b/ABo/tHUP+f8Auv8Av63+NHsV3/D/AIIe0l2/H/gHnVFei/2jqH/P/df9/W/xo/tHUP8An/uv+/rf40exXf8AD/gh7SXb8f8AgHnVFei/2jqH/P8A3X/f1v8AGj+0dQ/5/wC6/wC/rf40exXf8P8Agh7SXb8f+AedUV6L/aOof8/91/39b/Gj+0dQ/wCf+6/7+t/jR7Fd/wAP+CHtJdvx/wCAedUV6L/aOof8/wDdf9/W/wAaP7R1D/n/ALr/AL+t/jR7Fd/w/wCCHtJdvx/4B51RXov9o6h/z/3X/f1v8aP7R1D/AJ/7r/v63+NHsV3/AA/4Ie0l2/H/AIB51RXov9o6h/z/AN1/39b/ABo/tHUP+f8Auv8Av63+NHsV3/D/AIIe0l2/H/gHnVFei/2jqH/P/df9/W/xo/tHUP8An/uv+/rf40exXf8AD/gh7SXb8f8AgHnVFei/2jqH/P8A3X/f1v8AGj+0dQ/5/wC6/wC/rf40exXf8P8Agh7SXb8f+AedUV6L/aOof8/91/39b/Gj+0dQ/wCf+6/7+t/jR7Fd/wAP+CHtJdvx/wCAedUV6L/aOof8/wDdf9/W/wAaP7R1D/n/ALr/AL+t/jR7Fd/w/wCCHtJdvx/4B51RXov9o6h/z/3X/f1v8aP7R1D/AJ/7r/v63+NHsV3/AA/4Ie0l2/H/AIB51RXov9o6h/z/AN1/39b/ABo/tHUP+f8Auv8Av63+NHsV3/D/AIIe0l2/H/gHnVFei/2jqH/P/df9/W/xqxp+paiusWhGoXYInTnzm/vD3pqgm7X/AA/4InVkle34/wDAPMqK+gvDWlT+JNauLZ7i4lup794Yy906Drxk5469a64/CrXQ3Fq5TYJPM/tPC4wD1L+/44OOldkcrcknzpXOGWaqLceRux8n0V9YRfCvWXv5rKeGW2uIrQ3nly3zksgYLgbWPzEkYFRXHww161tZ7mfTrpIoIzLKxvj8igKefn64ZeOpzVf2S/8An4if7WX8jPlSivdls4v+EpmtTNdmBbcSBPtD9c49c139x8I9bgtVn2NIHyUVL98soRX3DJHHzY9SVYdqSyqXWaQ3msekG+v3nyVRX1e3wr15VDGzmxtLEnUCAAOpyXwR0ORxyPWub8UeGLnw9YzpeLdW9yIDMmLt34yR2YjqCMe1Dyl2bU0wWbRulyPU+dKK+lfDXhFvEFni2uZPtCQRybJbqVTKWZUABBwDucdSBzWxH8LtbltI7lbOfy5EEqE37Dch4DD5+c9h1NP+yZdZoX9rR6QZ8pUV9T6j8ONU0uwuL68t5Ut4Nu+QagT944AxvznvjqBXJ6RpY1DxJeaf59037+OGENcyAKW98+ppf2TLS01r/lcazaNm+R6f52PBKK+s7j4Ta7Bqj2Yt5ZtuP30d85RgQT8uWBPAPGOxqM/CrxBjIsJyuQob+0eCTnA+/wBeDx1p/wBkv/n4hf2sv+fbPlCivoLxboM/h+xuIpjdW93GI24uncYbBBzuIOQa2dL8GSarZtPaPMcSrAqvdyAu5UtjOcDAUkkkDil/ZMrtcy6fiP8AtaNk+V9fwt/mfMlFfWC/CnxAxUfYZQSduG1MAqcZ5/ecdR19R60xfhdrrOR9huAAM7jqBwR/s/P83rxT/sp/8/EL+1l/z7Z8pUV9Qav4DvNEiE1/HMIfMEQkjvmYFiofbw2c7SCfTI9awPCeiNro8g3NwZTLN88lzIAqICxPBycKp6Ak0v7JldLnWv6D/taNm+R6W/E+fqK+sX+E/iESlI7GaUc7WTUD82PQFwffBGaib4Ya0qk/ZZCw2kRrqJLsG3YYAPyDsbn2p/2S/wDn4hf2sv5GfKdFfWK/CrW2jLNbyJgA7TqDEnJwAMOecnGOtZeteBr7QUU6rb3MG52jG29Z8MoBIO1zg/MOtCyht2U0DzeKV3BnzFRXop1HUMn/AE+6/wC/rf40f2jqH/P/AHX/AH9b/GuD2K7/AIf8E9H2ku34/wDAPOqK9F/tHUP+f+6/7+t/jR/aOof8/wDdf9/W/wAaPYrv+H/BD2ku34/8A86or0X+0dQ/5/7r/v63+NH9o6h/z/3X/f1v8aPYrv8Ah/wQ9pLt+P8AwDzqivRf7R1D/n/uv+/rf40f2jqH/P8A3X/f1v8AGj2K7/h/wQ9pLt+P/APOqK9F/tHUP+f+6/7+t/jR/aOof8/91/39b/Gj2K7/AIf8EPaS7fj/AMA86or0X+0dQ/5/7r/v63+NH9o6h/z/AN1/39b/ABo9iu/4f8EPaS7fj/wDzqivRf7R1D/n/uv+/rf40f2jqH/P/df9/W/xo9iu/wCH/BD2ku34/wDAPOqK9F/tHUP+f+6/7+t/jR/aOof8/wDdf9/W/wAaPYrv+H/BD2ku34/8A86or0X+0dQ/5/7r/v63+NH9o6h/z/3X/f1v8aPYrv8Ah/wQ9pLt+P8AwDzqivRf7R1D/n/uv+/rf40f2jqH/P8A3X/f1v8AGj2K7/h/wQ9pLt+P/APOqK9F/tHUP+f+6/7+t/jR/aOof8/91/39b/Gj2K7/AIf8EPaS7fj/AMA86or0X+0dQ/5/7r/v63+NH9o6h/z/AN1/39b/ABo9iu/4f8EPaS7fj/wDzqivRf7R1D/n/uv+/rf40f2jqH/P/df9/W/xo9iu/wCH/BD2ku34/wDAPOqK9F/tHUP+f+6/7+t/jR/aOof8/wDdf9/W/wAaPYrv+H/BD2ku34/8A86or0X+0dQ/5/7r/v63+NH9o6h/z/3X/f1v8aPYrv8Ah/wQ9pLt+P8AwDzqivRf7R1D/n/uv+/rf40f2jqH/P8A3X/f1v8AGj2K7/h/wQ9pLt+P/APOqK9F/tHUP+f+6/7+t/jR/aOof8/91/39b/Gj2K7/AIf8EPaS7fj/AMA86or0X+0dQ/5/7r/v63+NWNP1LUV1i0I1C7BE6c+c394e9NUE3a/4f8ETqySvb8f+AdPo6eKI4NQvdF0SW+t11B4zJCSXEh5wFHzHjHIHerq6x49Yx248O6mAY2kRCJQNgAJIzxjGP0rCXUvGWiale2+lSatZx/apZDHHC20sTtJII64AH047mpZ/FfxAnJDT6iiFFTy0tcLgADGNvfAz69813/Wa8Pdi9EcP1bDz96S1fmbi6v8AEExC5XQNTxIpiUhpdzqQGIA6lcEH05qlqHjDxfY7U1XTr6DzVJC3DyrvUgZ4PUYA/Ks5vFPxCebzXvtWZ/7xt/YAfw9MAce2etZt5c+KdQkV70anM6hlDtCwbDElhkDJBycjpyaPreI7/gH1TDdvx/4JqaJea7r3iuT+x9Kjurtrc/uFfb8i8k5JFbMGuePpRmDQtT4JQYMwyc4Kj1PsK4/S5fEmiX/27SodQtbjYU8xLdidp6jlT6D8q028S+P2iaM3mrbWUK2LcgkDOMnbk9T+ZNJYmutmN4XDvdfib51r4hOpDeHdYZXO0hhNhiCRj3x8w/OqF5f+Ldd0tVGjTXf2qHCGN2mkCFtoO3JKgtkDIAJzjNUF8UfEFXRxe6uWQBVLW5YgBtwHK/3uaq22reMrNbcWr6nEbcgxMluQy4YsBu25IBJIB45PrQ8VXas2CwmHTul+J0tmvjy102FoPCt4AECjYHWQgMFBKjn72McdcYrOn8d+ILdxDc280TRgKEeaQbR1A68fSqbeJfHz7d91qrAY4a2yDg5GRt5IwME+g9KybtdfvppJbu21CVpX8x8wMAz9NxAGM+/WmsXiF1/ATwmGbvb8TsrLxp4zvdBmt7K1eeyu51haATFmuJBghVU/MxGVJ29MjNUtNi8ZLrFzLb+F7wzXAW4CtG6bQFJBBPqFOPUjisXTNQ8W6KqjSxqFtskMyFbYko5XaWUlTtJHBx1wM9BWpL4y+Isrk/a9SjQhQY0tcIcDHI285756nrUvE1207/gUsNh0mrb+Zvzat8R4rQ3b6RqLxsvmsVnkYjOBlgDkHoOeaxJvHniKxuXgnt7i2mRsOjzSKVYevPXn9arweK/iBDfQ3TXGqTvC4kQTwM4DAgq3TqCqn8PTIODNb63cDE1pqDjdu2mF8bsAZxjGcAc96r63iO/4E/U8N2/H/gnR3d74q8TaG08Wh3V3BKwQ3EQeY5UqAD1x1AGfwrWivvH9lfyafb+G7+KcOiOIDIAWyNuSvGckY56muVsNS8YaVbR2+nPqltFG5kVEhbAYjBP3e44q4fFHxAYjN3qnGcf6N0ywb+50yq8ewHSl9ar3vcf1XD2tZfebQ1zxwLqKGTRb2B5huVriSSJSNpbcWYgAbUY5J6KfSpItY+IFwkaw+H9Ulj4MbKZSmG6FT0wccHvXNSa14xkS1UpfA20ssyN9mY7nkUI5YEYIKqq4xjA6cmnDxB46CRoLnVQkahFQW52gDGBjbg9APoAOlP63iO/4C+p4bt+P/BOlutV8fyaJHNd+HbyS0gZiA4djGSOSw6gYQcnjAFZ+mx+NtFhRYPDF/wCYZPORkjcOhbBH3eR94YrMh8R+PYEdIrrVVV2Z2H2ckEsSzdV6Ek5HQ96d/wAJN8QPm/03V8sdxPkHJOMZzt64GM9ccdOKX1qve9x/VcPa1l95q3vxE8YWe+wv4ruDCeU8MssikLuJwQf9rJ9zTtP8WeMdS8y802xu7gh1SSaKeQkEnjJBz1PX/a965K6HiG9dnuoNRkLhQ+YWG/b93IA5IycE1a0y/wDFejQPFpcd/ah23lktjuBxg4JXjIx+Qo+tV+/4IX1TDdvx/wCCdU+seP4fLD+HtUiEwwrN5yq4JHfpjpSz3/j26ifz/Dt7OiOVDMXkBYnb8vXdkjGR6Vz0fiPx7EXKXmrjeNrZgJyOT3X3PPvT38UfEGRlaS91dyqhButycKCTj7vTJOR375p/W8R3/APqmG7L7zGu9B1uwszd3+lXdrDkfPPGUzknGM9eQf8AJrOrfvtT8X6nZy22o/2lcxyurt5kDEkgADnHoF/75HpWT/Zupf8AQNvf+/D/AOFcvK+x188e5Woqz/Zupf8AQNvf+/D/AOFH9m6l/wBA29/78P8A4Ucr7Bzx7lairP8AZupf9A29/wC/D/4Uf2bqX/QNvf8Avw/+FHK+wc8e5Woqz/Zupf8AQNvf+/D/AOFH9m6l/wBA29/78P8A4Ucr7Bzx7lairP8AZupf9A29/wC/D/4Uf2bqX/QNvf8Avw/+FHK+wc8e5Woqz/Zupf8AQNvf+/D/AOFH9m6l/wBA29/78P8A4Ucr7Bzx7lairP8AZupf9A29/wC/D/4Uf2bqX/QNvf8Avw/+FHK+wc8e5Woqz/Zupf8AQNvf+/D/AOFH9m6l/wBA29/78P8A4Ucr7Bzx7lairP8AZupf9A29/wC/D/4Uf2bqX/QNvf8Avw/+FHK+wc8e5Woqz/Zupf8AQNvf+/D/AOFH9m6l/wBA29/78P8A4Ucr7Bzx7lairP8AZupf9A29/wC/D/4Uf2bqX/QNvf8Avw/+FHK+wc8e5Woqz/Zupf8AQNvf+/D/AOFH9m6l/wBA29/78P8A4Ucr7Bzx7lairP8AZupf9A29/wC/D/4Uf2bqX/QNvf8Avw/+FHK+wc8e5Woqz/Zupf8AQNvf+/D/AOFH9m6l/wBA29/78P8A4Ucr7Bzx7lairP8AZupf9A29/wC/D/4Uf2bqX/QNvf8Avw/+FHK+wc8e5Woqz/Zupf8AQNvf+/D/AOFH9m6l/wBA29/78P8A4Ucr7Bzx7lairP8AZupf9A29/wC/D/4Uf2bqX/QNvf8Avw/+FHK+wc8e5WqxYf8AIWtP+u6f+hCl/s3Uv+gbe/8Afh/8Ks6fpmptrFoo029JM6f8sH/vD2pwi+ZaEznHlep02jp4ojg1C90XRJb63XUHjMkJJcSHnAUfMeMcgd6urrHj1jHbjw7qYBjaREIlA2AAkjPGMY/SsJdS8ZaJqV7b6VJq1nH9qlkMccLbSxO0kgjrgAfTjualn8V/ECckNPqKIUVPLS1wuAAMY298DPr3zXT9Zrw92L0RzfVsPP3pLV+ZuLq/xBMQuV0DU8SKYlIaXc6kBiAOpXBB9Oapah4w8X2O1NV06+g81SQtw8q71IGeD1GAPyrObxT8Qnm8177Vmf8AvG39gB/D0wBx7Z61m3lz4p1CRXvRqczqGUO0LBsMSWGQMkHJyOnJo+t4jv8AgH1TDdvx/wCCamiXmu694rk/sfSo7q7a3P7hX2/IvJOSRWzBrnj6UZg0LU+CUGDMMnOCo9T7CuP0uXxJol/9u0qHULW42FPMS3Ynaeo5U+g/KtNvEvj9omjN5q21lCti3IJAzjJ25PU/mTSWJrrZjeFw73X4m+da+ITqQ3h3WGVztIYTYYgkY98fMPzqheX/AIt13S1UaNNd/aocIY3aaQIW2g7ckqC2QMgAnOM1QXxR8QVdHF7q5ZAFUtbliAG3Acr/AHuaq22reMrNbcWr6nEbcgxMluQy4YsBu25IBJIB45PrQ8VXas2CwmHTul+J0tmvjy102FoPCt4AECjYHWQgMFBKjn72McdcYrOn8d+ILdxDc280TRgKEeaQbR1A68fSqbeJfHz7d91qrAY4a2yDg5GRt5IwME+g9KybtdfvppJbu21CVpX8x8wMAz9NxAGM+/WmsXiF1/ATwmGbvb8TsrLxp4zvdBmt7K1eeyu51haATFmuJBghVU/MxGVJ29MjNUtNi8ZLrFzLb+F7wzXAW4CtG6bQFJBBPqFOPUjisXTNQ8W6KqjSxqFtskMyFbYko5XaWUlTtJHBx1wM9BWpL4y+Isrk/a9SjQhQY0tcIcDHI285756nrUvE1207/gUsNh0mrb+Zvzat8R4rQ3b6RqLxsvmsVnkYjOBlgDkHoOeaxJvHniKxuXgnt7i2mRsOjzSKVYevPXn9arweK/iBDfQ3TXGqTvC4kQTwM4DAgq3TqCqn8PTIODNb63cDE1pqDjdu2mF8bsAZxjGcAc96r63iO/4E/U8N2/H/AIJ0d3e+KvE2htPFod1dwSsENxEHmOVKgA9cdQBn8K1or7x/ZX8mn2/hu/inDojiAyAFsjbkrxnJGOeprlbDUvGGlW0dvpz6pbRRuZFRIWwGIwT93uOKuHxR8QGIzd6pxnH+jdMsG/udMqvHsB0pfWq973H9Vw9rWX3m0Nc8cC6ihk0W9geYbla4kkiUjaW3FmIAG1GOSein0qSLWPiBcJGsPh/VJY+DGymUphuhU9MHHB71zUmteMZEtVKXwNtLLMjfZmO55FCOWBGCCqquMYwOnJpw8QeOgkaC51UJGoRUFudoAxgY24PQD6ADpT+t4jv+AvqeG7fj/wAE6W61Xx/Jokc134dvJLSBmIDh2MZI5LDqBhByeMAVn6bH420WFFg8MX/mGTzkZI3DoWwR93kfeGKzIfEfj2BHSK61VVdmdh9nJBLEs3VehJOR0Penf8JN8QPm/wBN1fLHcT5ByTjGc7euBjPXHHTil9ar3vcf1XD2tZfeat78RPGFnvsL+K7gwnlPDLLIpC7icEH/AGsn3NO0/wAWeMdS8y802xu7gh1SSaKeQkEnjJBz1PX/AGveuSuh4hvXZ7qDUZC4UPmFhv2/dyAOSMnBNWtMv/FejQPFpcd/ah23lktjuBxg4JXjIx+Qo+tV+/4IX1TDdvx/4J1T6x4/h8sP4e1SITDCs3nKrgkd+mOlLPf+PbqJ/P8ADt7OiOVDMXkBYnb8vXdkjGR6Vz0fiPx7EXKXmrjeNrZgJyOT3X3PPvT38UfEGRlaS91dyqhButycKCTj7vTJOR375p/W8R3/AAD6phuy+8xrvQdbsLM3d/pV3aw5HzzxlM5JxjPXkH/JrOrfvtT8X6nZy22o/wBpXMcrq7eZAxJIAA5x6Bf++R6Vk/2bqX/QNvf+/D/4Vy8r7HXzx7lairP9m6l/0Db3/vw/+FH9m6l/0Db3/vw/+FHK+wc8e5Woqz/Zupf9A29/78P/AIUf2bqX/QNvf+/D/wCFHK+wc8e5Woqz/Zupf9A29/78P/hR/Zupf9A29/78P/hRyvsHPHuVqKs/2bqX/QNvf+/D/wCFH9m6l/0Db3/vw/8AhRyvsHPHuVqKs/2bqX/QNvf+/D/4Uf2bqX/QNvf+/D/4Ucr7Bzx7lairP9m6l/0Db3/vw/8AhR/Zupf9A29/78P/AIUcr7Bzx7lairP9m6l/0Db3/vw/+FH9m6l/0Db3/vw/+FHK+wc8e5Woqz/Zupf9A29/78P/AIUf2bqX/QNvf+/D/wCFHK+wc8e5Woqz/Zupf9A29/78P/hR/Zupf9A29/78P/hRyvsHPHuVqKs/2bqX/QNvf+/D/wCFH9m6l/0Db3/vw/8AhRyvsHPHuVqKs/2bqX/QNvf+/D/4Uf2bqX/QNvf+/D/4Ucr7Bzx7lairP9m6l/0Db3/vw/8AhR/Zupf9A29/78P/AIUcr7Bzx7lairP9m6l/0Db3/vw/+FH9m6l/0Db3/vw/+FHK+wc8e5Woqz/Zupf9A29/78P/AIUf2bqX/QNvf+/D/wCFHK+wc8e5Woqz/Zupf9A29/78P/hR/Zupf9A29/78P/hRyvsHPHuVqKs/2bqX/QNvf+/D/wCFH9m6l/0Db3/vw/8AhRyvsHPHuVqsWH/IWtP+u6f+hCl/s3Uv+gbe/wDfh/8ACrOn6ZqbaxaKNNvSTOn/ACwf+8PanCL5loTOceV6nTaOniiODUL3RdElvrddQeMyQklxIecBR8x4xyB3q6usePWMduPDupgGNpEQiUDYACSM8Yxj9Kwl1LxlompXtvpUmrWcf2qWQxxwttLE7SSCOuAB9OO5qWfxX8QJyQ0+oohRU8tLXC4AAxjb3wM+vfNdP1mvD3YvRHN9Ww8/ektX5m4ur/EExC5XQNTxIpiUhpdzqQGIA6lcEH05qlqHjDxfY7U1XTr6DzVJC3DyrvUgZ4PUYA/Ks5vFPxCebzXvtWZ/7xt/YAfw9MAce2etZt5c+KdQkV70anM6hlDtCwbDElhkDJBycjpyaPreI7/gH1TDdvx/4JqaJea7r3iuT+x9Kjurtrc/uFfb8i8k5JFbMGuePpRmDQtT4JQYMwyc4Kj1PsK4/S5fEmiX/wBu0qHULW42FPMS3Ynaeo5U+g/KtNvEvj9omjN5q21lCti3IJAzjJ25PU/mTSWJrrZjeFw73X4m+da+ITqQ3h3WGVztIYTYYgkY98fMPzqheX/i3XdLVRo0139qhwhjdppAhbaDtySoLZAyACc4zVBfFHxBV0cXurlkAVS1uWIAbcByv97mqttq3jKzW3Fq+pxG3IMTJbkMuGLAbtuSASSAeOT60PFV2rNgsJh07pfidLZr48tdNhaDwreABAo2B1kIDBQSo5+9jHHXGKzp/HfiC3cQ3NvNE0YChHmkG0dQOvH0qm3iXx8+3fdaqwGOGtsg4ORkbeSMDBPoPSsm7XX76aSW7ttQlaV/MfMDAM/TcQBjPv1prF4hdfwE8Jhm72/E7Ky8aeM73QZreytXnsrudYWgExZriQYIVVPzMRlSdvTIzVLTYvGS6xcy2/he8M1wFuArRum0BSQQT6hTj1I4rF0zUPFuiqo0sahbbJDMhW2JKOV2llJU7SRwcdcDPQVqS+MviLK5P2vUo0IUGNLXCHAxyNvOe+ep61LxNdtO/wCBSw2HSatv5m/Nq3xHitDdvpGovGy+axWeRiM4GWAOQeg55rEm8eeIrG5eCe3uLaZGw6PNIpVh689ef1qvB4r+IEN9DdNcapO8LiRBPAzgMCCrdOoKqfw9Mg4M1vrdwMTWmoON27aYXxuwBnGMZwBz3qvreI7/AIE/U8N2/H/gnR3d74q8TaG08Wh3V3BKwQ3EQeY5UqAD1x1AGfwrWivvH9lfyafb+G7+KcOiOIDIAWyNuSvGckY56muVsNS8YaVbR2+nPqltFG5kVEhbAYjBP3e44q4fFHxAYjN3qnGcf6N0ywb+50yq8ewHSl9ar3vcf1XD2tZfebQ1zxwLqKGTRb2B5huVriSSJSNpbcWYgAbUY5J6KfSpItY+IFwkaw+H9Ulj4MbKZSmG6FT0wccHvXNSa14xkS1UpfA20ssyN9mY7nkUI5YEYIKqq4xjA6cmnDxB46CRoLnVQkahFQW52gDGBjbg9APoAOlP63iO/wCAvqeG7fj/AME6W61Xx/Jokc134dvJLSBmIDh2MZI5LDqBhByeMAVn6bH420WFFg8MX/mGTzkZI3DoWwR93kfeGKzIfEfj2BHSK61VVdmdh9nJBLEs3VehJOR0Penf8JN8QPm/03V8sdxPkHJOMZzt64GM9ccdOKX1qve9x/VcPa1l95q3vxE8YWe+wv4ruDCeU8MssikLuJwQf9rJ9zTtP8WeMdS8y802xu7gh1SSaKeQkEnjJBz1PX/a965K6HiG9dnuoNRkLhQ+YWG/b93IA5IycE1a0y/8V6NA8Wlx39qHbeWS2O4HGDgleMjH5Cj61X7/AIIX1TDdvx/4J1T6x4/h8sP4e1SITDCs3nKrgkd+mOlLPf8Aj26ifz/Dt7OiOVDMXkBYnb8vXdkjGR6Vz0fiPx7EXKXmrjeNrZgJyOT3X3PPvT38UfEGRlaS91dyqhButycKCTj7vTJOR375p/W8R3/APqmG7L7zGu9B1uwszd3+lXdrDkfPPGUzknGM9eQf8ms6t++1PxfqdnLbaj/aVzHK6u3mQMSSAAOcegX/AL5HpWT/AGbqX/QNvf8Avw/+FcvK+x188e5Woqz/AGbqX/QNvf8Avw/+FH9m6l/0Db3/AL8P/hRyvsHPHuVqKs/2bqX/AEDb3/vw/wDhR/Zupf8AQNvf+/D/AOFHK+wc8e5Woqz/AGbqX/QNvf8Avw/+FH9m6l/0Db3/AL8P/hRyvsHPHuVqKs/2bqX/AEDb3/vw/wDhR/Zupf8AQNvf+/D/AOFHK+wc8e5Woqz/AGbqX/QNvf8Avw/+FH9m6l/0Db3/AL8P/hRyvsHPHuVqKs/2bqX/AEDb3/vw/wDhR/Zupf8AQNvf+/D/AOFHK+wc8e5Woqz/AGbqX/QNvf8Avw/+FH9m6l/0Db3/AL8P/hRyvsHPHuVqKs/2bqX/AEDb3/vw/wDhR/Zupf8AQNvf+/D/AOFHK+wc8e5Woqz/AGbqX/QNvf8Avw/+FH9m6l/0Db3/AL8P/hRyvsHPHuVqKs/2bqX/AEDb3/vw/wDhR/Zupf8AQNvf+/D/AOFHK+wc8e5Woqz/AGbqX/QNvf8Avw/+FH9m6l/0Db3/AL8P/hRyvsHPHuVqKs/2bqX/AEDb3/vw/wDhR/Zupf8AQNvf+/D/AOFHK+wc8e5Woqz/AGbqX/QNvf8Avw/+FH9m6l/0Db3/AL8P/hRyvsHPHuVqKs/2bqX/AEDb3/vw/wDhR/Zupf8AQNvf+/D/AOFHK+wc8e5Woqz/AGbqX/QNvf8Avw/+FH9m6l/0Db3/AL8P/hRyvsHPHuVqKs/2bqX/AEDb3/vw/wDhR/Zupf8AQNvf+/D/AOFHK+wc8e5WqxYf8ha0/wCu6f8AoQpf7N1L/oG3v/fh/wDCrOn6ZqbaxaKNNvSTOn/LB/7w9qcIvmWhM5x5XqdNo6eKI4NQvdF0SW+t11B4zJCSXEh5wFHzHjHIHerq6x49Yx248O6mAY2kRCJQNgAJIzxjGP0rCXUvGWiale2+lSatZx/apZDHHC20sTtJII64AH047mpZ/FfxAnJDT6iiFFTy0tcLgADGNvfAz69810/Wa8Pdi9Ec31bDz96S1fmbi6v8QTELldA1PEimJSGl3OpAYgDqVwQfTmqWoeMPF9jtTVdOvoPNUkLcPKu9SBng9RgD8qzm8U/EJ5vNe+1Zn/vG39gB/D0wBx7Z61m3lz4p1CRXvRqczqGUO0LBsMSWGQMkHJyOnJo+t4jv+AfVMN2/H/gmpol5ruveK5P7H0qO6u2tz+4V9vyLyTkkVswa54+lGYNC1PglBgzDJzgqPU+wrj9Ll8SaJf8A27SodQtbjYU8xLdidp6jlT6D8q028S+P2iaM3mrbWUK2LcgkDOMnbk9T+ZNJYmutmN4XDvdfib51r4hOpDeHdYZXO0hhNhiCRj3x8w/OqF5f+Ldd0tVGjTXf2qHCGN2mkCFtoO3JKgtkDIAJzjNUF8UfEFXRxe6uWQBVLW5YgBtwHK/3uaq22reMrNbcWr6nEbcgxMluQy4YsBu25IBJIB45PrQ8VXas2CwmHTul+J0tmvjy102FoPCt4AECjYHWQgMFBKjn72McdcYrOn8d+ILdxDc280TRgKEeaQbR1A68fSqbeJfHz7d91qrAY4a2yDg5GRt5IwME+g9KybtdfvppJbu21CVpX8x8wMAz9NxAGM+/WmsXiF1/ATwmGbvb8TsrLxp4zvdBmt7K1eeyu51haATFmuJBghVU/MxGVJ29MjNUtNi8ZLrFzLb+F7wzXAW4CtG6bQFJBBPqFOPUjisXTNQ8W6KqjSxqFtskMyFbYko5XaWUlTtJHBx1wM9BWpL4y+Isrk/a9SjQhQY0tcIcDHI285756nrUvE1207/gUsNh0mrb+Zvzat8R4rQ3b6RqLxsvmsVnkYjOBlgDkHoOeaxJvHniKxuXgnt7i2mRsOjzSKVYevPXn9arweK/iBDfQ3TXGqTvC4kQTwM4DAgq3TqCqn8PTIODNb63cDE1pqDjdu2mF8bsAZxjGcAc96r63iO/4E/U8N2/H/gnR3d74q8TaG08Wh3V3BKwQ3EQeY5UqAD1x1AGfwrWivvH9lfyafb+G7+KcOiOIDIAWyNuSvGckY56muVsNS8YaVbR2+nPqltFG5kVEhbAYjBP3e44q4fFHxAYjN3qnGcf6N0ywb+50yq8ewHSl9ar3vcf1XD2tZfebQ1zxwLqKGTRb2B5huVriSSJSNpbcWYgAbUY5J6KfSpItY+IFwkaw+H9Ulj4MbKZSmG6FT0wccHvXNSa14xkS1UpfA20ssyN9mY7nkUI5YEYIKqq4xjA6cmnDxB46CRoLnVQkahFQW52gDGBjbg9APoAOlP63iO/4C+p4bt+P/BOlutV8fyaJHNd+HbyS0gZiA4djGSOSw6gYQcnjAFZ+mx+NtFhRYPDF/5hk85GSNw6FsEfd5H3hisyHxH49gR0iutVVXZnYfZyQSxLN1XoSTkdD3p3/CTfED5v9N1fLHcT5ByTjGc7euBjPXHHTil9ar3vcf1XD2tZfeat78RPGFnvsL+K7gwnlPDLLIpC7icEH/ayfc07T/FnjHUvMvNNsbu4IdUkminkJBJ4yQc9T1/2veuSuh4hvXZ7qDUZC4UPmFhv2/dyAOSMnBNWtMv/ABXo0DxaXHf2odt5ZLY7gcYOCV4yMfkKPrVfv+CF9Uw3b8f+CdU+seP4fLD+HtUiEwwrN5yq4JHfpjpSz3/j26ifz/Dt7OiOVDMXkBYnb8vXdkjGR6Vz0fiPx7EXKXmrjeNrZgJyOT3X3PPvT38UfEGRlaS91dyqhButycKCTj7vTJOR375p/W8R3/APqmG7L7zGu9B1uwszd3+lXdrDkfPPGUzknGM9eQf8ms6t++1PxfqdnLbaj/aVzHK6u3mQMSSAAOcegX/vkelZP9m6l/0Db3/vw/8AhXLyvsdfPHuVqKs/2bqX/QNvf+/D/wCFH9m6l/0Db3/vw/8AhRyvsHPHuVqKs/2bqX/QNvf+/D/4Uf2bqX/QNvf+/D/4Ucr7Bzx7lairP9m6l/0Db3/vw/8AhR/Zupf9A29/78P/AIUcr7Bzx7lairP9m6l/0Db3/vw/+FH9m6l/0Db3/vw/+FHK+wc8e5Woqz/Zupf9A29/78P/AIUf2bqX/QNvf+/D/wCFHK+wc8e5Woqz/Zupf9A29/78P/hR/Zupf9A29/78P/hRyvsHPHuVqKs/2bqX/QNvf+/D/wCFH9m6l/0Db3/vw/8AhRyvsHPHuVqKs/2bqX/QNvf+/D/4Uf2bqX/QNvf+/D/4Ucr7Bzx7lairP9m6l/0Db3/vw/8AhR/Zupf9A29/78P/AIUcr7Bzx7lairP9m6l/0Db3/vw/+FH9m6l/0Db3/vw/+FHK+wc8e5Woqz/Zupf9A29/78P/AIUf2bqX/QNvf+/D/wCFHK+wc8e5Woqz/Zupf9A29/78P/hR/Zupf9A29/78P/hRyvsHPHuVqKs/2bqX/QNvf+/D/wCFH9m6l/0Db3/vw/8AhRyvsHPHuVqKs/2bqX/QNvf+/D/4Uf2bqX/QNvf+/D/4Ucr7Bzx7lairP9m6l/0Db3/vw/8AhR/Zupf9A29/78P/AIUcr7Bzx7lairP9m6l/0Db3/vw/+FH9m6l/0Db3/vw/+FHK+wc8e5WqxYf8ha0/67p/6EKX+zdS/wCgbe/9+H/wqzp+mam2sWijTb0kzp/ywf8AvD2pwi+ZaEznHlep+jVH4Ciiuk57B+Ao/AUUUXFYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFFFFA7BR+AoooCwfgKPwFFFFxWD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BRRRQOwUfgKKKAsH4Cj8BRRRcVg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUUUUDsFH4CiigLB+Ao/AUUUXFYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFH4Ciii4WD8BR+AooouFg/AUfgKKKLhYPwFFFFA7BRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFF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toxJhnWTdk+m0e1Uqd9mT7TyPr4FW6MD9DS14T8DfilP4y+I/irwxdQhTpqBo5tw/ebZCjfKFGOT6mvdqmUXF2ZUZKSugoooqSgooooAO9FBNFABUVuP9HXHck/qakPCmmW//HrH/ug0Acxr1zEutGJtrfKFcE4AB/8A1mssT2x/dhlkiJOXJ967xtI0y5YzXFhBJI/3nZck9v5U3+wNEClRpVqAeoCD0xXpwy2coqV1qedPHRjJq2xwpurU7YSymMHO4N9eaRru2kxGzqUXo2eRxiu7GgaII9g0q1C9dvljFKdB0Ux7DpdqV/u+WMVf9lz/AJkT9fj2OEa6t2dg2w4GAd/3hmla7t1xEGR0LZJLHrnrXc/2Dou0L/ZdtgdBs6UDQNEAIXSrQA8ECMCl/Zc/5kL6/DscL9otSBEHXycffLfd4P8An8aX7RayDDldoHD5weldz/YGibdv9lWu308sYoOgaIU2HSrUr/d8sY9af9lz/mQfX49mcMbu2kuQzuo29HDeh4/rSLd20kgkd1UgABgevXiu6OgaIUCHSrUqOADGKH0HRJF2vpdqw9Cgo/suf8yD6/HscKLi3fIbYpJwfn6ZHJ/pSvd20kio5QqOjbjkDg/0rum0HRW+9pdqfqlJ/YGibNv9lWm308sYo/suf8yH9fh2OGN1bPJud1VV5WTcOfQfqaclxb+Z5jlUYdGB69e1dv8A2Bom0L/ZVrgdB5Y4pG8P6IyhW0q1YAYAKdKP7Ln/ADIPr8exwy3lurPJvVHxnhsgn/IFCXdtl2DIGOcLu4Y9c/rXdnQtGYgtpdqSOhKChtB0VmVm0u1JXodg4o/suf8AMhf2hHsUfDGpJd2TWectAOOc/Lnjmt6q9tYWVkXNpaxQl8bti4zjpVivVoQlCCjJ3aPPqyUpuUVYKKKK1MwooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAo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KKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAr2Hwl4H8KeJfgxoa3GoSaXqd7qmuz3mo/2cLlkttN0uK78tD5y9d7DAUbjJyR5ah/Hq3dO8Y+JNJ0mDTNP1HybW3+3+VH5Mbbft1strdclSTvhRU5+7jK7Tk0AehaX8EIdXsvClza+J7iJdc13TNGkF1pwia3W/8ANMMyp525wEhYnKopJGx5F+anWnwR07XtO05vCfjOXUL7U7O31CztrzTPsqtDLqq6Ud7iZ9ri4bIUAgxjcSp+SuTh+LXj6Cz0i2h1qFF0m7sb60dbC28wTWSMlqzyeXul8pHZVDlhtwMYAAzbTx54tsNPgs7LWZLeK3sF0yHyo0Vo7db77eqq4XcCLkCQNnd2zt4oA0vHngbTvCNppt3pnimy1qG9eeJkiltnkhaLyySwt7idQjCUbSWDHa+VGATq+LYPAel3PgHXbDwjcx6TqOhSXl1pp1J2kuZUv723VnmK8bhbxbxGqAgNtCE5HI+I/GGv+K2t/wC2rq3dLcu0UNraQ2kSs5Bd/LhRVLsQNzEbjgZJwKo3+s6lqen6XZX1z5sGlWrWdmmxV8qIzSzlcgAt+8nlbJyfmxnAAAB7vcfDnwNZ/Fu58MHw8s1rrfxD1PwjaO11OG0i2gkgSOSMh/ncG7U5l3giHpkk14tpun2f/CEa5rN7D5jRtb2Vp8xUpNIxkMnBwwEcEikHPMqn0rTT4oeOY9S1nUBrSm61m8l1C7me0gZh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fcdkuVB+jAigDVFLSDgmloAKKKKACiiigAooooArahdrY6dLdNzsHA9T2rzmR2kkaRzlmJJPua6LxXfF7iOwjb5U+d8evYfl/OufWJ3ieRVyqY3H0z0q4olkkMLrateqcCKVBj3OT/SvYLxhJFDMOjLn+teTxgf8IvcHP3rhAB/wE16fZyfaPCenz5yTCn8sV04OXLXiznxUb0pDaKKK+kPBCiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKciNI4RRkmk2krsaTbshY42lkCL1P6VFqN8lvEbK1b5ukkg/kKffXiWMJtbdszN99x/D/8AXrCr57GYx1nyx+H8z28JhVSXNLcKX3pKWuE7BadGfnHvxTRQOKALqnK5paZG25c+vNPoAKKKKACiiigApyKzyBF6scCm1f0yLdcNM33UH60AJqriKCGzQ8AZP9P61kNIiyRozYMjbVHrxn+lT3MxuLySXsTx9O1ZepfJcafcdkuVB+jAigDVFLSDgmloAKKKKACiiigAooooArahdrY6dLdNzsHA9T2rzmR2kkaRzlmJJPua6LxXfF7iOwjb5U+d8evYfl/OufWJ3ieRVyqY3H0z0q4olkkMLrateqcCKVBj3OT/AEr2C8YSRQzDoy5/rXk8YH/CL3Bz964QAf8AATXp9nJ9o8J6fPnJMKfyxXTg5cteLOfFRvSkNooor6Q8EKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAooooAKKKKACiiigAoopyI0jhFGSaTaSuxpNuyFjjaWQIvU/pUWo3yW8RsrVvm6SSD+Qp99eJYwm1t2zM333H8P8A9esKvnsZjHWfLH4fzPbwmFVJc0twpfekpa4TsFp0Z+ce/FNFA4oAuqcrmlpkbblz680+gAooooAKKKKACnIrPIEXqxwKbV/TIt1w0zfdQfrQAmquIoIbNDwBk/0/rWQ0iLJGjNgyNtUevGf6VPczG4vJJexPH07Vl6l8lxp9x2S5UH6MCKANUUtIOCaWgAooooAKKKKACiiigCtqF2tjp0t03OwcD1PavOZHaSRpHOWYkk+5rovFd8XuI7CNvlT53x69h+X8659YneJ5FXKpjcfTPSriiWSQwutq16pwIpUGPc5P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FFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQAUUUUAFFFFABRRRQB//Z"}

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -Encoding UTF8 -LiteralPath 'client/harness/scene_audit.gd'; Get-Content -Encoding UTF8 -LiteralPath 'client/harness/material_audit.gd'; Get-Content -Encoding UTF8 -LiteralPath 'client/harness/runs/l1-home-base.json'; git diff cd43e93b56f55ec86bb1bceb0e92a761109bedb0 HEAD -- client tools; git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 311ms:
extends SceneTree
## Scene audit for the L1 home base (UNI-2953). Run:
##   <godot console exe> --headless --path client --script res://harness/scene_audit.gd [-- --control]
## Walks the geometry RWHomeBase.build_world() produces (no service, no scene tree needed) and checks every mesh:
##   - it comes from an audited kit or equipment .glb (a primitive or any other mesh is a placeholder and fails, ACC-1b), and its
##     geometry is byte-identical to a surface of that file loaded from disk, so a mesh that merely carries an audited resource
##     path is still a placeholder (review L1 round 1, finding 3);
##   - nothing else renders in its place: no material_override or material_overlay on the instance (round 1, finding 2);
##   - the instance is not scaled, so metre UVs stay metres on screen (round 1, note 12);
##   - it has geometry (a .glb whose binary chunk was lost has none; review A2 note 4);
##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
##     attached material equals the file parsed from disk property by property, so a material that merely took over the
##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
##   - kit pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2 note 3);
##   - the five area anchors and their labels exist;
##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
##     Phase 5 inventory totals deferred to L1.
## `--control` plants single defects and fails unless each raises its own named finding.
## Exit 0 = pass, 1 = a check failed, 2 = could not run.

const SCENE := "res://levels/l1_home_base/home_base.tscn"
const BUDGET := 150000
const UV_TOL := 0.002

var fails: Array[String] = []
## file name -> sha256 of every surface's arrays, loaded from the audited .glb files themselves (the reference).
var _reference := {}
## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
var _disk := {}


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _init() -> void:
	if not ResourceLoader.exists(SCENE):
		printerr("scene missing: ", SCENE)
		quit(2)
		return
	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
	_load_reference()
	var world := scene.build_world()
	var triangles := audit(world, "home base")
	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
	world.free()
	if "--control" in OS.get_cmdline_user_args():
		_controls(scene)
	scene.free()
	if fails.is_empty():
		print("SCENE AUDIT: PASS")
		quit(0)
	else:
		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)


## Audits one built world. Returns the on-screen triangle total.
func audit(world: Node, label: String) -> int:
	var total := 0
	var meshes: Array = RWHomeBase._meshes(world, [])
	if meshes.is_empty():
		_fail("%s: no meshes" % label)
	for mi: MeshInstance3D in meshes:
		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
		if mi.mesh == null:
			_fail("%s: no mesh" % where)
			continue
		if mi.material_override != null or mi.material_overlay != null:
			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
		var scale := _world_basis(mi, world).get_scale()
		if not scale.is_equal_approx(Vector3.ONE):
			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
		var src := String(mi.mesh.resource_path).get_slice("::", 0)
		var file := src.get_file()
		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
			continue
		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
		if mi.mesh.get_surface_count() == 0:
			_fail("%s: %s has no geometry" % [where, file])
			continue
		for s in mi.mesh.get_surface_count():
			var mat := mi.get_surface_override_material(s)
			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
			elif mat.resource_path != want:
				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
			elif not _same_material(mat, _from_disk(want)):
				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, want])
			var arrays := mi.mesh.surface_get_arrays(s)
			if not (_reference.get(file, []) as Array).has(_arrays_hash(arrays)):
				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
			if verts.is_empty():
				_fail("%s: %s surface %d has no vertices" % [where, file, s])
				continue
			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
			if src.begins_with(RWHomeBase.KIT):
				_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
	for id in RWTypes.AREAID_ALL:
		if world.find_child("area_" + id, true, false) == null:
			_fail("%s: area %s missing" % [label, id])
		if world.find_child("label_" + id, true, false) == null:
			_fail("%s: label for area %s missing" % [label, id])
	if total >= BUDGET:
		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
	return total


## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
func _check_uv(arrays: Array, where: String) -> void:
	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	if uvs.size() != verts.size():
		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
		return
	var n := idx.size() if not idx.is_empty() else verts.size()
	for t in range(0, n - 2, 3):
		for e in 3:
			var a := idx[t + e] if not idx.is_empty() else t + e
			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
			var metres := verts[a].distance_to(verts[b])
			var uv := uvs[a].distance_to(uvs[b])
			if absf(metres - uv) > UV_TOL:
				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
				return


## Loads every audited .glb from disk and records the hash of each surface's arrays.
func _load_reference() -> void:
	for file in RWHomeBase.KIND:
		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
		var hashes: Array = []
		var piece: Node = (load(dir + file) as PackedScene).instantiate()
		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
			for s in mi.mesh.get_surface_count():
				hashes.append(_arrays_hash(mi.mesh.surface_get_arrays(s)))
		piece.free()
		_reference[file] = hashes


static func _arrays_hash(arrays: Array) -> String:
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(var_to_bytes(arrays))
	return ctx.finish().hex_encode()


## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
func _from_disk(path: String) -> Material:
	if not _disk.has(path):
		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
	return _disk[path]


## Same class and every stored property equal (resources compared by their path).
static func _same_material(a: Material, b: Material) -> bool:
	if a == null or b == null or a.get_class() != b.get_class():
		return false
	for prop in b.get_property_list():
		var name: String = prop.name
		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
			continue
		if _comparable(a.get(name)) != _comparable(b.get(name)):
			return false
	return true


static func _comparable(v: Variant) -> Variant:
	if v is Resource:
		return (v as Resource).resource_path
	return v


## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
## scene tree, so this walks the parents by hand.
static func _world_basis(node: Node3D, _world: Node) -> Basis:
	var basis := node.transform.basis
	var p := node.get_parent()
	while p != null:
		if p is Node3D:
			basis = (p as Node3D).transform.basis * basis
		p = p.get_parent()
	return basis


func _control(label: String, world: Node, needle: String) -> void:
	var before := fails.size()
	audit(world, "<control: %s>" % label)
	var found := false
	for i in range(before, fails.size()):
		if fails[i].contains(needle):
			found = true
	fails.resize(before)
	world.free()
	if found:
		print("control %s: caught" % label)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])


func _first(world: Node, file: String) -> MeshInstance3D:
	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
			return mi
	return null


func _controls(scene: RWHomeBase) -> void:
	var w := scene.build_world()
	var before := fails.size()
	audit(w, "<control: untouched world>")
	if fails.size() != before:
		_fail("control baseline: the untouched world produced findings")
	w.free()

	w = scene.build_world()
	var cube := MeshInstance3D.new()
	cube.mesh = BoxMesh.new()
	w.add_child(cube)
	_control("placeholder cube", w, "not from the audited kit")

	w = scene.build_world()
	var floor := _first(w, "floor_2x2.glb")
	floor.set_surface_override_material(0, load(RWHomeBase.MATERIALS["wall"]))
	_control("floor with the wall material", w, "wrong material")

	w = scene.build_world()
	_first(w, "wall_2.glb").set_surface_override_material(0, StandardMaterial3D.new())
	_control("unaudited material on a wall", w, "not an audited material")

	w = scene.build_world()
	_first(w, "corner_post.glb").set_surface_override_material(0, null)
	_control("no material on a post", w, "not an audited material")

	w = scene.build_world()
	_first(w, "floor_2x2.glb").material_override = StandardMaterial3D.new()
	_control("material_override on a floor", w, "material_override")

	# A procedural mesh with the floor material and an unused resource path under the audited file (round 1, finding 3).
	w = scene.build_world()
	var forged := MeshInstance3D.new()
	var am := ArrayMesh.new()
	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, BoxMesh.new().get_mesh_arrays())
	am.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::forged")
	forged.mesh = am
	forged.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
	w.add_child(forged)
	_control("procedural mesh carrying an audited path", w, "does not match the audited file")

	w = scene.build_world()
	_first(w, "floor_2x2.glb").scale = Vector3(2, 2, 2)
	_control("kit instance scaled by two", w, "is scaled")

	w = scene.build_world()
	w.scale = Vector3(2, 2, 2)
	_control("World root scaled by two", w, "is scaled")

	# A ShaderMaterial that takes over the audited floor path (round 2, finding 1). take_over_path replaces the
	# cached material, so the cache entry is reloaded from disk right after, before the next control builds a world.
	w = scene.build_world()
	var forged_mat := ShaderMaterial.new()
	forged_mat.take_over_path(RWHomeBase.MATERIALS["floor"])
	_first(w, "floor_2x2.glb").set_surface_override_material(0, forged_mat)
	_control("ShaderMaterial that took over the audited floor path", w, "does not equal the audited material on disk")
	ResourceLoader.load(RWHomeBase.MATERIALS["floor"], "", ResourceLoader.CACHE_MODE_REPLACE)

	w = scene.build_world()
	w.find_child("area_office", true, false).free()
	_control("office anchor removed", w, "area office missing")

	w = scene.build_world()
	var post := _first(w, "corner_post.glb")
	var empty := ArrayMesh.new()
	empty.take_over_path(post.mesh.resource_path)
	post.mesh = empty
	_control("kit mesh with no geometry", w, "has no geometry")

	# UV scale regression inside a kit mesh (review A2 note 3): the same arrays with UVs at half scale.
	w = scene.build_world()
	var arrays := _first(w, "wall_2.glb").mesh.surface_get_arrays(0)
	var scaled := PackedVector2Array()
	for uv in arrays[Mesh.ARRAY_TEX_UV]:
		scaled.append(uv * 0.5)
	arrays[Mesh.ARRAY_TEX_UV] = scaled
	var before2 := fails.size()
	_check_uv(arrays, "<control: UVs at half scale>")
	var hit := false
	for i in range(before2, fails.size()):
		if fails[i].contains("not in metres"):
			hit = true
	fails.resize(before2)
	w.free()
	if hit:
		print("control UVs at half scale: caught")
	else:
		_fail("control not caught: UVs at half scale")
extends SceneTree
## Semantic material audit (Phase 5, UNI-2952). Run:
##   <godot console exe> --headless --path client --script res://harness/material_audit.gd [-- --control]
## Inventory: every .tres under res://assets/materials must be in MATERIALS and vice versa.
## For each material: it is an ORMMaterial3D; each slot holds the texture at the canonical path
## res://assets/textures/<asset>_<suffix>_1k.jpg whose manifest entry has that asset AND that map (albedo = Diffuse,
## ORM = arm, normal = nor_gl); the image is 1024x1024; uv1_scale = 1 / physical size (kit UVs are in metres);
## triplanar off; texture_repeat on (tiling). Each texture's .import file must leave the channels alone
## (channel_remap identity, normal_map_invert_y false, roughness/src_normal empty, size_limit 0) and import for 3D use
## (mipmaps on, VRAM compressed), so what the shader samples is what the publisher shipped.
## normal_scale must be 1 (review A2 note 5). UNTEXTURED materials (equipment paint, L1) must be ORMMaterial3D with every
## texture slot empty, roughness in 0..1 and triplanar off.
## `--control` plants single defects in memory and fails unless each one produces its own named finding.
## Exit 0 = all pass, 1 = a check failed, 2 = could not run.

const MATERIALS := {
	"res://assets/materials/concrete_floor.tres": "anti_slip_concrete",
	"res://assets/materials/beige_wall.tres": "beige_wall_001",
}
const UNTEXTURED: Array[String] = ["res://assets/materials/equipment_paint.tres"]
const MATERIAL_DIR := "res://assets/materials"
const TEXTURE_DIR := "res://assets/textures/"
const MANIFEST := TEXTURE_DIR + "textures-manifest.json"
const EXPECTED_PX := 1024
const SLOTS := {"albedo": ["Diffuse", "diff"], "orm": ["arm", "arm"], "normal": ["nor_gl", "nor_gl"]}
const IMPORT_PARAMS := {
	"process/channel_remap/red": 0, "process/channel_remap/green": 1, "process/channel_remap/blue": 2,
	"process/channel_remap/alpha": 3, "process/normal_map_invert_y": false, "roughness/src_normal": "",
	"process/size_limit": 0, "mipmaps/generate": true, "compress/mode": 2,
}

var fails: Array[String] = []
var logged := {}
var parsed := {}


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _check_texture(mat_name: String, slot: String, tex: Texture2D, asset: String) -> void:
	var want_map: String = SLOTS[slot][0]
	var want_path: String = TEXTURE_DIR + asset + "_" + SLOTS[slot][1] + "_1k.jpg"
	if tex == null:
		_fail("%s: %s slot is empty" % [mat_name, slot])
		return
	if tex.resource_path != want_path:
		_fail("%s: %s slot holds %s, expected %s" % [mat_name, slot, tex.resource_path, want_path])
		return
	var file := want_path.get_file()
	if not logged.has(file):
		_fail("%s: %s file %s is not in textures-manifest.json" % [mat_name, slot, file])
		return
	var entry: Dictionary = logged[file]
	if entry.get("asset", "") != asset or entry.get("map", "") != want_map:
		_fail("%s: %s manifest entry is asset %s map %s, expected %s %s" % [mat_name, slot, entry.get("asset"), entry.get("map"), asset, want_map])
	var img := tex.get_image()
	if img == null:
		_fail("%s: %s image could not be read" % [mat_name, slot])
	elif img.get_width() != EXPECTED_PX or img.get_height() != EXPECTED_PX:
		_fail("%s: %s is %dx%d, expected %dx%d" % [mat_name, slot, img.get_width(), img.get_height(), EXPECTED_PX, EXPECTED_PX])
	_check_import(mat_name, slot, want_path)


func _check_import(mat_name: String, slot: String, path: String) -> void:
	var cfg := ConfigFile.new()
	if cfg.load(path + ".import") != OK:
		_fail("%s: %s has no readable .import file" % [mat_name, slot])
		return
	_check_import_cfg(mat_name, slot, path, cfg)


func _check_import_cfg(mat_name: String, slot: String, path: String, cfg: ConfigFile) -> void:
	if cfg.get_value("deps", "source_file", "") != path:
		_fail("%s: %s .import source_file is %s" % [mat_name, slot, cfg.get_value("deps", "source_file", "")])
	for key in IMPORT_PARAMS:
		var got = cfg.get_value("params", key, null)
		if got != IMPORT_PARAMS[key]:
			_fail("%s: %s import %s is %s, expected %s" % [mat_name, slot, key, str(got), str(IMPORT_PARAMS[key])])


func _audit(path: String, mat, asset: String) -> void:
	if not (mat is ORMMaterial3D):
		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
		return
	var m: ORMMaterial3D = mat
	_check_texture(path, "albedo", m.albedo_texture, asset)
	_check_texture(path, "orm", m.orm_texture, asset)
	if not m.normal_enabled:
		_fail("%s: normal mapping disabled" % path)
	_check_texture(path, "normal", m.normal_texture, asset)
	var size_m := 0.0
	for e in parsed["files"]:
		if e["asset"] == asset:
			size_m = float(e["physical_size_m"])
	if size_m <= 0.0:
		_fail("%s: no physical_size_m logged for %s" % [path, asset])
	else:
		var want := 1.0 / size_m
		for i in 3:
			if abs(m.uv1_scale[i] - want) > 0.001:
				_fail("%s: uv1_scale[%d]=%f, expected 1/%.2f m = %f" % [path, i, m.uv1_scale[i], size_m, want])
	if m.uv1_triplanar:
		_fail("%s: triplanar on; kit UVs are authored in metres" % path)
	if m.texture_repeat == false:
		_fail("%s: texture_repeat off; tiling disabled" % path)
	if absf(m.normal_scale - 1.0) > 0.001:
		_fail("%s: normal_scale %f, expected 1 (the publisher's normal map as shipped)" % [path, m.normal_scale])
	print("checked ", path)


func _audit_untextured(path: String, mat) -> void:
	if not (mat is ORMMaterial3D):
		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
		return
	var m: ORMMaterial3D = mat
	for slot in BaseMaterial3D.TEXTURE_MAX:  # every slot, not three named ones (review L1 round 1, note 14)
		if m.get_texture(slot) != null:
			_fail("%s: untextured material has a texture in its slot %d" % [path, slot])
	if m.roughness < 0.0 or m.roughness > 1.0:
		_fail("%s: roughness %f outside 0..1" % [path, m.roughness])
	if m.uv1_triplanar:
		_fail("%s: triplanar on" % path)
	print("checked ", path, " (untextured)")


func _control(label: String, mat: ORMMaterial3D, asset: String, needle: String) -> void:
	var before := fails.size()
	_audit("<control: %s>" % label, mat, asset)
	var found := false
	for i in range(before, fails.size()):
		if fails[i].contains(needle):
			found = true
	fails.resize(before)
	if found:
		print("control %s: caught" % label)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])


func _good(asset: String) -> ORMMaterial3D:
	var m := ORMMaterial3D.new()
	m.albedo_texture = load(TEXTURE_DIR + asset + "_diff_1k.jpg")
	m.orm_texture = load(TEXTURE_DIR + asset + "_arm_1k.jpg")
	m.normal_enabled = true
	m.normal_texture = load(TEXTURE_DIR + asset + "_nor_gl_1k.jpg")
	m.uv1_scale = Vector3.ONE / 3.0
	return m


func _init() -> void:
	if not FileAccess.file_exists(MANIFEST):
		printerr("manifest missing: ", MANIFEST)
		quit(2)
		return
	var p = JSON.parse_string(FileAccess.get_file_as_string(MANIFEST))
	if typeof(p) != TYPE_DICTIONARY or not p.has("files"):
		printerr("manifest unreadable")
		quit(2)
		return
	parsed = p
	for e in parsed["files"]:
		logged[e["file"]] = e
	# inventory: discovered materials must equal the audited set
	var found := {}
	for f in DirAccess.get_files_at(MATERIAL_DIR):
		if f.ends_with(".tres"):
			found[MATERIAL_DIR + "/" + f] = true
	for path in found:
		if not (MATERIALS.has(path) or UNTEXTURED.has(path)):
			_fail("%s: material on disk but not audited (add it to MATERIALS or UNTEXTURED)" % path)
	for path in MATERIALS.keys() + UNTEXTURED:
		if not found.has(path):
			_fail("%s: audited material missing on disk" % path)
	for path in MATERIALS:
		var mat = load(path)
		if mat == null:
			_fail("%s: did not load" % path)
			continue
		_audit(path, mat, MATERIALS[path])
	for path in UNTEXTURED:
		var mat = load(path)
		if mat == null:
			_fail("%s: did not load" % path)
			continue
		_audit_untextured(path, mat)
	if "--control" in OS.get_cmdline_user_args():
		var a := "beige_wall_001"
		var g := _good(a)
		var before := fails.size()
		_audit("<control: good in-memory material>", g, a)
		if fails.size() != before:
			_fail("control baseline: a correct in-memory material produced findings")
		var c := _good(a); c.albedo_texture = c.orm_texture
		_control("ARM map in the albedo slot", c, a, "albedo slot holds")
		c = _good(a); c.normal_enabled = false
		_control("normal mapping off", c, a, "normal mapping disabled")
		c = _good(a); c.normal_texture = load(TEXTURE_DIR + "anti_slip_concrete_nor_gl_1k.jpg")
		_control("normal map from another asset", c, a, "normal slot holds")
		c = _good(a); c.uv1_scale = Vector3.ONE
		_control("wrong UV scale", c, a, "uv1_scale")
		c = _good(a); c.uv1_triplanar = true
		_control("triplanar on", c, a, "triplanar")
		c = _good(a); c.texture_repeat = false
		_control("tiling off", c, a, "texture_repeat off")
		c = _good(a); c.orm_texture = null
		_control("empty ORM slot", c, a, "orm slot is empty")
		c = _good(a); c.normal_scale = 0.0
		_control("normal_scale 0", c, a, "normal_scale")
		var u := ORMMaterial3D.new(); u.albedo_texture = load(TEXTURE_DIR + a + "_diff_1k.jpg")
		var before_u := fails.size()
		_audit_untextured("<control: untextured material with a texture>", u)
		var hit_u := false
		for i in range(before_u, fails.size()):
			if fails[i].contains("has a texture in its"):
				hit_u = true
		fails.resize(before_u)
		if hit_u:
			print("control untextured material with a texture: caught")
		else:
			_fail("control not caught: untextured material with a texture")
		# import-setting controls: a real .import file with one parameter changed in memory
		var tex_path := TEXTURE_DIR + a + "_nor_gl_1k.jpg"
		var bad_params := {
			"normal map Y inverted on import": ["process/normal_map_invert_y", true, "normal_map_invert_y"],
			"roughness channel remapped on import": ["process/channel_remap/green", 2, "channel_remap/green"],
			"mipmaps off on import": ["mipmaps/generate", false, "mipmaps/generate"],
		}
		for label in bad_params:
			var cfg := ConfigFile.new()
			if cfg.load(tex_path + ".import") != OK:
				_fail("control %s: could not load %s.import" % [label, tex_path])
				continue
			cfg.set_value("params", bad_params[label][0], bad_params[label][1])
			var before2 := fails.size()
			_check_import_cfg("<control: %s>" % label, "normal", tex_path, cfg)
			var hit := false
			for i in range(before2, fails.size()):
				if fails[i].contains(bad_params[label][2]):
					hit = true
			fails.resize(before2)
			if hit:
				print("control %s: caught" % label)
			else:
				_fail("control not caught: %s" % label)
	if fails.is_empty():
		print("MATERIAL AUDIT: PASS (", MATERIALS.size() + UNTEXTURED.size(), " materials)")
		quit(0)
	else:
		print("MATERIAL AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)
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
?? receipts/L1/round3-codex.md

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import json
from pathlib import Path
for file in ['client/ui/hud.gd','client/levels/l1_home_base/home_base.gd','client/tests/test_rw_types.gd','docs/checks/L1-exact-checks.md','docs/BRIEF.md','docs/HANDOFF.md','client/assets/ASSET_LOG.md']:
 print('\\nFILE '+file)
 for i,line in enumerate(Path(file).read_text(encoding='utf-8').splitlines(),1):
  if file=='docs/HANDOFF.md' and i>33: break
  if file.endswith('.gd') and file"'!='"'client/ui/hud.gd' and not any(k in line for k in ['_show','displayed','show_view','_process','_set_pose','camera_ready','await','TILT','VIEWS','test_','choice','assert(']): continue
  print(f'{i}: {line}')
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 311ms:

FILE client/ui/hud.gd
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
13: var _nav_buttons: Array[Button] = []
14: var _stat_labels := {}
15: ## Value labels of the service panel, by field; displayed() reads their text, never a cache (review L1 round 1, finding 4).
16: var _values := {}
17: const FIELDS := {"business_name": "Business", "address": "Address", "currency": "Currency", "time_zone": "Time zone", "stage": "Stage", "revision": "Revision"}
18: 
19: 
20: func _init() -> void:
21: 	layer = 10
22: 	var top := PanelContainer.new()
23: 	top.theme = THEME
24: 	top.set_anchors_preset(Control.PRESET_TOP_WIDE)
25: 	top.offset_bottom = 96
26: 	add_child(top)
27: 	var column := VBoxContainer.new()
28: 	top.add_child(column)
29: 	var nav := HBoxContainer.new()
30: 	nav.add_theme_constant_override("separation", 8)
31: 	column.add_child(nav)
32: 	for item in NAV:
33: 		var b := Button.new()
34: 		b.text = item
35: 		b.focus_mode = Control.FOCUS_NONE
36: 		nav.add_child(b)
37: 		_nav_buttons.append(b)
38: 	var stats := HBoxContainer.new()
39: 	stats.add_theme_constant_override("separation", 24)
40: 	column.add_child(stats)
41: 	for key in STATS:
42: 		var l := Label.new()
43: 		stats.add_child(l)
44: 		_stat_labels[key] = l
45: 	var tag := Label.new()
46: 	tag.text = "(simulation)"
47: 	stats.add_child(tag)
48: 	var bottom := PanelContainer.new()
49: 	bottom.theme = THEME
50: 	bottom.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
51: 	bottom.offset_left = 16
52: 	bottom.offset_top = -236
53: 	bottom.offset_bottom = -16
54: 	bottom.offset_right = 720
55: 	add_child(bottom)
56: 	var grid := GridContainer.new()
57: 	grid.columns = 2
58: 	grid.add_theme_constant_override("h_separation", 12)
59: 	bottom.add_child(grid)
60: 	for field in FIELDS:
61: 		var key := Label.new()
62: 		key.text = FIELDS[field] + ":"
63: 		grid.add_child(key)
64: 		var value := Label.new()
65: 		grid.add_child(value)
66: 		_values[field] = value
67: 	var note := Label.new()
68: 	note.text = "(simulation; source: service)"
69: 	grid.add_child(note)
70: 	show_state({})
71: 
72: 
73: ## Renders the state the service returned. Nothing here is computed; missing values are shown as NONE.
74: func show_state(state: Dictionary) -> void:
75: 	var business: Variant = state.get("business")
76: 	var has := typeof(business) == TYPE_DICTIONARY
77: 	for key in STATS:
78: 		var text: String = NONE
79: 		if has and typeof(business.get("stats")) == TYPE_DICTIONARY and business.stats.has(key):
80: 			text = str(int(business.stats[key]))
81: 		_stat_labels[key].text = "%s: %s" % [STATS[key], text]
82: 	var address := NONE
83: 	if has and typeof(business.get("address")) == TYPE_DICTIONARY:
84: 		var a: Dictionary = business.address
85: 		address = "%s, %s %s %s, %s" % [a.get("line1", ""), a.get("suburb", ""), a.get("region", ""), a.get("postcode", ""), a.get("country", "")]
86: 	_values.business_name.text = String(business.get("name", NONE)) if has else NONE
87: 	_values.address.text = address
88: 	_values.currency.text = String(business.get("currency", NONE)) if has else NONE
89: 	_values.time_zone.text = String(business.get("timeZone", NONE)) if has else NONE
90: 	_values.stage.text = String(state.get("stage", NONE))
91: 	_values.revision.text = str(int(state.get("revision", 0))) if state.has("revision") else NONE
92: 
93: 
94: ## Exactly what the HUD shows right now, read back from the controls' text (not from the state that was given to show_state).
95: func displayed() -> Dictionary:
96: 	var nav: Array = []
97: 	for b in _nav_buttons:
98: 		nav.append(b.text)
99: 	var stats := {}
100: 	for key in STATS:
101: 		var text: String = _stat_labels[key].text
102: 		var prefix: String = STATS[key] + ": "
103: 		stats[STATS[key]] = text.substr(prefix.length()) if text.begins_with(prefix) else text
104: 	var shown := {"nav": nav, "stats": stats}
105: 	for field in FIELDS:
106: 		shown[field] = _values[field].text
107: 	return shown

FILE client/levels/l1_home_base/home_base.gd
45: const VIEWS := {
51: const TILT_ZOOM_S := 3.0
80: 	_set_pose(VIEWS["wide-start"])
86: 	_client.state_changed.connect(_show)
92: 	await refresh()
93: 	await show_view("wide", TILT_ZOOM_S)
149: 	return await _client.refresh()
152: func _show(state: Dictionary) -> void:
168: func displayed_state() -> Dictionary:
169: 	var shown := _hud.displayed()
179: func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
180: 	if not VIEWS.has(view):
184: 	_to = VIEWS[view]
188: 	await camera_arrived
192: func camera_ready() -> void:
194: 		await camera_arrived
197: func _process(delta: float) -> void:
202: 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
208: func _set_pose(pose: Array) -> void:

FILE client/tests/test_rw_types.gd
5: func test_decide_builds_exact_wire_shape() -> void:
7: 	assert_dict(c).is_equal({"id": "a1", "expectedRevision": 3, "type": "decide", "choice": "seek-support"})
10: func test_reflect_and_complete_have_no_extra_keys() -> void:
15: func test_is_world_state_accepts_exact_keys_only() -> void:
33: func test_schema_hash_is_present() -> void:
37: func test_service_client_does_not_accept_non_state() -> void:
43: func test_create_business_builds_exact_wire_shape() -> void:
49: func test_hud_displayed_reads_the_labels_not_a_cache() -> void:
53: 	assert_str(hud.displayed().stats["Reputation"]).is_equal("0")
58: 	var shown: Dictionary = hud.displayed()
64: func test_hud_shows_only_values_the_service_holds() -> void:
66: 	var shown: Dictionary = hud.displayed()
74: 	shown = hud.displayed()

FILE docs/checks/L1-exact-checks.md
1: # L1 � Business profile and home base: exact checks
2: 
3: Approved by the founder ("go ahead with L1", 11 October 2026) and built in session 5. Evidence per check is in receipts/L1/ (frames, level-run.json, record, service evidence) and docs/HANDOFF.md; the cross-vendor review brief is checks/L1-REVIEW-PROMPT.md. Nothing here is DONE until the filmed run is ACCEPTED and the review returns CLEARED FOR USE.
4: 
5: ## Setup
6: - Fictional business profile only: name, Australian address, AUD, local time (Australia/Brisbane).
7: - Test identity only. No real person, no real business.
8: 
9: ## Checks
10: - ACC-1a Create profile. Pass: profile saved with an Australian address; currency AUD; time zone set. Fail: any missing field, or a non-AU/NZ address is accepted.
11: - ACC-1b Open home base. Pass: office, dispatch, equipment bay, vehicle area and drying storage all visible in the film at the first checkpoint. Fail: any of the five missing or shown as placeholder cubes.
12: - ACC-1c Owner camera. Pass: a wide shot tilts and zooms to the building within the run. Fail: camera stays fixed or cuts.
13: - ACC-1d HUD. Pass: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities) and four-stat header visible. Fail: any item missing or renamed.
14: - RUL-1 Service owns state. Pass: home base state read from the service matches the client display. Fail: the client shows a value the service does not hold.
15: - NEG-1 Bad address. Pass: a profile with an address outside both Australia and New Zealand is refused with a reason. Fail: it is accepted.
16: 
17: ## Evidence required
18: - Run recording (run.avi) and checkpoint PNGs at: wide view, office, equipment bay.
19: - Completion record: actions run = 4, assertions run = all of ACC-1a to NEG-1. Mismatch fails the run.
20: - Material audit (semantic) on every mesh in the home base.
21: - Performance: record numbers only for L1; pass conditions apply from L22.
22: - Cross-vendor review of frames and code: no blocking finding.
23: 
24: ## Prerequisites
25: - None. L1 is the first level.
26: 
27: ## Blocked until
28: - Governance gates G1 (enforcer) and G2 (manifest ratified) are approved. See PLAN.md.

FILE docs/BRIEF.md
1: # RESTORATION WORLD � BRIEF v1.4 (Godot 4.7 client, staged build)
2: 
3: Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
4: 
5: ## AUTHORITY
6: - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
7: - Source order, highest first:
8:   1. Legal, safety and security rules (any source).
9:   2. Founder Master Intent v1.2 (Google Drive).
10:   3. Linear "Project $3B Spec 03".
11:   4. Spec 06.
12:   5. Linear UNI-2774.
13:   6. This brief and LEVEL_MANIFEST.md.
14: - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
15: - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
16: 
17: ## FOUNDER DECISIONS RECORDED (9 October)
18: 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
19: 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
20: 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
21: 4. Level manifest: levels 1�22 structure approved; exact checks written before each level is built.
22: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
23: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
24: 7. Engine: Godot 4.7.
25: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
26: 9. Identity: one local test identity. Real identity model not decided; levels 23�24 blocked.
27: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
28: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
29: 12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
30: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
31: 
32: ## OPEN (blocking)
33: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
34: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
35: - Approval of listed GAP rows (gate G3). The LEVEL_MANIFEST.md v0.5 onboarding change is ratified (gate G2).
36: 
37: ## ROUND 0 / ROUND 1 / ROUND 2 � CROSS-VENDOR REVIEW GATE
38: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
39: - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
40: - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
41: - The review gates the next phase only. It does not certify the build.
42: 
43: ## ARCHITECTURE RULE
44: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
45: - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
46: - Mission Control's World tab reads the same state.
47: - JSON schema defined once; GDScript types generated from it.
48: 
49: ## PLAYTEST HARNESS
50: - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
51: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
52: - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
53: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
54: - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
55: 
56: ## LEVELS
57: - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
58: - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
59: - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
60: - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
61: 
62: ## EVIDENCE AND LANGUAGE
Traceback (most recent call last):
  File "<stdin>", line 8, in <module>
  File "C:\Program Files\Python311\Lib\encodings\cp1252.py", line 19, in encode
    return codecs.charmap_encode(input,self.errors,encoding_table)[0]
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
UnicodeEncodeError: 'charmap' codec can't encode character '\u2192' in position 22: character maps to <undefined>

codex
The saved record passes the completion checker. All 281 film frames decode, and the film hash matches the receipt. The existing scene and material controls also pass. I found a remaining gap: the scene audit collects only `MeshInstance3D` nodes, so other renderable node types can escape its checks. I’m assessing that alongside the display snapshot’s trust limits.
web search: 
web search: https://docs.godotengine.org/en/stable/classes/class_csgbox3d.html
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys
sys.stdout.reconfigure(encoding='utf-8')
import struct,io,json
from pathlib import Path
from PIL import Image
b=Path('receipts/L1/run.avi').read_bytes();pos=12;nav=set();headers=set();count=0
while pos+8<=len(b):
 tag,n=b[pos:pos+4],struct.unpack('<I',b[pos+4:pos+8])[0]
 if tag==b'LIST' and b[pos+8:pos+12]==b'movi':
  q=pos+12;end=min(pos+8+n,len(b))
  while q+8<=end:
   t,z=b[q:q+4],struct.unpack('<I',b[q+4:q+8])[0]
   if t[2:4] in (b'dc',b'db'):
    im=Image.open(io.BytesIO(b[q+8:q+8+z]));nav.add(im.crop((0,0,1920,48)).tobytes());headers.add(im.crop((0,0,1920,96)).tobytes());count+=1
   q+=8+z+(z&1)
 pos+=8+n+(n&1)
print(json.dumps({'film_frames':count,'unique_nav_renders':len(nav),'unique_header_renders':len(headers)}))
for file in ['client/assets/ASSET_LOG.md','receipts/L1/l1-home-base.service-evidence.json','receipts/L1/l1-bench.json']:
 print('\\nFILE '+file)
 for i,line in enumerate(Path(file).read_text(encoding='utf-8').splitlines(),1):print(f'{i}: {line}')
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 1846ms:
{"film_frames": 281, "unique_nav_renders": 18, "unique_header_renders": 45}

FILE client/assets/ASSET_LOG.md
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
25: Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.
26: 
27: L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000). Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side (its faces are likely inside-out in tools/build_equipment.py); not changed here because the equipment files are the reviewed Phase 5 artefacts.
28: 
29: Not done yet: equipment from "included free inference" (these props are procedural stand-ins); dehumidifier face orientation (above).

FILE receipts/L1/l1-home-base.service-evidence.json
1: {"ok":true,"events":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}],"audit":[],"attempts":[{"seq":1,"kind":"control","actor":null,"input":"briefing","control":"goto","outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":0,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":null,"homeBase":null,"history":[]}},{"seq":2,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"12 Fictional Road","postcode":"4006","region":"QLD","suburb":"Fortitude Valley"},"expectedRevision":0,"id":"l1-create","name":"Fictional Restorers Pty Ltd","type":"create-business"},"control":null,"outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":3,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"US","line1":"1 Example Street","postcode":"97477","region":"OR","suburb":"Springfield"},"expectedRevision":1,"id":"l1-abroad","name":"Offshore Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-address","reason":"country-outside-au-nz","status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":4,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"3 Fictional Lane","region":"QLD","suburb":"Newmarket"},"expectedRevision":1,"id":"l1-missing","name":"Incomplete Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-command","reason":null,"status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":5,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"NZ","line1":"9 Fictional Street","postcode":"1011","region":"Auckland","suburb":"Ponsonby"},"expectedRevision":1,"id":"l1-second","name":"Second Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-stage","reason":null,"status":409,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}],"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}

FILE receipts/L1/l1-bench.json
1: {
2:   "avg_fps": 144.92754685972,
3:   "avg_frame_ms": 6.89999949400874,
4:   "duration_s": 300.0,
5:   "frames": 43479,
6:   "max_frame_ms": 17.637,
7:   "measured_s": 300.005078,
8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
9:   "one_percent_low_fps": 141.502068857834,
10:   "p99_frame_ms": 6.999,
11:   "scene": "res://levels/l1_home_base/home_base.tscn",
12:   "scene_verified_running": true,
13:   "settings": {
14:     "adapter": "NVIDIA GeForce GTX 1050",
15:     "debug_build": false,
16:     "driver": "vulkan",
17:     "godot_version": "4.7.2-stable (official)",
18:     "renderer": "forward_plus",
19:     "resolution": "1920x1080",
20:     "vsync": "disabled"
21:   },
22:   "stall_threshold_ms": 100.0,
23:   "stalls": 0,
24:   "warmup_s": 60.0,
25:   "thresholds_stated_in_advance": {
26:     "avg_fps_min": 60,
27:     "one_percent_low_fps_min": 45,
28:     "stall_threshold_ms": 100,
29:     "allowed_stalls": null
30:   },
31:   "service": "live service on 8787 during the run",
32:   "evaluation": {
33:     "mode": "record-only (before L22)",
34:     "would_pass": {
35:       "avg_fps": true,
36:       "one_percent_low_fps": true
37:     }
38:   }
39: }

web search: 
web search: https://www.doc.govt.nz/footer-links/contact-us/office-by-name/north-island/rekohu-wharekauri-chatham-island-office/
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git rev-parse HEAD; git -C 'D:/ug-wt-rw-service' rev-parse HEAD; git status --short; rg -n 'AU_ZONES|NZ_REGIONS|Chatham|addressReason|Object.hasOwn|postcode|const regions|const country|CreateBusiness|timeZone|stats|Object.freeze' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts'; rg -n 'get attempts|recordAttempt|Object.freeze|structuredClone|MISSING|owner|create-business' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts'; rg -n '"'^'"\\s*(it|test)\\(|CommandType|ServiceMode|Choice|AddressReason|Country|Currency' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts'; rg -n 'displayed_state|save_png|checkpoints|camera_ready|show_view' 'client/debug/run_executor.gd'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 284ms:
95fbc62593ebe9433a42df4ef49ff4c6446af499
2997428753d722a1f35592b3f266112314ffdfb6
?? receipts/L1/round3-codex.md
9: * areas and the four separate simulation stats. The client renders them and computes none.
16:export type AddressReason = 'country-outside-au-nz' | 'region-unknown' | 'postcode-invalid'
22:  readonly postcode: string
39:  readonly timeZone: string
41:  readonly stats: Readonly<{ reputation: number; businessCredits: number; capability: number; industryContribution: number }>
73:const AU_REGIONS: Readonly<Record<string, string>> = Object.freeze({
77:/** New Zealand regions. All on Pacific/Auckland (the Chatham Islands are not a region and are out of scope). */
78:const NZ_REGIONS: readonly string[] = Object.freeze([
85:export const HOME_BASE_AREAS: HomeBase['areas'] = Object.freeze([
86:  Object.freeze({ id: 'office' as AreaId, label: 'Office' }),
87:  Object.freeze({ id: 'dispatch' as AreaId, label: 'Dispatch' }),
88:  Object.freeze({ id: 'equipment-bay' as AreaId, label: 'Equipment bay' }),
89:  Object.freeze({ id: 'vehicle-area' as AreaId, label: 'Vehicle area' }),
90:  Object.freeze({ id: 'drying-storage' as AreaId, label: 'Drying storage' }),
94:  Object.freeze(state.warehouse)
95:  Object.freeze(state.progression)
96:  if (state.consequence) Object.freeze(state.consequence)
98:    Object.freeze(state.business.address)
99:    Object.freeze(state.business.stats)
100:    Object.freeze(state.business)
102:  if (state.homeBase) Object.freeze(state.homeBase)
106:    if ('address' in command) Object.freeze(command.address)
107:    Object.freeze(command)
109:  Object.freeze(state.history)
110:  return Object.freeze(state)
135:/** Shape only: five text fields, exact key set. Whether the address is allowed is decided by addressReason. */
139:  if (Object.keys(a).sort().join(',') !== 'country,line1,postcode,region,suburb') return null
140:  if (!text(a.line1, 120) || !text(a.suburb, 80) || !text(a.region, 40) || !text(a.postcode, 10) || !text(a.country, 2)) return null
141:  return { line1: a.line1, suburb: a.suburb, region: a.region, postcode: a.postcode, country: a.country as Country }
145:export function addressReason(address: Address): AddressReason | null {
149:  const known = address.country === 'AU' ? Object.hasOwn(AU_REGIONS, address.region) : NZ_REGIONS.includes(address.region)
151:  if (!POSTCODE.test(address.postcode)) return 'postcode-invalid'
155:function timeZoneFor(address: Address): string {
214:    const reason = addressReason(command.address)
223:        timeZone: timeZoneFor(command.address),
224:        stats: { reputation: 0, businessCredits: 0, capability: 0, industryContribution: 0 },
28:export const LOCAL_TEST_IDENTITY: Identity = Object.freeze({ id: 'local-test-identity', roles: Object.freeze(['technician', 'owner']) })
72:/** The role a command needs. Only the business profile is an owner action at L1; everything else is the scenario role. */
75:  return type === 'create-business' ? 'owner' : state.role
127:  get attempts(): readonly AttemptEntry[] {
133:   * The acting identity must exist and hold the role the command needs: 'owner' for create-business (L1),
140:    this.recordAttempt('command', typeof actor === 'string' ? actor : null, input, null, result)
146:    this.recordAttempt('command', typeof actor === 'string' ? actor : null, null, null,
153:    this.recordAttempt('control', null, null, control, { ok: false, code: 'invalid-command', state: this.state }, status)
167:      this.auditLog.push(Object.freeze({ seq: this.auditLog.length + 1, actor: typeof actor === 'string' ? actor : null, commandId, reason }))
178:  private recordAttempt(kind: AttemptEntry['kind'], actor: string | null, input: unknown, control: AttemptEntry['control'],
184:      input: input === undefined ? null : structuredClone(input),
190:      state: structuredClone(result.state),
192:    this.attemptLog.push(Object.freeze(entry))
207:    this.recordAttempt('control', null, null, 'reset', { ok: true, state: this.state, replayed: false })
215:    this.recordAttempt('control', null, commands, 'fixture', result)
237:    this.recordAttempt('control', null, stage, 'goto', result)
22:  it('WorldState required keys are exactly the keys the reducer produces', () => {
28:  it('every stage the reducer reaches is in the Stage enum, and every enum value is reachable', () => {
32:  it('every result code the reducer returns is in the ResultCode enum', () => {
49:  it('service-level codes and denial reasons match what the service returns', () => {
57:  it('every address refusal reason the reducer returns is in the AddressReason enum, and each is reachable', () => {
63:    expect(reasons).toEqual(defs.AddressReason.enum)
66:  it('the Country and Currency enums are exactly the values both country paths produce, and a business carries the five listed areas in order', () => {
77:    expect([...new Set(made.map(s => s.business?.address.country))].sort()).toEqual([...defs.Country.enum].sort())
78:    expect([...new Set(made.map(s => s.business?.currency))].sort()).toEqual([...defs.Currency.enum].sort())
85:  it('the CommandType enum is exactly the set of types the reducer accepts (review L1 round 2, finding 2)', () => {
102:    expect([...acceptedTypes].sort()).toEqual([...defs.CommandType.enum].sort())
105:  it('the Choice enum is exactly the set of choices a decide command may carry', () => {
106:    const acceptedChoices = new Set<string>()
108:      if (reduceWorld(createWorld(), { id: 'a', expectedRevision: 0, type: 'decide', choice }).ok) acceptedChoices.add(choice)
110:    expect([...acceptedChoices].sort()).toEqual([...defs.Choice.enum].sort())
113:  it('the ServiceMode enum is exactly the set of modes the service constructs', () => {
118:    expect([...constructed].sort()).toEqual([...defs.ServiceMode.enum].sort())
121:  it('both consequence kinds are produced and listed', () => {
131:  it('embeds the schema hash and is deterministic', () => {
137:  it('hash ignores CRLF vs LF', () => {
6:## checkpoints or file hash do not match the run file.
15:##  "checkpoints": [{"name": "after-decide", "after_action": 1}]}
16:## A checkpoint may name a camera view ("camera": "wide"). With --rw-checkpoints=<dir> (filmed level runs, not headless),
54:	var checkpoints: Array = spec.get("checkpoints", [])
58:	var checkpoints_hit: Array = []
61:	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
63:	if scene != null and scene.has_method("camera_ready"):
64:		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
66:	await _checkpoint(checkpoints, 0, checkpoints_hit)
96:		await _checkpoint(checkpoints, actions_run, checkpoints_hit)
120:		"checkpoints_hit": checkpoints_hit,
135:func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
136:	for c in checkpoints:
149:	if view != "" and scene.has_method("show_view"):
150:		await scene.show_view(view)
153:	if scene.has_method("displayed_state"):
154:		_display[name] = scene.displayed_state()
159:	img.save_png(_checkpoint_dir.path_join(name + ".png"))
178:	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}

codex
Fresh service checks pass: 117 tests and strict TypeScript checking. The remaining blocker is audit coverage: a visible CSG or MultiMesh placeholder would bypass the mesh collector. The Brisbane fixture satisfies L1; broader address and local-time coverage, JPEG validation, and snapshot trust remain limitations to report as notes.
web search: 
web search: https://dcj.nsw.gov.au/about-us/daylight-saving/definitions-of-time-and-how-time-is-regulated.html
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys
sys.stdout.reconfigure(encoding='utf-8')
from pathlib import Path
for file,lo,hi in [('D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts',65,85),('D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts',135,160),('D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts',200,230),('tools/check_completion.py',220,270),('receipts/L1/level-run.json',1,45)]:
 print('\\nFILE '+file)
 for i,line in enumerate(Path(file).read_text(encoding='utf-8').splitlines(),1):
  if lo<=i<=hi:print(f'{i}: {line}')
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 211ms:

FILE D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts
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

FILE D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts
135: /** Shape only: five text fields, exact key set. Whether the address is allowed is decided by addressReason. */
136: function parseAddress(value: unknown): Address | null {
137:   if (!value || typeof value !== 'object' || Array.isArray(value)) return null
138:   const a = value as Record<string, unknown>
139:   if (Object.keys(a).sort().join(',') !== 'country,line1,postcode,region,suburb') return null
140:   if (!text(a.line1, 120) || !text(a.suburb, 80) || !text(a.region, 40) || !text(a.postcode, 10) || !text(a.country, 2)) return null
141:   return { line1: a.line1, suburb: a.suburb, region: a.region, postcode: a.postcode, country: a.country as Country }
142: }
143: 
144: /** Why an address is refused, or null when it is an Australian or New Zealand address the service accepts. */
145: export function addressReason(address: Address): AddressReason | null {
146:   if (address.country !== 'AU' && address.country !== 'NZ') return 'country-outside-au-nz'
147:   // Own properties only: `in` also found inherited names (toString, constructor, __proto__), so those passed as regions
148:   // and the state took an object-valued time zone (review L1 round 1, finding 1).
149:   const known = address.country === 'AU' ? Object.hasOwn(AU_REGIONS, address.region) : NZ_REGIONS.includes(address.region)
150:   if (!known) return 'region-unknown'
151:   if (!POSTCODE.test(address.postcode)) return 'postcode-invalid'
152:   return null
153: }
154: 
155: function timeZoneFor(address: Address): string {
156:   return address.country === 'AU' ? AU_REGIONS[address.region] : 'Pacific/Auckland'
157: }
158: 
159: function parseCommand(value: unknown): WorldCommand | null {
160:   if (!value || typeof value !== 'object' || Array.isArray(value)) return null

FILE D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts
200:     next = {
201:       ...state,
202:       stage: 'consequence',
203:       warehouse: { ...state.warehouse, availableCapacity: supported ? 60 : 20 },
204:       consequence: supported
205:         ? { kind: 'support-requested', summary: 'The fictional response waits for qualified support. Capacity is reserved and the customer receives an honest delay.' }
206:         : { kind: 'work-stopped', summary: 'The fictional response is stopped because site risks and support were not confirmed. Rework consumes capacity; rushing did not complete the job.' },
207:     }
208:   } else if (command.type === 'reflect' && state.stage === 'consequence') {
209:     next = { ...state, stage: 'reflected', progression: { ...state.progression, reflections: 1 } }
210:   } else if (command.type === 'complete' && state.stage === 'reflected') {
211:     next = { ...state, stage: 'complete', progression: { ...state.progression, completedScenarios: 1 } }
212:   } else if (command.type === 'create-business') {
213:     // The address rule is checked before "already exists", so a refused address is always reported as such (L1 NEG-1).
214:     const reason = addressReason(command.address)
215:     if (reason) return { ok: false, code: 'invalid-address', reason, state }
216:     if (state.business) return { ok: false, code: 'invalid-stage', state }
217:     next = {
218:       ...state,
219:       business: {
220:         name: command.name,
221:         address: { ...command.address },
222:         currency: command.address.country === 'AU' ? 'AUD' : 'NZD',
223:         timeZone: timeZoneFor(command.address),
224:         stats: { reputation: 0, businessCredits: 0, capability: 0, industryContribution: 0 },
225:       },
226:       homeBase: { areas: HOME_BASE_AREAS },
227:     }
228:   } else {
229:     return { ok: false, code: 'invalid-stage', state }
230:   }

FILE tools/check_completion.py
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

FILE receipts/L1/level-run.json
1: {
2:   "client_commit": "cd43e93b56f55ec86bb1bceb0e92a761109bedb0",
3:   "client_tree_clean": true,
4:   "service_commit": "2997428753d722a1f35592b3f266112314ffdfb6",
5:   "service_tree_clean": true,
6:   "run": "l1-home-base",
7:   "film": {
8:     "fps": 30,
9:     "resolution": "1920x1080",
10:     "note": "Movie Maker recording; record-keeping only, never a performance measure"
11:   },
12:   "client_exit": 0,
13:   "attempts_before": 0,
14:   "problems": [],
15:   "avi_frames": [
16:     281,
17:     281,
18:     281
19:   ],
20:   "avi_sha256": "1ca788bbd5a07bfe279337321352f5338a64deb0aa8d7db702b252c279d8032b",
21:   "avi_bytes": 36455988,
22:   "checkpoints": {
23:     "wide": "checkpoints\\wide.png",
24:     "office": "checkpoints\\office.png",
25:     "equipment-bay": "checkpoints\\equipment-bay.png"
26:   },
27:   "controls": {
28:     "display shows a business name the service never held": true,
29:     "display shows a stat value the service never held": true,
30:     "display shows a field the service does not hold": true,
31:     "checkpoint without a display snapshot": true,
32:     "missing checkpoint frame": true,
33:     "blank checkpoint frame": true,
34:     "checkpoint frame at the wrong resolution": true,
35:     "film truncated to its header": true,
36:     "film that is not an AVI": true,
37:     "film whose frame chunks hold no images": true,
38:     "film whose frame chunks hold bare JPEG markers": true
39:   },
40:   "verdict": "PASS"
41: }

web search: 
web search: 'Broken Hill'
codex
1. **BLOCKING — A placeholder cube can bypass the scene audit.** Input: add a visible `CSGBox3D`, or a `MultiMeshInstance3D` containing a `BoxMesh`, to the otherwise valid world. Expected: reject the primitive and audit its material and geometry. Actual, established by source inspection: [home_base.gd:139](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:139>) collects only `MeshInstance3D`; [scene_audit.gd:62](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:62>) audits only that list. These other renderers escape every check and the triangle count. [Godot’s CSG documentation](https://docs.godotengine.org/en/stable/classes/class_csgbox3d.html) confirms the separate inheritance. Reject unsupported geometry renderers and add controls for them. This custom counterexample was source-traced, not executed.

2. **NOTE — ACC-1a’s recorded profile and service ownership are supported.** Input: the fictional QLD profile, individually missing fields, and added currency, time-zone, stats or area fields. Expected: accept the complete profile and refuse malformed or client-owned values. Actual: fresh probes passed; the recorded profile holds AUD, Australia/Brisbane, four separate zero stats and five service-defined areas. [scenario.ts:212](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:212) computes these values. The missing-postcode action is independently refused in [service-evidence.json:1](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/L1/l1-home-base.service-evidence.json:1>).

3. **NOTE — Address coverage is narrower than all Australian/New Zealand addresses.** Input: fictional QLD/`0000`/AU and Waitangi/Chatham Islands/`8942`/NZ profiles. Expected under a general address-validity claim: postal consistency and NZ geographic coverage. Actual: the first is accepted without postal verification; the second is refused `region-unknown`. [scenario.ts:145](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:145) checks country, region membership and four digits; line 77 explicitly excludes Chathams. [DOC documents the Chathams postal locality](https://www.doc.govt.nz/footer-links/contact-us/office-by-name/north-island/rekohu-wharekauri-chatham-island-office/). The implemented rule excludes non-AU/NZ country codes, but does not verify an address’s physical location.

4. **NOTE — Per-state time zones miss local exceptions.** Input: a fictional Broken Hill/NSW/2880/AU profile. Expected local zone: Australia/Broken_Hill. Actual: Australia/Sydney, from [scenario.ts:74](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:74). [NSW’s official time definitions](https://dcj.nsw.gov.au/about-us/daylight-saving/definitions-of-time-and-how-time-is-regulated.html) confirm Broken Hill’s different time. The Brisbane fixture passes; a general local-time guarantee would be stronger than this implementation.

5. **NOTE — ACC-1b’s actual frames and named controls are supported.** Input: the built world and the existing audit mutations. Expected: five visible labelled areas, with primitives, wrong/unaudited materials, empty geometry, scaled UVs and missing areas refused. Actual: `wide.png` shows all five areas and labels; the scene suite completed with 55 meshes, 1,032 triangles and twelve controls caught. Material controls also printed twelve caught and PASS, although their final process exit status was unavailable. Controls are defined at [scene_audit.gd:216](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:216>). Finding 1 limits the audit’s completeness.

6. **NOTE — Geometry and material identity checks have further limits.** Input: audited arrays rendered using a different primitive mode, or an otherwise matching material containing an arbitrary texture with the canonical resource path. Expected under a content-identity claim: refuse both substitutions. Actual by source inspection: [scene_audit.gd:93](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:93>) hashes arrays without primitive mode; [scene_audit.gd:175](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:175>) compares nested resources by path. Neither custom substitution was executed.

7. **NOTE — ACC-1c is supported by the film and corroborating code.** Input: the opening camera sequence. Expected: a wide shot continuously tilts and zooms toward the building. Actual: inspected opening frames show the transition; [home_base.gd:197](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:197>) interpolates position, target and field of view. The film supplies visual evidence; camera code corroborates it. The automated assertions alone would not reject a fixed camera.

8. **NOTE — ACC-1d is supported.** Input: the opening and three checkpoint views. Expected: Home Base, Missions, Training, Business, Community, Opportunities, plus four separate stat headings. Actual: all inspected views retain these exact labels and headings. [hud.gd:8](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/ui/hud.gd:8>) defines them; missing service values initially appear as `-`.

9. **NOTE — RUL-1 binds reported text correctly, but still requires frame review.** Input: the saved record and forged display values. Expected: bind each checkpoint display to service state and reject fabricated values. Actual: completion and display checks passed; forged business names, stats and extra fields were rejected. [check_completion.py:252](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:252>) binds recorded states to service attempts; [run_level.py:217](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:217>) compares snapshots against those states. [run_executor.gd:154](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:154>) records client-reported control text, which cannot independently prove visibility or detect an unreported overlay. Snapshots therefore remain dependent on client code and the frames.

10. **NOTE — NEG-1 is independently evidenced.** Input: the recorded US-address command after profile creation. Expected: refusal with a reason and unchanged state. Actual: service attempt 3 records HTTP 400, `invalid-address`, `country-outside-au-nz`; its entire state equals the preceding accepted state. This is service evidence, not solely a client assertion. Location: [service-evidence.json:1](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/L1/l1-home-base.service-evidence.json:1>).

11. **NOTE — Completion evidence and controls pass.** Input: the saved specification, record, service evidence, AVI and checkpoint PNGs. Expected: four actions, thirty passing assertions, three checkpoints and reason-specific control failures. Actual: completion was ACCEPTED; display and film checks returned no problems; all eleven run controls passed through in-memory file operations. All 281 AVI images independently decoded at 1920×1080, and the film hash matches [level-run.json:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/L1/level-run.json:20>). Visual checks supplement the assertions for camera and HUD requirements.

12. **NOTE — The film checker still accepts malformed JPEG payloads.** Input: sixty frame chunks containing JPEG markers and padding, but no valid image. Expected: reject undecodable frames. Actual: the reproduced in-memory counterexample returned `(60,60,60)` and no film problems. [run_level.py:87](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:87>) checks markers and size rather than decoding. Independent decoding established that the actual saved film is valid.

13. **NOTE — Service tests are meaningful; attempt evidence remains mutable in process.** Input: accepted/refused/malformed commands, duplicate business, replay, role denial and enum reachability cases. Expected: meaningful failures on regressions. Actual: fresh scoped Vitest passed **117/117**, and strict TypeScript checking returned zero diagnostics; no new unfailable test was found. Whole-set enum checks are in [schema.test.ts:85](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts:85). Separately, modifying nested data returned by `service.attempts` changes subsequent evidence while current state remains unchanged: [world-service.ts:127](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:127) returns shallowly protected entries. This was reproduced in process; no HTTP exploit was demonstrated.

14. **NOTE — Documentation needs qualified claims.** Input: compare current receipts with HANDOFF and ASSET_LOG. Expected: current counts and bounded claims. Actual: HANDOFF’s initial bullets retain ten run controls/seven scene controls, while later text and current evidence show eleven/twelve; “every mesh” is too broad because of finding 1. Locations: [HANDOFF.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:10>) and [ASSET_LOG.md:27](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:27>). The dark dehumidifier and empty vehicle slab are disclosed. Recorded client code matches reviewed code despite a later receipt-only commit. The fixture uses fictional businesses and a local test identity; no spend, credential acquisition or publishing occurred during this review. No tracked files were changed.

VERDICT: BLOCKED
REVIEWED-HEAD: 95fbc62593ebe9433a42df4ef49ff4c6446af499
tokens used
113,026
1. **BLOCKING — A placeholder cube can bypass the scene audit.** Input: add a visible `CSGBox3D`, or a `MultiMeshInstance3D` containing a `BoxMesh`, to the otherwise valid world. Expected: reject the primitive and audit its material and geometry. Actual, established by source inspection: [home_base.gd:139](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:139>) collects only `MeshInstance3D`; [scene_audit.gd:62](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:62>) audits only that list. These other renderers escape every check and the triangle count. [Godot’s CSG documentation](https://docs.godotengine.org/en/stable/classes/class_csgbox3d.html) confirms the separate inheritance. Reject unsupported geometry renderers and add controls for them. This custom counterexample was source-traced, not executed.

2. **NOTE — ACC-1a’s recorded profile and service ownership are supported.** Input: the fictional QLD profile, individually missing fields, and added currency, time-zone, stats or area fields. Expected: accept the complete profile and refuse malformed or client-owned values. Actual: fresh probes passed; the recorded profile holds AUD, Australia/Brisbane, four separate zero stats and five service-defined areas. [scenario.ts:212](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:212) computes these values. The missing-postcode action is independently refused in [service-evidence.json:1](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/L1/l1-home-base.service-evidence.json:1>).

3. **NOTE — Address coverage is narrower than all Australian/New Zealand addresses.** Input: fictional QLD/`0000`/AU and Waitangi/Chatham Islands/`8942`/NZ profiles. Expected under a general address-validity claim: postal consistency and NZ geographic coverage. Actual: the first is accepted without postal verification; the second is refused `region-unknown`. [scenario.ts:145](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:145) checks country, region membership and four digits; line 77 explicitly excludes Chathams. [DOC documents the Chathams postal locality](https://www.doc.govt.nz/footer-links/contact-us/office-by-name/north-island/rekohu-wharekauri-chatham-island-office/). The implemented rule excludes non-AU/NZ country codes, but does not verify an address’s physical location.

4. **NOTE — Per-state time zones miss local exceptions.** Input: a fictional Broken Hill/NSW/2880/AU profile. Expected local zone: Australia/Broken_Hill. Actual: Australia/Sydney, from [scenario.ts:74](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:74). [NSW’s official time definitions](https://dcj.nsw.gov.au/about-us/daylight-saving/definitions-of-time-and-how-time-is-regulated.html) confirm Broken Hill’s different time. The Brisbane fixture passes; a general local-time guarantee would be stronger than this implementation.

5. **NOTE — ACC-1b’s actual frames and named controls are supported.** Input: the built world and the existing audit mutations. Expected: five visible labelled areas, with primitives, wrong/unaudited materials, empty geometry, scaled UVs and missing areas refused. Actual: `wide.png` shows all five areas and labels; the scene suite completed with 55 meshes, 1,032 triangles and twelve controls caught. Material controls also printed twelve caught and PASS, although their final process exit status was unavailable. Controls are defined at [scene_audit.gd:216](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:216>). Finding 1 limits the audit’s completeness.

6. **NOTE — Geometry and material identity checks have further limits.** Input: audited arrays rendered using a different primitive mode, or an otherwise matching material containing an arbitrary texture with the canonical resource path. Expected under a content-identity claim: refuse both substitutions. Actual by source inspection: [scene_audit.gd:93](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:93>) hashes arrays without primitive mode; [scene_audit.gd:175](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:175>) compares nested resources by path. Neither custom substitution was executed.

7. **NOTE — ACC-1c is supported by the film and corroborating code.** Input: the opening camera sequence. Expected: a wide shot continuously tilts and zooms toward the building. Actual: inspected opening frames show the transition; [home_base.gd:197](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:197>) interpolates position, target and field of view. The film supplies visual evidence; camera code corroborates it. The automated assertions alone would not reject a fixed camera.

8. **NOTE — ACC-1d is supported.** Input: the opening and three checkpoint views. Expected: Home Base, Missions, Training, Business, Community, Opportunities, plus four separate stat headings. Actual: all inspected views retain these exact labels and headings. [hud.gd:8](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/ui/hud.gd:8>) defines them; missing service values initially appear as `-`.

9. **NOTE — RUL-1 binds reported text correctly, but still requires frame review.** Input: the saved record and forged display values. Expected: bind each checkpoint display to service state and reject fabricated values. Actual: completion and display checks passed; forged business names, stats and extra fields were rejected. [check_completion.py:252](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:252>) binds recorded states to service attempts; [run_level.py:217](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:217>) compares snapshots against those states. [run_executor.gd:154](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:154>) records client-reported control text, which cannot independently prove visibility or detect an unreported overlay. Snapshots therefore remain dependent on client code and the frames.

10. **NOTE — NEG-1 is independently evidenced.** Input: the recorded US-address command after profile creation. Expected: refusal with a reason and unchanged state. Actual: service attempt 3 records HTTP 400, `invalid-address`, `country-outside-au-nz`; its entire state equals the preceding accepted state. This is service evidence, not solely a client assertion. Location: [service-evidence.json:1](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/L1/l1-home-base.service-evidence.json:1>).

11. **NOTE — Completion evidence and controls pass.** Input: the saved specification, record, service evidence, AVI and checkpoint PNGs. Expected: four actions, thirty passing assertions, three checkpoints and reason-specific control failures. Actual: completion was ACCEPTED; display and film checks returned no problems; all eleven run controls passed through in-memory file operations. All 281 AVI images independently decoded at 1920×1080, and the film hash matches [level-run.json:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/L1/level-run.json:20>). Visual checks supplement the assertions for camera and HUD requirements.

12. **NOTE — The film checker still accepts malformed JPEG payloads.** Input: sixty frame chunks containing JPEG markers and padding, but no valid image. Expected: reject undecodable frames. Actual: the reproduced in-memory counterexample returned `(60,60,60)` and no film problems. [run_level.py:87](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:87>) checks markers and size rather than decoding. Independent decoding established that the actual saved film is valid.

13. **NOTE — Service tests are meaningful; attempt evidence remains mutable in process.** Input: accepted/refused/malformed commands, duplicate business, replay, role denial and enum reachability cases. Expected: meaningful failures on regressions. Actual: fresh scoped Vitest passed **117/117**, and strict TypeScript checking returned zero diagnostics; no new unfailable test was found. Whole-set enum checks are in [schema.test.ts:85](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts:85). Separately, modifying nested data returned by `service.attempts` changes subsequent evidence while current state remains unchanged: [world-service.ts:127](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:127) returns shallowly protected entries. This was reproduced in process; no HTTP exploit was demonstrated.

14. **NOTE — Documentation needs qualified claims.** Input: compare current receipts with HANDOFF and ASSET_LOG. Expected: current counts and bounded claims. Actual: HANDOFF’s initial bullets retain ten run controls/seven scene controls, while later text and current evidence show eleven/twelve; “every mesh” is too broad because of finding 1. Locations: [HANDOFF.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:10>) and [ASSET_LOG.md:27](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:27>). The dark dehumidifier and empty vehicle slab are disclosed. Recorded client code matches reviewed code despite a later receipt-only commit. The fixture uses fictional businesses and a local test identity; no spend, credential acquisition or publishing occurred during this review. No tracked files were changed.

VERDICT: BLOCKED
REVIEWED-HEAD: 95fbc62593ebe9433a42df4ef49ff4c6446af499

REVIEWED-HEAD: 95fbc62593ebe9433a42df4ef49ff4c6446af499
