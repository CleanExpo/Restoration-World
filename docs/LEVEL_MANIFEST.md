# LEVEL MANIFEST v0.5 — Restoration World (RATIFIED by the founder; onboarding change, 21 modules)

Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1–12, L19 = modules 13–21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change was ratified by the founder in chat (recorded below). Gate G2 stays a global gate: no level (L1–L24) is DONE until the founder has ratified the manifest version in use, which is now v0.5.

Change log v0.4 → v0.5:
- Onboarding count set to 21, per Spec 03 section 9.5 (Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING") and the founder's answer "build to 21" (GOVERNANCE.md, grill decisions).
- The Founder Master figure of 24 is not verified. The conflict is logged in DECISION_REGISTER.md (DR-001). If the Founder Master is later shown to say 24, a new manifest version re-scopes L19; nothing else changes.
- L18: D-onboarding blocker removed.
- L19: modules 13–24 → 13–21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
- Wording only (review D3 note 3): the D-assessors and D-identity lines now name L19 explicitly. L19 was already blocked through its L24 prerequisite; no prerequisite edge changed.
- Not applied, queued for the next manifest version (review D3 notes 4 and 5): crosswalk row 9.12 should name D-identity as well as D-assessors and add ACC-24b; PRF-22 needs an allowed stall count stated when the founder confirms it.

Founder decisions recorded 9 October that shape this manifest:
- Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
- This game covers Business Coaching, the Staff pathways and NRPG onboarding.
- Build ahead of the Founder Master's order, playable slice only (L1–L8), fictional data.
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

## TIER A — Owner-first vertical slice (L1–L8)

### L1 — Business profile and home base
- Prerequisites: none.
- ACC-1a owner creates a fictional business profile with an Australian address (AUD, local time).
- ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
- ACC-1c owner camera: wide shot tilting to the building.
- ACC-1d HUD: six-item top nav and four-stat header.
- RUL-1 home base state comes from the service.
- NEG-1 a profile with an address outside both Australia and New Zealand is refused.

### L2 — Technician claim: loop proof and instance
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

### L3 — Workforce, roles and recruitment
- Prerequisites: L1.
- ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
- ACC-3b one person holds two roles; one shared record; no duplicate identity.
- ACC-3c each role sees and performs only its permitted actions.
- ACC-3d owner posts a role vacancy and selects a fictional candidate; the hire adds a person record.
- RUL-3a a role change keeps earned progression.
- NEG-3a a role attempts an action outside its permissions; denied with reason and audit entry.
- NEG-3b a role attempts to read restricted information of another role; access denied.

### L4 — Baseline capability and first resource decision
- Prerequisites: L3.
- ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
- ACC-4b owner makes one resource or training decision; consequence visible.
- ACC-4c the same baseline and decision are available in the non-game dashboard with identical outcomes (RUL-4 parity).
- ACC-4d every decision card has a text alternative and keyboard-only operation.
- NEG-4a a simulated value shown without its simulation label fails.
- NEG-4b the four progression values (Reputation, Business Credits, Capability, Industry Contribution) combined into one number fails.

### L5 — Claim management and fairness
- Prerequisites: L2, L3.
- ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
- ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5a).
- ACC-5c claim progresses with no two roles online at once.
- ACC-5d fairness: a two-person business with excellent quality outscores a larger business with poor quality on the same claim (RUL-5b).
- RUL-5c every claim-quality deduction traces to a stated rule (explainable scoring).

### L6 — Regional map, Queensland
- Prerequisites: L1.
- ACC-6a map zooms Australia → Queensland.
- ACC-6b claim cluster shows as an operational marker from service state.
- ACC-6c breadcrumb shows WORLD → REGION → NETWORK → BUSINESS.
- NEG-6 a decorative region with no operational data is flagged.

### L7 — Mission Control twin
- Prerequisites: L3, L4.
- ACC-7a owner view shows staff, equipment and capability with provenance on every value.
- ACC-7b simulated values labelled "simulation".
- ACC-7c Mission Control World tab reads the same state (parity).
- NEG-7 a value without provenance fails.

### L8 — Business coaching: first session
- Prerequisites: L1–L5.
- ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
- RUL-8a no registration wall before the world is visible.
- NEG-8 a streak loss, timer or purchase-to-progress in the flow fails.

---

## TIER B — Staff pathways, coaching depth, onboarding, content (L9–L20)

