Reading additional input from stdin...
OpenAI Codex v0.160.1
--------
workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
model: gpt-6.1-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: high
reasoning summaries: none
session id: 01a1282b-9204-7831-82f0-5e99f4b0b246
--------
user
Read docs\DESIGN-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the design review prompt and follow its workflow.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs\\DESIGN-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 319ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# Design review brief (cross-vendor, round D1)

You are an independent reviewer. Read only these files: docs/BRIEF.md, docs/LEVEL_MANIFEST.md, docs/RESTORATION_WORLD_BLUEPRINT.md, docs/PLAYER_PATHWAY_MAP.md, docs/GAME_SYSTEMS_CONTRACT.md, docs/PROGRESSION_EVIDENCE_MODEL.md, docs/SCENARIO_AUTHORING_SPEC.md.

Check the five design documents against the brief and manifest:
- Does any statement contradict the brief, the manifest, or another design document?
- Does any rule or test ID cited not exist in the manifest, or mean something different there?
- Does any document give the Godot client authority over a rule, or claim an evidence level the manifest forbids?
- Is anything invented that the brief does not support, presented as decided?
- Are the open decisions (onboarding count, assessors, identity, GAP rows) stated accurately and not silently resolved?

Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line = 0; Get-Content -LiteralPath '"'docs/BRIEF.md' | ForEach-Object { "'$line++; '"'{0,4}: {1}' -f "'$line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line = 0; Get-Content -LiteralPath '"'docs/LEVEL_MANIFEST.md' | ForEach-Object { "'$line++; '"'{0,4}: {1}' -f "'$line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line = 0; Get-Content -LiteralPath '"'docs/RESTORATION_WORLD_BLUEPRINT.md' | ForEach-Object { "'$line++; '"'{0,4}: {1}' -f "'$line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line = 0; Get-Content -LiteralPath '"'docs/PLAYER_PATHWAY_MAP.md' | ForEach-Object { "'$line++; '"'{0,4}: {1}' -f "'$line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line = 0; Get-Content -LiteralPath '"'docs/GAME_SYSTEMS_CONTRACT.md' | ForEach-Object { "'$line++; '"'{0,4}: {1}' -f "'$line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line = 0; Get-Content -LiteralPath '"'docs/PROGRESSION_EVIDENCE_MODEL.md' | ForEach-Object { "'$line++; '"'{0,4}: {1}' -f "'$line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line = 0; Get-Content -LiteralPath '"'docs/SCENARIO_AUTHORING_SPEC.md' | ForEach-Object { "'$line++; '"'{0,4}: {1}' -f "'$line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 362ms:
   1: # RESTORATION WORLD BLUEPRINT (design v0.1, draft for review)
   2: 
   3: Implements: Spec 03 sections 9.2, 9.14 (one world state, hub and instance). Source of truth for scope: BRIEF v1.3 and LEVEL_MANIFEST v0.4. Nothing here changes either.
   4: 
   5: ## What it is
   6: - A persistent restoration-industry game. The player runs a fictional restoration business and grows it through consequence, not spending.
   7: - Owner first. Technician content is one claim (L2). Business Coaching, Staff pathways and NRPG onboarding are in scope. All data is fictional; one local test identity.
   8: 
   9: ## One world state, many renderers (BRIEF architecture rule)
  10: - Service: headless, deterministic, event-sourced (TypeScript, Unite-Group apps/web). It owns every rule, every value and every permission.
  11: - Godot 4.7 client: draws the world, captures input, sends commands. It never computes an effect and never stores truth.
  12: - Mission Control World tab and the non-game dashboard read the same state (L4 RUL-4, L7 ACC-7c).
  13: - Command shape follows scenario.ts: command, expectedRevision, replay. A stale revision is rejected, never merged.
  14: 
  15: ## Hub and instance (9.14)
  16: - Hub: home base (L1). Always present, shows earned state.
  17: - Instance: a claim site (L2). The player enters, acts, and returns to the hub with the change visible (ACC-2e).
  18: - District map (L6): WORLD, REGION, NETWORK, BUSINESS breadcrumb. Decorative regions with no operational data are flagged (NEG-6).
  19: 
  20: ## Four separate values
  21: - Reputation, Business Credits, Capability, Industry Contribution. Never combined into one number (NEG-4b).
  22: - Simulated values always carry the label "simulation" and a provenance tag: verified, self-declared, simulated, inferred (ACC-4a, NEG-7).
  23: 
  24: ## Evidence ladder
  25: - LEARNED, REMEMBERED, SIMULATED, DEMONSTRATED, VERIFIED. Detail in PROGRESSION_EVIDENCE_MODEL.md.
  26: - The word "certified" is never used against a person.
  27: 
  28: ## Region and presentation
  29: - Australian and New Zealand addresses, AUD, local time (Australia/Brisbane for the test business).
  30: - Visual language and the seven art quality-bar points are checked at L21 and per screen in L18/L19.
  31: - Budget: under 150,000 triangles on screen, under 2 GB textures resident.
  32: 
  33: ## Out of scope (approved deferrals, decision 5)
  34: - External training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
  35: ## Not yet approved (GAP rows, shown in the manifest crosswalk)
  36: - Referral and plumbing partner; returning professional; work placement and career entry; disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.

 succeeded in 412ms:
   1: # RESTORATION WORLD �?" BRIEF v1.3 (Godot 4.7 client, staged build)
   2: 
   3: ## AUTHORITY
   4: - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
   5: - Source order, highest first:
   6:   1. Legal, safety and security rules (any source).
   7:   2. Founder Master Intent v1.2 (Google Drive).
   8:   3. Linear "Project $3B Spec 03".
   9:   4. Spec 06.
  10:   5. Linear UNI-2774.
  11:   6. This brief and LEVEL_MANIFEST.md.
  12: - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
  13: - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
  14: 
  15: ## FOUNDER DECISIONS RECORDED (9 October)
  16: 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
  17: 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
  18: 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
  19: 4. Level manifest: levels 1�?"22 structure approved; exact checks written before each level is built.
  20: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
  21: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
  22: 7. Engine: Godot 4.7.
  23: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
  24: 9. Identity: one local test identity. Real identity model not decided; levels 23�?"24 blocked.
  25: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
  26: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
  27: 12. Onboarding count: 24, as stated by the founder. Spec 03 says 21. Needs correcting or checking against the Founder Master; not verified here.
  28: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
  29: 
  30: ## OPEN (blocking)
  31: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
  32: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
  33: - Founder ratification of LEVEL_MANIFEST.md v0.4 structure (gate G2) and approval of listed GAP rows.
  34: - Onboarding count (decision 12).
  35: 
  36: ## ROUND 0 / ROUND 1 / ROUND 2 �?" CROSS-VENDOR REVIEW GATE
  37: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
  38: - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
  39: - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
  40: - The review gates the next phase only. It does not certify the build.
  41: 
  42: ## ARCHITECTURE RULE
  43: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
  44: - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
  45: - Mission Control's World tab reads the same state.
  46: - JSON schema defined once; GDScript types generated from it.
  47: 
  48: ## PLAYTEST HARNESS
  49: - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
  50: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
  51: - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
  52: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
  53: - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
  54: 
  55: ## LEVELS
  56: - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
  57: - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
  58: - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
  59: - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
  60: 
  61: ## EVIDENCE AND LANGUAGE
  62: - Ladder: LEARNED ��' REMEMBERED ��' SIMULATED ��' DEMONSTRATED ��' VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
  63: - Never "certified" or "ready for certification" against a person.
  64: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
  65: - Australian and New Zealand addresses, AUD and local time.
  66: 
  67: ## ASSETS
  68: - Textures and skies: Poly Haven (CC0), licence recorded per file.
  69: - Buildings and rooms: modular kit modelled in Blender.
  70: - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
  71: - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
  72: 
  73: ## RECEIPTS AND REPORTING
  74: - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
  75: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
  76: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
  77: 
  78: ## STOP CONDITIONS
  79: 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
  80: 2. Credentials: any sign-in the agent doesn't already hold.
  81: 3. Identity: levels 23�?"24 wait for the identity ruling.
  82: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
  83: 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
  84: 6. A blocking review finding not cleared in three rounds.
  85: 7. Governance not in place (see GOVERNANCE.md): no protected action runs.

 succeeded in 414ms:
   1: # LEVEL MANIFEST v0.4 �?" Restoration World (DRAFT, pending founder ratification)
   2: 
   3: Status: DRAFT. Supersedes v0.3. Not ratified. No level is DONE until the founder ratifies this version (gate G2).
   4: 
   5: Founder decisions recorded 9 October that shape this manifest:
   6: - Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
   7: - This game covers Business Coaching, the Staff pathways and NRPG onboarding.
   8: - Build ahead of the Founder Master's order, playable slice only (L1�?"L8), fictional data.
   9: - Local test identity only.
  10: - Deferred with founder approval (decision 5): external training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
  11: 
  12: Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
  13: 
  14: Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
  15: - D-onboarding: onboarding count, 24 (founder's stated) vs 21 (Spec 03). Blocks L18, L19.
  16: - D-assessors: named professional assessors. Blocks L24.
  17: - D-identity: real identity model. Blocks L23, L24.
  18: 
  19: Rules:
  20: - DONE needs every test for the level to pass on film, with a completion record, material, performance and rules tests passing, a cross-vendor review with no blocking finding, and receipts per BRIEF.
  21: - A level declares its prerequisites. A BLOCKED or not-DONE prerequisite makes the level BLOCKED.
  22: - Prerequisites are transitive: a level inherits the blockers of everything it depends on.
  23: 
  24: Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.
  25: 
  26: ---
  27: 
  28: ## TIER A �?" Owner-first vertical slice (L1�?"L8)
  29: 
  30: ### L1 �?" Business profile and home base
  31: - Prerequisites: none.
  32: - ACC-1a owner creates a fictional business profile with an Australian address (AUD, local time).
  33: - ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
  34: - ACC-1c owner camera: wide shot tilting to the building.
  35: - ACC-1d HUD: six-item top nav and four-stat header.
  36: - RUL-1 home base state comes from the service.
  37: - NEG-1 a profile with an address outside both Australia and New Zealand is refused.
  38: 
  39: ### L2 �?" Technician claim: loop proof and instance
  40: - Prerequisites: L1.
  41: - ACC-2a technician assigned to the business enters the water-loss claim site from home base.
  42: - ACC-2b moisture zones and drying progress visible on film.
  43: - ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
  44: - ACC-2d chosen option changes state; consequence visible.
  45: - ACC-2e the claim is an instance: on completion the technician returns to home base with the change visible there.
  46: - RUL-2a effects computed by the service only.
  47: - RUL-2b an unsafe shortcut option appears only with its consequence shown and is marked as a simulation boundary.
  48: - NEG-2a a client attempts to change an effect value; the service rejects it.
  49: - NEG-2b an unsafe shortcut presented with no consequence fails the check.
  50: 
  51: ### L3 �?" Workforce, roles and recruitment
  52: - Prerequisites: L1.
  53: - ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
  54: - ACC-3b one person holds two roles; one shared record; no duplicate identity.
  55: - ACC-3c each role sees and performs only its permitted actions.
  56: - ACC-3d owner posts a role vacancy and selects a fictional candidate; the hire adds a person record.
  57: - RUL-3a a role change keeps earned progression.
  58: - NEG-3a a role attempts an action outside its permissions; denied with reason and audit entry.
  59: - NEG-3b a role attempts to read restricted information of another role; access denied.
  60: 
  61: ### L4 �?" Baseline capability and first resource decision
  62: - Prerequisites: L3.
  63: - ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
  64: - ACC-4b owner makes one resource or training decision; consequence visible.
  65: - ACC-4c the same baseline and decision are available in the non-game dashboard with identical outcomes (RUL-4 parity).
  66: - ACC-4d every decision card has a text alternative and keyboard-only operation.
  67: - NEG-4a a simulated value shown without its simulation label fails.
  68: - NEG-4b the four progression values (Reputation, Business Credits, Capability, Industry Contribution) combined into one number fails.
  69: 
  70: ### L5 �?" Claim management and fairness
  71: - Prerequisites: L2, L3.
  72: - ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
  73: - ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5a).
  74: - ACC-5c claim progresses with no two roles online at once.
  75: - ACC-5d fairness: a two-person business with excellent quality outscores a larger business with poor quality on the same claim (RUL-5b).
  76: - RUL-5c every claim-quality deduction traces to a stated rule (explainable scoring).
  77: 
  78: ### L6 �?" Regional map, Queensland
  79: - Prerequisites: L1.
  80: - ACC-6a map zooms Australia ��' Queensland.
  81: - ACC-6b claim cluster shows as an operational marker from service state.
  82: - ACC-6c breadcrumb shows WORLD ��' REGION ��' NETWORK ��' BUSINESS.
  83: - NEG-6 a decorative region with no operational data is flagged.
  84: 
  85: ### L7 �?" Mission Control twin
  86: - Prerequisites: L3, L4.
  87: - ACC-7a owner view shows staff, equipment and capability with provenance on every value.
  88: - ACC-7b simulated values labelled "simulation".
  89: - ACC-7c Mission Control World tab reads the same state (parity).
  90: - NEG-7 a value without provenance fails.
  91: 
  92: ### L8 �?" Business coaching: first session
  93: - Prerequisites: L1�?"L5.
  94: - ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
  95: - RUL-8a no registration wall before the world is visible.
  96: - NEG-8 a streak loss, timer or purchase-to-progress in the flow fails.
  97: 
  98: ---
  99: 
 100: ## TIER B �?" Staff pathways, coaching depth, onboarding, content (L9�?"L20)
 101: 
 102: ### L9 �?" Team development, trainer role and culture
 103: - Prerequisites: L3, L4.
 104: - ACC-9a owner assigns training and mentoring; workload and fatigue shown.
 105: - ACC-9b a trainer-role user runs a session; the mentee's record updates and the trainer gains Industry Contribution (trainer action, distinct from owner-assigned training).
 106: - ACC-9c team culture score shown and labelled simulation.
 107: - RUL-9 mentoring raises a mentee's capability more than attendance alone.
 108: 
 109: ### L10 �?" Management and operations
 110: - Prerequisites: L3, L5.
 111: - ACC-10 manager allocates resources, supervises a claim and runs a quality check, each permitted by role.
 112: - NEG-10 a supervisor attempts an owner-only action; denied.
 113: 
 114: ### L11 �?" Administration
 115: - Prerequisites: L3, L5.
 116: - ACC-11 admin completes intake, customer communication and document control.
 117: - RUL-11 poor documentation lowers claim quality.
 118: 
 119: ### L12 �?" Estimator
 120: - Prerequisites: L3, L5.
 121: - ACC-12 estimator completes scope and estimate; estimate error produces a consequence.
 122: 
 123: ### L13 �?" Temporary and surge worker
 124: - Prerequisites: L2, L3.
 125: - ACC-13 completes short onboarding and one simple authorised task.
 126: - NEG-13 attempts a task outside authority; refused.
 127: 
 128: ### L14 �?" Business growth, finances, succession and branches
 129: - Prerequisites: L5, L9.
 130: - ACC-14a capacity and branch expansion change only from earned capability and quality.
 131: - ACC-14b owner names a successor for a senior role; succession shown.
 132: - ACC-14c home base visual upgrade occurs only when a capability milestone is reached.
 133: - RUL-14a spending alone changes no growth value.
 134: - RUL-14b business finances change only from decisions and claim outcomes.
 135: - NEG-14 a cosmetic upgrade with no capability milestone is refused.
 136: 
 137: ### L15 �?" Equipment and supplier bay
 138: - Prerequisites: L1.
 139: - ACC-15 supplier demo available.
 140: - RUL-15 buying a supplier item changes no earned value.
 141: 
 142: ### L16 �?" Events and Demo Day hall
 143: - Prerequisites: L8.
 144: - ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
 145: - RUL-16 each stage yields its stated value.
 146: 
 147: ### L17 �?" Claim loss set (12 scenarios �- 3 tiers)
 148: - Prerequisites: L2, L5.
 149: - ACC-17a 36 scenarios load from data validated against the authoring schema.
 150: - ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
 151: - RUL-17 a mastered scenario yields no repeat major points (farming test).
 152: 
 153: ### L18 �?" NRPG onboarding modules 1�?"12
 154: - Prerequisites: L1, L3. BLOCKED by D-onboarding for module numbering.
 155: - ACC-18a modules 1�?"12 completed in order.
 156: - ACC-18b each module records a learned state, never demonstrated.
 157: - ACC-18c art compliance check on this level's screens (quality-bar points 1�?"7).
 158: 
 159: ### L19 �?" NRPG onboarding modules 13�?"24, eligibility display
 160: - Prerequisites: L18; L24 (evidence verification). BLOCKED by D-onboarding and transitively by D-assessors and D-identity.
 161: - ACC-19a modules 13�?"24 completed.
 162: - ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
 163: - NEG-19 eligibility shown with fewer than all modules fails.
 164: - ACC-19c art compliance check on this level's screens.
 165: 
 166: ### L20 �?" Interlocking claim across roles
 167: - Prerequisites: L10, L11, L12, L13.
 168: - ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
 169: - RUL-20 a technician error creates a documentation consequence for the administrator.
 170: - ACC-20c asynchronous: progresses with no two roles online together.
 171: 
 172: ---
 173: 
 174: ## TIER C �?" Polish (L21�?"L22)
 175: 
 176: ### L21 �?" Art direction pass
 177: - Prerequisites (explicit list): L1�?"L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
 178: - ACC-21 all seven quality-bar points pass on the reviewer's frames for every screen in L1�?"L17 and L20.
 179: - MAT semantic audit on every mesh used in those levels.
 180: 
 181: ### L22 �?" Performance and presets
 182: - Prerequisites: L21.
 183: - PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
 184: 
 185: ---
 186: 
 187: ## TIER D �?" Blocked (L23�?"L24)
 188: 
 189: ### L23 �?" Identity and resume
 190: - Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
 191: - ACC-23a player signs in on one device; progress saved.
 192: - ACC-23b same player resumes on a second device; progress identical.
 193: - NEG-23a a second person cannot read the first person's progress.
 194: - NEG-23b a role change does not duplicate the person record.
 195: 
 196: ### L24 �?" Learning and community records
 197: - Prerequisites: L23; D-assessors (BLOCKED).
 198: - ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
 199: - ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
 200: - NEG-24a simulated activity alone cannot reach DEMONSTRATED.
 201: - NEG-24b an expired record shows as expired, never as current.
 202: - NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
 203: - ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.
 204: 
 205: ---
 206: 
 207: ## Requirement crosswalk (Spec 03)
 208: 
 209: Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
 210: 
 211: | Spec 03 | Requirement | Level / test IDs | Status |
 212: |---|---|---|---|
 213: | 9.1A | Consequence model | L2 ACC-2d, RUL-2a | covered |
 214: | 9.1B | Staff, roster, training | L3 ACC-3a, L9 ACC-9a | covered |
 215: | 9.1B | Recruitment | L3 ACC-3d | covered |
 216: | 9.1B | Temporary labour | L13 ACC-13 | covered |
 217: | 9.1B | Succession | L14 ACC-14b | covered |
 218: | 9.1B | Team culture | L9 ACC-9c | covered (simulation-labelled) |
 219: | 9.1B | Finances | L14 RUL-14b | covered |
 220: | 9.1B | Branches, performance | L14 ACC-14a | covered |
 221: | 9.1C | Water and structural drying | L2 ACC-2b, L3 equipment via L2 | covered |
 222: | 9.1C | Fire, mould, bio, asbestos, electrical, WHS, chemicals | none | GAP |
 223: | 9.2 | One world state, many renderers | L1 RUL-1, L7 ACC-7c | covered |
 224: | 9.2 | Visual language | L21 ACC-21 | covered |
 225: | 9.3A | Home base evolution | L1 ACC-1b, L14 ACC-14c, NEG-14 | covered |
 226: | 9.3B | CARSI Campus district | none | GAP (CARSI-owned; not approved) |
 227: | 9.3C | NRPG Headquarters district | L19 ACC-19b | partial: eligibility only; GAP for membership, mentoring, forums |
 228: | 9.3D | Disaster Recovery centre | none | GAP |
 229: | 9.3E | Synthex Media district | none | GAP |
 230: | 9.3F | Equipment and supplier district | L15 ACC-15, RUL-15 | covered |
 231: | 9.3G | Event and Demo Day district | L16 ACC-16, RUL-16 | covered |
 232: | 9.3H | Claim sites | L2 ACC-2a, ACC-2e | covered |
 233: | 9.3I | Regional map | L6 ACC-6a, ACC-6b | covered |
 234: | 9.3 | Navigation grammar | L6 ACC-6c | covered |
 235: | 9.4 | Owner, administrator, estimator, senior technician, technician, temporary | L3 ACC-3a, L11, L12, L13 | covered |
 236: | 9.4 | New technician | L2 ACC-2a | partial: one claim only; CARSI owns the rest |
 237: | 9.4 | Trainer and mentor | L9 ACC-9b | covered |
 238: | 9.4 | Work placement, career entry | none | GAP (not approved) |
 239: | 9.4 | External training provider | none | GAP (approved deferral, decision 5) |
 240: | 9.4 | Creator and event participant | none | GAP (approved deferral, decision 5) |
 241: | 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
 242: | 9.5 | Owner path | ACC-1a, ACC-3a, ACC-4a, ACC-5a, ACC-8, ACC-18a, ACC-19a | covered |
 243: | 9.5 | Management, administration, estimator, temporary paths | ACC-10, ACC-11, ACC-12, ACC-13 | covered |
 244: | 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
 245: | 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
 246: | 9.6A | First session, owner | L8 ACC-8 | covered |
 247: | 9.6A | First session, technician | L2 ACC-2a�?"2d | covered for the single claim |
 248: | 9.7 | Business fairness | L5 ACC-5d, RUL-5b | covered |
 249: | 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 ACC-23a�?"b | covered |
 250: | 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
 251: | 9.9 | Consequence and trade-offs | L2 ACC-2c, ACC-2d | covered |
 252: | 9.9 | Unsafe shortcut boundary | L2 RUL-2b, NEG-2b | covered |
 253: | 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
 254: | 9.11 | Accessibility and non-game mode | L4 ACC-4c, ACC-4d | covered for dashboard and text; other accessibility modes GAP |
 255: | 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
 256: | 9.13 | Business digital twin | L7 ACC-7a, ACC-7b, NEG-7 | covered |
 257: | 9.14 | Hub and instance | L1 RUL-1, L2 ACC-2e | covered |
 258: | 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred (decision 5) |
 259: | 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
 260: | 10.2 | Four separate progression values | L4 NEG-4b, L7 ACC-7b | covered |
 261: | 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
 262: | 10.4 | Claim quality scoring | L5 RUL-5c, L11 RUL-11 | covered |
 263: | 11 | Events, Demo Days | L16 ACC-16 | covered |
 264: | 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
 265: | 9A | Spatial and XR | none | GAP (approved deferral, decision 5) |
 266: 
 267: Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
 268: 
 269: ## Founder ratification (gate G2 �?" structure only)
 270: - Ratify manifest v0.4 structure, including the transitive prerequisite rule and the explicit L21 list.
 271: - Approve or reject each GAP row listed above (not approved as deferrals).
 272: - Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
 273: 
 274: ## Scoped decisions (not part of ratification)
 275: - D-onboarding, D-assessors, D-identity: see top of this file.

 succeeded in 380ms:
   1: # GAME SYSTEMS CONTRACT (design v0.1, draft for review)
   2: 
   3: Implements: Spec 03 sections 9.1A, 9.1B, 9.7, 9.9, 10.1, 10.4. The contract between the Godot client and the service. Rules live only on the service side.
   4: 
   5: ## Command and event model
   6: - Client sends a command: { id, type, actor, payload, expectedRevision }.
   7: - Service validates permission, revision and rule, then appends events and returns the new revision and a read model.
   8: - Stale expectedRevision -> rejected with the current revision. Replay of the event log rebuilds identical state (parity tested against scenario.ts).
   9: - The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).
  10: 
  11: ## Rule families (service-owned)
  12: - Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
  13: - Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
  14: - Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
  15: - Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
  16: - Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
  17: - Mastery: a mastered scenario gives no repeat major points (RUL-17).
  18: - Documentation: poor documentation lowers claim quality (RUL-11).
  19: 
  20: ## Read models
  21: - Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
  22: - Every value carries provenance; simulated values carry the label "simulation".
  23: 
  24: ## Schema
  25: - One JSON schema defined once; GDScript types generated from it (PLAN Phase 3). The client build fails if generated types are stale.
  26: 
  27: ## Debug and privilege (BRIEF playtest harness)
  28: - DebugConsole is an autoload compiled out of player builds, checked by an export scan and an exported-client smoke test.
  29: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
  30: 
  31: ## Determinism
  32: - Service logic is deterministic given the event log and an explicit seed. No wall-clock or random calls inside rules.

 succeeded in 396ms:
   1: # PLAYER PATHWAY MAP (design v0.1, draft for review)
   2: 
   3: Implements: Spec 03 sections 9.4, 9.5, 9.6, 9.6A, 9.8. Levels and tests are cited from LEVEL_MANIFEST v0.4.
   4: 
   5: ## First session, owner (9.6A, L8 ACC-8)
   6: All seven must complete in one session:
   7: - Business confirmed -> warehouse seen -> person invited -> baseline seen -> one decision made -> growth effect seen -> next step stated.
   8: - No registration wall before the world is visible (RUL-8a). No streaks, timers or purchase-to-progress (NEG-8).
   9: 
  10: ## Owner path
  11: - L1 profile and home base -> L3 workforce and recruitment -> L4 baseline and first resource decision -> L5 claim management and fairness -> L8 coaching session -> L14 growth, finances, succession -> L18/L19 NRPG onboarding.
  12: 
  13: ## Staff pathways (9.4, 9.5)
  14: - Technician (loop proof only): L2, then claim execution inside L20. The rest of the technician pathway belongs to CARSI.
  15: - Administrator: L11. Estimator: L12. Manager/supervisor: L10. Trainer/mentor: L9 (ACC-9b). Temporary/surge worker: L13.
  16: - Role stacking: one person, one record, several roles (ACC-3b). A role change keeps earned progression (RUL-3a).
  17: - Every role sees and does only what its permissions allow; denial gives a reason and an audit entry (NEG-3a, NEG-3b, NEG-10, NEG-13).
  18: 
  19: ## Interlocking claim (9.6, L20)
  20: - intake -> triage -> inspection -> field execution -> document control -> QA, each by a different role, asynchronous with no two roles online at once (ACC-20a, ACC-20c).
  21: - A technician error creates a documentation consequence for the administrator (RUL-20).
  22: 
  23: ## Frictions removed (9.8)
  24: - One identity, cross-device resume (L23, blocked by D-identity).
  25: - Non-game dashboard with identical outcomes (L4 ACC-4c); text alternative and keyboard-only decision cards (ACC-4d).
  26: 
  27: ## Not mapped here (GAP or deferred)
  28: - Work placement, career entry, returning professional, referral partner (GAP, not approved). External provider, creator, event participant (deferred).
  29: ## Open
  30: - Onboarding count (D-onboarding): BRIEF.md and LEVEL_MANIFEST.md v0.4 still show it open (24 stated by the founder, 21 in Spec 03; 24 not verified against the Founder Master). A later founder answer to build to 21 is recorded in GOVERNANCE.md but is NOT yet applied to the brief or manifest. L18 and L19 stay BLOCKED by D-onboarding until the manifest is updated and ratified. This document does not choose a count.

 succeeded in 392ms:
   1: # PROGRESSION AND EVIDENCE MODEL (design v0.1, draft for review)
   2: 
   3: Implements: Spec 03 sections 9.12, 10.2, 10.3. Language rules from BRIEF decisions 6 and the Evidence and Language section.
   4: 
   5: ## Ladder
   6: - LEARNED -> REMEMBERED -> SIMULATED -> DEMONSTRATED -> VERIFIED.
   7: - NRPG onboarding modules record LEARNED only, never DEMONSTRATED (ACC-18b).
   8: - Simulation can reach SIMULATED and no higher (NEG-24a).
   9: - DEMONSTRATED needs a named practical assessor's sign-off, recorded with the assessor's identity (ACC-24a). Assessors are not yet named (D-assessors), so L24 stays blocked.
  10: - VERIFIED needs a qualification record or employer sign-off (ACC-24b).
  11: 
  12: ## Record rules
  13: - Every record has an issued date, source, and expiry. Expired shows as expired, never current (NEG-24b). Revoked shows as revoked and cannot be used toward DEMONSTRATED or VERIFIED (NEG-24c).
  14: - Provenance tags on every displayed value: verified, self-declared, simulated, inferred. No value without one (NEG-7).
  15: - Never use "certified" or "ready for certification" against a person.
  16: 
  17: ## Four separate progression values (10.2)
  18: - Reputation, Business Credits, Capability, Industry Contribution. Kept separate in storage and display (NEG-4b). Simulated scores never create professional status.
  19: 
  20: ## Learning weighting (10.3)
  21: - attendance < completed learning < practical demonstration < later application (ACC-16, RUL-16).
  22: - Mentoring raises a mentee's capability more than attendance alone (RUL-9).
  23: 
  24: ## NRPG eligibility (L19)
  25: - Shown only when all onboarding modules and evidence rules are met (ACC-19b). Fewer than all fails (NEG-19). Blocked until D-onboarding, D-assessors and D-identity are resolved.
  26: 
  27: ## Anti-engagement-trap rules
  28: - No streak loss, timers or purchase-to-progress in the first-session flow (NEG-8). Spending buys supplies, not earned value (RUL-15).
  29: 
  30: ## Open
  31: - Assessor names (D-assessors). Real identity model (D-identity). Both block L24 and L19.

 succeeded in 381ms:
   1: # SCENARIO AUTHORING SPEC (design v0.1, draft for review)
   2: 
   3: Implements: Spec 03 sections 9.10, 9.15. Scope: validation only. Publishing governance, creator and event-participant roles are deferred with founder approval (decision 5).
   4: 
   5: ## Purpose
   6: - Scenarios are data, not code. The service loads them; the client only renders them.
   7: - L17 needs 12 claim-loss scenarios x 3 tiers = 36 scenarios, all validated against one schema (ACC-17a).
   8: 
   9: ## Scenario shape (fields to be finalised in the shared JSON schema)
  10: - id, title, loss type, tier (beginner, reduced-guidance, independent), starting site state, decision cards, rule references, consequence tables, safety boundary markers, learning outcome, evidence level reachable (never above SIMULATED).
  11: - Every decision card lists its effects (drying time, cost, client satisfaction, reputation) as service-computed values.
  12: - Unsafe shortcut options must carry their consequence and a simulation-boundary marker (RUL-2b).
  13: 
  14: ## Tiers (9.10)
  15: - Beginner: guided. Reduced guidance: fewer prompts. Independent: none. Each tier changes the scenario as specified (ACC-17b).
  16: 
  17: ## Validation
  18: - Schema validation on load; failing scenarios are refused with a reason.
  19: - Checks: every card has effects; every unsafe shortcut has a consequence; no scenario claims DEMONSTRATED or VERIFIED; all text has a non-game text alternative.
  20: - Farming test: repeating a mastered scenario yields no repeat major points (RUL-17).
  21: 
  22: ## Parity
  23: - Service semantics follow scenario.ts (codex/uni-2774-world-playtest): command, expectedRevision, replay. A parity test runs the reducer and the service over the same event log and compares state, including revision conflicts and replay.
  24: 
  25: ## Open
  26: - Disciplines beyond water and drying (fire, mould, bio, asbestos, electrical, WHS, chemicals) are a GAP until the founder approves or defers them.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line = 0; Get-Content -LiteralPath '"'docs/LEVEL_MANIFEST.md' -Encoding UTF8 | ForEach-Object { "'$line++; '"'{0,4}: {1}' -f "'$line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 258ms:
   1: # LEVEL MANIFEST v0.4 - Restoration World (DRAFT, pending founder ratification)
   2: 
   3: Status: DRAFT. Supersedes v0.3. Not ratified. No level is DONE until the founder ratifies this version (gate G2).
   4: 
   5: Founder decisions recorded 9 October that shape this manifest:
   6: - Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
   7: - This game covers Business Coaching, the Staff pathways and NRPG onboarding.
   8: - Build ahead of the Founder Master's order, playable slice only (L1-L8), fictional data.
   9: - Local test identity only.
  10: - Deferred with founder approval (decision 5): external training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
  11: 
  12: Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
  13: 
  14: Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
  15: - D-onboarding: onboarding count, 24 (founder's stated) vs 21 (Spec 03). Blocks L18, L19.
  16: - D-assessors: named professional assessors. Blocks L24.
  17: - D-identity: real identity model. Blocks L23, L24.
  18: 
  19: Rules:
  20: - DONE needs every test for the level to pass on film, with a completion record, material, performance and rules tests passing, a cross-vendor review with no blocking finding, and receipts per BRIEF.
  21: - A level declares its prerequisites. A BLOCKED or not-DONE prerequisite makes the level BLOCKED.
  22: - Prerequisites are transitive: a level inherits the blockers of everything it depends on.
  23: 
  24: Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.
  25: 
  26: ---
  27: 
  28: ## TIER A - Owner-first vertical slice (L1-L8)
  29: 
  30: ### L1 - Business profile and home base
  31: - Prerequisites: none.
  32: - ACC-1a owner creates a fictional business profile with an Australian address (AUD, local time).
  33: - ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
  34: - ACC-1c owner camera: wide shot tilting to the building.
  35: - ACC-1d HUD: six-item top nav and four-stat header.
  36: - RUL-1 home base state comes from the service.
  37: - NEG-1 a profile with an address outside both Australia and New Zealand is refused.
  38: 
  39: ### L2 - Technician claim: loop proof and instance
  40: - Prerequisites: L1.
  41: - ACC-2a technician assigned to the business enters the water-loss claim site from home base.
  42: - ACC-2b moisture zones and drying progress visible on film.
  43: - ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
  44: - ACC-2d chosen option changes state; consequence visible.
  45: - ACC-2e the claim is an instance: on completion the technician returns to home base with the change visible there.
  46: - RUL-2a effects computed by the service only.
  47: - RUL-2b an unsafe shortcut option appears only with its consequence shown and is marked as a simulation boundary.
  48: - NEG-2a a client attempts to change an effect value; the service rejects it.
  49: - NEG-2b an unsafe shortcut presented with no consequence fails the check.
  50: 
  51: ### L3 - Workforce, roles and recruitment
  52: - Prerequisites: L1.
  53: - ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
  54: - ACC-3b one person holds two roles; one shared record; no duplicate identity.
  55: - ACC-3c each role sees and performs only its permitted actions.
  56: - ACC-3d owner posts a role vacancy and selects a fictional candidate; the hire adds a person record.
  57: - RUL-3a a role change keeps earned progression.
  58: - NEG-3a a role attempts an action outside its permissions; denied with reason and audit entry.
  59: - NEG-3b a role attempts to read restricted information of another role; access denied.
  60: 
  61: ### L4 - Baseline capability and first resource decision
  62: - Prerequisites: L3.
  63: - ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
  64: - ACC-4b owner makes one resource or training decision; consequence visible.
  65: - ACC-4c the same baseline and decision are available in the non-game dashboard with identical outcomes (RUL-4 parity).
  66: - ACC-4d every decision card has a text alternative and keyboard-only operation.
  67: - NEG-4a a simulated value shown without its simulation label fails.
  68: - NEG-4b the four progression values (Reputation, Business Credits, Capability, Industry Contribution) combined into one number fails.
  69: 
  70: ### L5 - Claim management and fairness
  71: - Prerequisites: L2, L3.
  72: - ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
  73: - ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5a).
  74: - ACC-5c claim progresses with no two roles online at once.
  75: - ACC-5d fairness: a two-person business with excellent quality outscores a larger business with poor quality on the same claim (RUL-5b).
  76: - RUL-5c every claim-quality deduction traces to a stated rule (explainable scoring).
  77: 
  78: ### L6 - Regional map, Queensland
  79: - Prerequisites: L1.
  80: - ACC-6a map zooms Australia  Queensland.
  81: - ACC-6b claim cluster shows as an operational marker from service state.
  82: - ACC-6c breadcrumb shows WORLD  REGION  NETWORK  BUSINESS.
  83: - NEG-6 a decorative region with no operational data is flagged.
  84: 
  85: ### L7 - Mission Control twin
  86: - Prerequisites: L3, L4.
  87: - ACC-7a owner view shows staff, equipment and capability with provenance on every value.
  88: - ACC-7b simulated values labelled "simulation".
  89: - ACC-7c Mission Control World tab reads the same state (parity).
  90: - NEG-7 a value without provenance fails.
  91: 
  92: ### L8 - Business coaching: first session
  93: - Prerequisites: L1-L5.
  94: - ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
  95: - RUL-8a no registration wall before the world is visible.
  96: - NEG-8 a streak loss, timer or purchase-to-progress in the flow fails.
  97: 
  98: ---
  99: 
 100: ## TIER B - Staff pathways, coaching depth, onboarding, content (L9-L20)
 101: 
 102: ### L9 - Team development, trainer role and culture
 103: - Prerequisites: L3, L4.
 104: - ACC-9a owner assigns training and mentoring; workload and fatigue shown.
 105: - ACC-9b a trainer-role user runs a session; the mentee's record updates and the trainer gains Industry Contribution (trainer action, distinct from owner-assigned training).
 106: - ACC-9c team culture score shown and labelled simulation.
 107: - RUL-9 mentoring raises a mentee's capability more than attendance alone.
 108: 
 109: ### L10 - Management and operations
 110: - Prerequisites: L3, L5.
 111: - ACC-10 manager allocates resources, supervises a claim and runs a quality check, each permitted by role.
 112: - NEG-10 a supervisor attempts an owner-only action; denied.
 113: 
 114: ### L11 - Administration
 115: - Prerequisites: L3, L5.
 116: - ACC-11 admin completes intake, customer communication and document control.
 117: - RUL-11 poor documentation lowers claim quality.
 118: 
 119: ### L12 - Estimator
 120: - Prerequisites: L3, L5.
 121: - ACC-12 estimator completes scope and estimate; estimate error produces a consequence.
 122: 
 123: ### L13 - Temporary and surge worker
 124: - Prerequisites: L2, L3.
 125: - ACC-13 completes short onboarding and one simple authorised task.
 126: - NEG-13 attempts a task outside authority; refused.
 127: 
 128: ### L14 - Business growth, finances, succession and branches
 129: - Prerequisites: L5, L9.
 130: - ACC-14a capacity and branch expansion change only from earned capability and quality.
 131: - ACC-14b owner names a successor for a senior role; succession shown.
 132: - ACC-14c home base visual upgrade occurs only when a capability milestone is reached.
 133: - RUL-14a spending alone changes no growth value.
 134: - RUL-14b business finances change only from decisions and claim outcomes.
 135: - NEG-14 a cosmetic upgrade with no capability milestone is refused.
 136: 
 137: ### L15 - Equipment and supplier bay
 138: - Prerequisites: L1.
 139: - ACC-15 supplier demo available.
 140: - RUL-15 buying a supplier item changes no earned value.
 141: 
 142: ### L16 - Events and Demo Day hall
 143: - Prerequisites: L8.
 144: - ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
 145: - RUL-16 each stage yields its stated value.
 146: 
 147: ### L17 - Claim loss set (12 scenarios � 3 tiers)
 148: - Prerequisites: L2, L5.
 149: - ACC-17a 36 scenarios load from data validated against the authoring schema.
 150: - ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
 151: - RUL-17 a mastered scenario yields no repeat major points (farming test).
 152: 
 153: ### L18 - NRPG onboarding modules 1-12
 154: - Prerequisites: L1, L3. BLOCKED by D-onboarding for module numbering.
 155: - ACC-18a modules 1-12 completed in order.
 156: - ACC-18b each module records a learned state, never demonstrated.
 157: - ACC-18c art compliance check on this level's screens (quality-bar points 1-7).
 158: 
 159: ### L19 - NRPG onboarding modules 13-24, eligibility display
 160: - Prerequisites: L18; L24 (evidence verification). BLOCKED by D-onboarding and transitively by D-assessors and D-identity.
 161: - ACC-19a modules 13-24 completed.
 162: - ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
 163: - NEG-19 eligibility shown with fewer than all modules fails.
 164: - ACC-19c art compliance check on this level's screens.
 165: 
 166: ### L20 - Interlocking claim across roles
 167: - Prerequisites: L10, L11, L12, L13.
 168: - ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
 169: - RUL-20 a technician error creates a documentation consequence for the administrator.
 170: - ACC-20c asynchronous: progresses with no two roles online together.
 171: 
 172: ---
 173: 
 174: ## TIER C - Polish (L21-L22)
 175: 
 176: ### L21 - Art direction pass
 177: - Prerequisites (explicit list): L1-L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
 178: - ACC-21 all seven quality-bar points pass on the reviewer's frames for every screen in L1-L17 and L20.
 179: - MAT semantic audit on every mesh used in those levels.
 180: 
 181: ### L22 - Performance and presets
 182: - Prerequisites: L21.
 183: - PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
 184: 
 185: ---
 186: 
 187: ## TIER D - Blocked (L23-L24)
 188: 
 189: ### L23 - Identity and resume
 190: - Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
 191: - ACC-23a player signs in on one device; progress saved.
 192: - ACC-23b same player resumes on a second device; progress identical.
 193: - NEG-23a a second person cannot read the first person's progress.
 194: - NEG-23b a role change does not duplicate the person record.
 195: 
 196: ### L24 - Learning and community records
 197: - Prerequisites: L23; D-assessors (BLOCKED).
 198: - ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
 199: - ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
 200: - NEG-24a simulated activity alone cannot reach DEMONSTRATED.
 201: - NEG-24b an expired record shows as expired, never as current.
 202: - NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
 203: - ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.
 204: 
 205: ---
 206: 
 207: ## Requirement crosswalk (Spec 03)
 208: 
 209: Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
 210: 
 211: | Spec 03 | Requirement | Level / test IDs | Status |
 212: |---|---|---|---|
 213: | 9.1A | Consequence model | L2 ACC-2d, RUL-2a | covered |
 214: | 9.1B | Staff, roster, training | L3 ACC-3a, L9 ACC-9a | covered |
 215: | 9.1B | Recruitment | L3 ACC-3d | covered |
 216: | 9.1B | Temporary labour | L13 ACC-13 | covered |
 217: | 9.1B | Succession | L14 ACC-14b | covered |
 218: | 9.1B | Team culture | L9 ACC-9c | covered (simulation-labelled) |
 219: | 9.1B | Finances | L14 RUL-14b | covered |
 220: | 9.1B | Branches, performance | L14 ACC-14a | covered |
 221: | 9.1C | Water and structural drying | L2 ACC-2b, L3 equipment via L2 | covered |
 222: | 9.1C | Fire, mould, bio, asbestos, electrical, WHS, chemicals | none | GAP |
 223: | 9.2 | One world state, many renderers | L1 RUL-1, L7 ACC-7c | covered |
 224: | 9.2 | Visual language | L21 ACC-21 | covered |
 225: | 9.3A | Home base evolution | L1 ACC-1b, L14 ACC-14c, NEG-14 | covered |
 226: | 9.3B | CARSI Campus district | none | GAP (CARSI-owned; not approved) |
 227: | 9.3C | NRPG Headquarters district | L19 ACC-19b | partial: eligibility only; GAP for membership, mentoring, forums |
 228: | 9.3D | Disaster Recovery centre | none | GAP |
 229: | 9.3E | Synthex Media district | none | GAP |
 230: | 9.3F | Equipment and supplier district | L15 ACC-15, RUL-15 | covered |
 231: | 9.3G | Event and Demo Day district | L16 ACC-16, RUL-16 | covered |
 232: | 9.3H | Claim sites | L2 ACC-2a, ACC-2e | covered |
 233: | 9.3I | Regional map | L6 ACC-6a, ACC-6b | covered |
 234: | 9.3 | Navigation grammar | L6 ACC-6c | covered |
 235: | 9.4 | Owner, administrator, estimator, senior technician, technician, temporary | L3 ACC-3a, L11, L12, L13 | covered |
 236: | 9.4 | New technician | L2 ACC-2a | partial: one claim only; CARSI owns the rest |
 237: | 9.4 | Trainer and mentor | L9 ACC-9b | covered |
 238: | 9.4 | Work placement, career entry | none | GAP (not approved) |
 239: | 9.4 | External training provider | none | GAP (approved deferral, decision 5) |
 240: | 9.4 | Creator and event participant | none | GAP (approved deferral, decision 5) |
 241: | 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
 242: | 9.5 | Owner path | ACC-1a, ACC-3a, ACC-4a, ACC-5a, ACC-8, ACC-18a, ACC-19a | covered |
 243: | 9.5 | Management, administration, estimator, temporary paths | ACC-10, ACC-11, ACC-12, ACC-13 | covered |
 244: | 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
 245: | 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
 246: | 9.6A | First session, owner | L8 ACC-8 | covered |
 247: | 9.6A | First session, technician | L2 ACC-2a-2d | covered for the single claim |
 248: | 9.7 | Business fairness | L5 ACC-5d, RUL-5b | covered |
 249: | 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 ACC-23a-b | covered |
 250: | 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
 251: | 9.9 | Consequence and trade-offs | L2 ACC-2c, ACC-2d | covered |
 252: | 9.9 | Unsafe shortcut boundary | L2 RUL-2b, NEG-2b | covered |
 253: | 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
 254: | 9.11 | Accessibility and non-game mode | L4 ACC-4c, ACC-4d | covered for dashboard and text; other accessibility modes GAP |
 255: | 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
 256: | 9.13 | Business digital twin | L7 ACC-7a, ACC-7b, NEG-7 | covered |
 257: | 9.14 | Hub and instance | L1 RUL-1, L2 ACC-2e | covered |
 258: | 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred (decision 5) |
 259: | 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
 260: | 10.2 | Four separate progression values | L4 NEG-4b, L7 ACC-7b | covered |
 261: | 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
 262: | 10.4 | Claim quality scoring | L5 RUL-5c, L11 RUL-11 | covered |
 263: | 11 | Events, Demo Days | L16 ACC-16 | covered |
 264: | 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
 265: | 9A | Spatial and XR | none | GAP (approved deferral, decision 5) |
 266: 
 267: Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
 268: 
 269: ## Founder ratification (gate G2 - structure only)
 270: - Ratify manifest v0.4 structure, including the transitive prerequisite rule and the explicit L21 list.
 271: - Approve or reject each GAP row listed above (not approved as deferrals).
 272: - Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
 273: 
 274: ## Scoped decisions (not part of ratification)
 275: - D-onboarding, D-assessors, D-identity: see top of this file.