### L9 — Team development, trainer role and culture
- Prerequisites: L3, L4.
- ACC-9a owner assigns training and mentoring; workload and fatigue shown.
- ACC-9b a trainer-role user runs a session; the mentee's record updates and the trainer gains Industry Contribution (trainer action, distinct from owner-assigned training).
- ACC-9c team culture score shown and labelled simulation.
- RUL-9 mentoring raises a mentee's capability more than attendance alone.

### L10 — Management and operations
- Prerequisites: L3, L5.
- ACC-10 manager allocates resources, supervises a claim and runs a quality check, each permitted by role.
- NEG-10 a supervisor attempts an owner-only action; denied.

### L11 — Administration
- Prerequisites: L3, L5.
- ACC-11 admin completes intake, customer communication and document control.
- RUL-11 poor documentation lowers claim quality.

### L12 — Estimator
- Prerequisites: L3, L5.
- ACC-12 estimator completes scope and estimate; estimate error produces a consequence.

### L13 — Temporary and surge worker
- Prerequisites: L2, L3.
- ACC-13 completes short onboarding and one simple authorised task.
- NEG-13 attempts a task outside authority; refused.

### L14 — Business growth, finances, succession and branches
- Prerequisites: L5, L9.
- ACC-14a capacity and branch expansion change only from earned capability and quality.
- ACC-14b owner names a successor for a senior role; succession shown.
- ACC-14c home base visual upgrade occurs only when a capability milestone is reached.
- RUL-14a spending alone changes no growth value.
- RUL-14b business finances change only from decisions and claim outcomes.
- NEG-14 a cosmetic upgrade with no capability milestone is refused.

### L15 — Equipment and supplier bay
- Prerequisites: L1.
- ACC-15 supplier demo available.
- RUL-15 buying a supplier item changes no earned value.

### L16 — Events and Demo Day hall
- Prerequisites: L8.
- ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
- RUL-16 each stage yields its stated value.

### L17 — Claim loss set (12 scenarios × 3 tiers)
- Prerequisites: L2, L5.
- ACC-17a 36 scenarios load from data validated against the authoring schema.
- ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
- RUL-17 a mastered scenario yields no repeat major points (farming test).

### L18 — NRPG onboarding modules 1–12
- Prerequisites: L1, L3.
- ACC-18a modules 1–12 completed in order.
- ACC-18b each module records a learned state, never demonstrated.
- ACC-18c art compliance check on this level's screens (quality-bar points 1–7).

### L19 — NRPG onboarding modules 13–21, eligibility display
- Prerequisites: L18; L24 (evidence verification). BLOCKED by D-assessors and D-identity via its L24 prerequisite.
- ACC-19a modules 13–21 completed.
- ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
- NEG-19 eligibility shown with fewer than all modules fails.
- ACC-19c art compliance check on this level's screens.

### L20 — Interlocking claim across roles
- Prerequisites: L10, L11, L12, L13.
- ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
- RUL-20 a technician error creates a documentation consequence for the administrator.
- ACC-20c asynchronous: progresses with no two roles online together.

---

## TIER C — Polish (L21–L22)

### L21 — Art direction pass
- Prerequisites (explicit list): L1–L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
- ACC-21 all seven quality-bar points pass on the reviewer's frames for every screen in L1–L17 and L20.
- MAT semantic audit on every mesh used in those levels.

### L22 — Performance and presets
- Prerequisites: L21.
- PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.

---

## TIER D — Blocked (L23–L24)

### L23 — Identity and resume
- Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
- ACC-23a player signs in on one device; progress saved.
- ACC-23b same player resumes on a second device; progress identical.
- NEG-23a a second person cannot read the first person's progress.
- NEG-23b a role change does not duplicate the person record.

### L24 — Learning and community records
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
| 9.6A | First session, technician | L2 ACC-2a–2d | covered for the single claim |
| 9.7 | Business fairness | L5 ACC-5d, RUL-5b | covered |
| 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 ACC-23a–b | covered |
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
- G2 (v0.5 onboarding change): RATIFIED by the founder (Phill McGurk) in chat, 11 October 2026: 21 modules; L18 = 1–12, L19 = 13–21. Ratified text is the committed v0.5 file.
- Approve or reject each GAP row listed above (not approved as deferrals).
- Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).

## Scoped decisions (not part of ratification)
- D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.