codex
The service authority and evidence limits align with the brief. I’m checking the remaining scope claims and test references, particularly whether open decisions are still presented as unresolved.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line = 0; Get-Content -LiteralPath '"'docs/PLAYER_PATHWAY_MAP.md' -Encoding UTF8 | ForEach-Object { "'$line++; '"'{0,4}: {1}' -f "'$line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 230ms:
   1: # PLAYER PATHWAY MAP (design v0.1, draft for review)
   2: 
   3: Implements: Spec 03 sections 9.4, 9.5, 9.6, 9.6A, 9.8. Levels and tests are cited from LEVEL_MANIFEST v0.4.
   4: 
   5: ## First session, owner (9.6A, L8 ACC-8)
   6: All seven must complete in one session:
   7: - Business confirmed -> warehouse seen -> person invited -> baseline seen -> one decision made -> growth effect seen -> next step stated.
   8: - No registration wall before the world is visible (RUL-8a). No streaks, timers or purchase-to-progress (NEG-8).
   9: 
  10: ## Owner path
  11: - L1 profile and home base -> L3 workforce and recruitment -> L4 baseline and first resource decision -> L5 claim management and fairness -> L8 coaching session -> L14 growth, finances, succession -> L18/L19 NRPG onboarding.
  12: 
  13: ## Staff pathways (9.4, 9.5)
  14: - Technician (loop proof only): L2, then claim execution inside L20. The rest of the technician pathway belongs to CARSI.
  15: - Administrator: L11. Estimator: L12. Manager/supervisor: L10. Trainer/mentor: L9 (ACC-9b). Temporary/surge worker: L13.
  16: - Role stacking: one person, one record, several roles (ACC-3b). A role change keeps earned progression (RUL-3a).
  17: - Every role sees and does only what its permissions allow; denial gives a reason and an audit entry (NEG-3a, NEG-3b, NEG-10, NEG-13).
  18: 
  19: ## Interlocking claim (9.6, L20)
  20: - intake -> triage -> inspection -> field execution -> document control -> QA, each by a different role, asynchronous with no two roles online at once (ACC-20a, ACC-20c).
  21: - A technician error creates a documentation consequence for the administrator (RUL-20).
  22: 
  23: ## Frictions removed (9.8)
  24: - One identity, cross-device resume (L23, blocked by D-identity).
  25: - Non-game dashboard with identical outcomes (L4 ACC-4c); text alternative and keyboard-only decision cards (ACC-4d).
  26: 
  27: ## Not mapped here (GAP or deferred)
  28: - Work placement, career entry, returning professional, referral partner (GAP, not approved). External provider, creator, event participant (deferred).
  29: ## Open
  30: - Onboarding count (D-onboarding): BRIEF.md and LEVEL_MANIFEST.md v0.4 still show it open (24 stated by the founder, 21 in Spec 03; 24 not verified against the Founder Master). A later founder answer to build to 21 is recorded in GOVERNANCE.md but is NOT yet applied to the brief or manifest. L18 and L19 stay BLOCKED by D-onboarding until the manifest is updated and ratified. This document does not choose a count.

codex
1. **NOTE** — [SCENARIO_AUTHORING_SPEC.md:23](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/SCENARIO_AUTHORING_SPEC.md:23>): Replaying accepted events cannot test stale-command rejection. Specify command-sequence parity, including revision-conflict responses, separately from event replay to substantiate BRIEF.md:44.

2. **NOTE** — [PLAYER_PATHWAY_MAP.md:30](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAYER_PATHWAY_MAP.md:30>): The claimed later founder instruction to use 21 modules cannot be verified from the permitted review files. Mark that claim unverified or omit it. The document correctly leaves D-onboarding unresolved and L18/L19 blocked.

3. **NOTE** — [PLAYER_PATHWAY_MAP.md:8](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAYER_PATHWAY_MAP.md:8>): “No streaks” broadens NEG-8, which prohibits **streak loss** in LEVEL_MANIFEST.md:96. Use the manifest’s wording or label the broader prohibition as a proposal.

VERDICT: CLEARED FOR USE
2026-10-10T23:36:12.562368Z ERROR rmcp::transport::streamable_http_client: fail to delete session: unexpected server response: DELETE returned HTTP 400 session_id="55808648-cbc4-4dc8-a1d2-01feadb7531a"
tokens used
30,390
1. **NOTE** — [SCENARIO_AUTHORING_SPEC.md:23](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/SCENARIO_AUTHORING_SPEC.md:23>): Replaying accepted events cannot test stale-command rejection. Specify command-sequence parity, including revision-conflict responses, separately from event replay to substantiate BRIEF.md:44.

2. **NOTE** — [PLAYER_PATHWAY_MAP.md:30](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAYER_PATHWAY_MAP.md:30>): The claimed later founder instruction to use 21 modules cannot be verified from the permitted review files. Mark that claim unverified or omit it. The document correctly leaves D-onboarding unresolved and L18/L19 blocked.

3. **NOTE** — [PLAYER_PATHWAY_MAP.md:8](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAYER_PATHWAY_MAP.md:8>): “No streaks” broadens NEG-8, which prohibits **streak loss** in LEVEL_MANIFEST.md:96. Use the manifest’s wording or label the broader prohibition as a proposal.

VERDICT: CLEARED FOR USE
