# Staff track framework: gap register, agent organisation, goals and specs (v0.3, draft for founder review)

Founder directive, 20 October 2026: a brand-new staff member, trained or untrained and knowing nothing about the industry,
is fast-tracked through admin training and can use everything this product knows to help customers by email, by phone and
in person. The product represents CARSI, RestoreAssist, Disaster Recovery and NRPG (DR-002, `DECISION_REGISTER.md`).

**v0.3, 20 October 2026.** Founder review of v0.2: four principles P1 to P4 now bind every agent (section 2.1);
decisions DR-003 to DR-005 (`DECISION_REGISTER.md`); OP-02, OP-03, SP-36, SP-37, D26 and D31 reframed; goal O9 with specs
SP-50 to SP-53; decisions D35 and D36.

**v0.2, 20 October 2026.** Adds the opportunity register (section 9, workflow `wf_628b2847-333`), the scenario-library
result (section 10, workflow `wf_6ec7c8c4-998`), goal O8 with specs SP-35 to SP-49, and decisions D16 to D34 in one list.
Opportunities are numbered OP-01 to OP-10 so they do not clash with goals O1 to O8.

**How this was made.** Four persona agents walked the product as first-time users (UA untrained admin, CH a staff
member with insurance claims experience, now working for the restoration business, TA technician moving into admin, CC customer-channels auditor). Two agents mapped the four
brands' folders on this machine. A framework architect merged the results and a completeness critic reviewed them
(workflow `wf_b53b7ff5-ad7`, 20 October 2026). The persona and brand reports are kept outside the repo, in the session
scratchpad.

**Evidence class.** Everything below is a lead (class L) from agent reports unless marked otherwise. Verified by the
coordinator on commit `a9f253b`:
- G2: the six navigation buttons have no handler. `client/ui/hud.gd` builds them with `focus_mode = FOCUS_NONE` and no
  `pressed` connection; a search for `pressed` in `client/ui`, `client/levels`, `client/core` finds nothing, while the same
  search finds handlers in `client/addons` (positive control).
- G3: decision options cannot be chosen by a person. `client/ui/claim_panel.gd` draws them with `Label.new()`.
- D1 is answered by DR-002.

Citation codes:
- `UA`, `CH`, `TA`, `CC` are the four personas; `BM-C` is the CARSI and NRPG brand map, `BM-R` the RestoreAssist and
  Disaster Recovery brand map.
- `UA-S6` means sticking point S6 in the UA walkthrough. `BM-C-F6` means finding F6 in BM-C.

Path correction: the service code is at `rw-service/apps/web/src/lib/restoration-world/` (`scenario.ts`). `rw-service/src` does not exist (CH, TA, CC).

**Verdict.** Built content is one technician-side claim (L2 burst hose). All four personas independently found no phone, email, counter, job-list, scope-approval or brand content. L11 Administration is a manifest row only (`LEVEL_MANIFEST.md` L11 ACC-11).

---

## 1. Gap register

Severity: B = blocker, M = major, m = minor, P = 1% polish. Personas lists who hit it. "Smallest change" is the least that closes the gap, not the ideal.

### Area A. Onboarding and admin training

| ID | Gap | Sev | Personas | Evidence | Smallest change |
|---|---|---|---|---|---|
| G1 | No role-first start or "day one" path. L1 is "create your business" for an owner; no screen is for a new staff member | B | UA CH TA CC | UA-S1, CH-S1, CC-S1/S2, BRIEF decision 10 | One first-day screen: role picker (phone, email, counter, site) plus a 5-step checklist that launches the first scenario |
| G2 | CLOSED by SP-01 (882d37d): each nav button now opens its menu (`hud.gd:53`). Was: six nav buttons have no handlers; Training, Community, Opportunities lead nowhere (INFERRED from `hud.gd` L32-38, `focus_mode = FOCUS_NONE`) | B | all 4 | UA-S1, CH-S14, TA-S1, CC-S5 | Wire each button to a screen, or grey it with "coming in L#". Confirm by a live click first (see D13) |
| G3 | CLOSED by SP-01 (882d37d): option rows are clickable and keyboard-selectable (`claim_panel.gd`, signal `option_chosen`). Was: a human cannot choose a decision option. `claim_panel.gd` builds labels only; the harness picks (INFERRED) | B | TA CC | TA-S2, CC-S3, `index.html`, L4 ACC-4d (keyboard-only cards) | Make option rows buttons with keyboard focus; send `decide-claim` from the click |
| G4 | No "staff joins an existing business" or "invite a colleague" step. BRIEF's seven first-session steps include "person invited"; the build has none | M | UA CH | UA-S17, CH-S1 | Add a staff-join flow to L1 (name, role, access), service-owned |
| G5 | No glossary or tooltips. Category, Class, extract, air mover, dehumidifier, subfloor, underlay, excess, scope are never defined | M | all 4 | UA-S6, CH-S8, TA-S16, CC-S6/S7; `ui/*.gd` has no glossary code (UA grep) | Service-held term list (plain meaning plus "say it to the customer like this"); hover card in the client |
| G6 | No competence evidence for an admin: no knowledge check, no debrief with a reason, no progress record. L18 and L19 are unbuilt or blocked | M | UA TA | UA-P3, TA-R3, `LEVEL_MANIFEST.md` L18/L19 | Per-scenario debrief ("what the standard says versus what you did") and a stored attempt record |
| G7 | No "what is built" indicator; empty menus look broken. Only L1 and L2 exist | m | TA | TA-S23/S24 | A coming-soon state per menu, driven from the manifest |
| G8 | CLOSED by SP-02: one plain vocabulary (`client/ui/plain_status.gd`) serves the HUD and the claim card, and the revision is off the screen. Was: developer wording shown to the player: "Stage: briefing", "Revision", "Evidence level: simulated", two different "stage" values on one screen | m | all 4 | UA-S10, CH-S10, TA-S8, CC-S6 | Plain job-status labels; hide revision; state "this is practice" once |

### Area B. Phone

| ID | Gap | Sev | Personas | Evidence | Smallest change |
|---|---|---|---|---|---|
| G9 | No call-intake form or script. No place to capture caller, address, what happened, when, insurer, access | B | UA CH CC | UA-S2/T1, CC-M1, BM-R-G1 (no customer scripts in any DR or RA folder) | Intake form as a service command that creates a job; fields from RA `spec.md` §10 and `lib/interview/question-templates.ts` |
| G10 | No "first 60 seconds" safety script or triage (power, ceiling, source stopped, vulnerable people). The only safety line is the 4th option on the L2 card | M | UA CC | UA-S7/K2, CC-M2/M3, L2 card option 4 | Triage question set and read-aloud warnings, with "do not say" lines (covered, safe now, switch power on) |
| G11 | No after-hours, emergency or escalation path ("who do I call for what") | M | UA CC TA | UA-S20/T7, CC-M4, TA-M5 | Escalation map data (supervisor, electrician, assessor, insurer) plus a callback-promise script |
| G12 | No safe-to-fail call simulator. The L2 decision loop is not applied to speech | M | UA | UA-P2 | A dialogue scenario type: caller line, pick a reply, consequence, reason |
| G13 | No distressed-caller or difficult-caller guidance | m | CC TA | CC-M5, TA-M4 | Tone cards inside the call scenarios |

### Area C. Email

| ID | Gap | Sev | Personas | Evidence | Smallest change |
|---|---|---|---|---|---|
| G14 | No email templates: acknowledgement, "send these photos", booking, what to expect, insurer update, delay apology, scope chase, variation | B | UA CH TA CC | UA-S3/S-2, CH-X3/X4, TA-M3, CC-M6 | Template library in the service, filled from job state; a compose screen with an "is this safe to send" check |
| G15 | No photo intake or triage: no required-shot checklist, no "ask the customer for X" | B | UA CC | UA-S3/T3, BM-R (IAG needs 2 thermal images per area) | Photo checklist per loss type; review screen with request buttons |
| G16 | No attachments checklist or privacy guidance (Australian Privacy Principles) | M | CC | CC-M7/M9 | Checklist per insurer profile; privacy do/don't card (needs legal review, D8) |

### Area D. In person

| ID | Gap | Sev | Personas | Evidence | Smallest change |
|---|---|---|---|---|---|
| G17 | No customer-status view or counter script. A walk-in cannot be answered ("what is happening with my claim?") | B | UA CC | UA-S4/T4/S-3, CC-M10 | Plain-language claim status page plus a five-step counter script |
| G18 | No complaint or upset-customer scenario; "client satisfaction" is a hidden number | M | TA CC | TA-S6/M4, `competitor-scan.md` item 12 | One scenario: angry customer at the door, tech in a wet room |
| G19 | No on-site client-liaison guide (noise, equipment, access, authority signature) | M | CC | CC-M11 | Short briefing card tied to the drying plan |
| G20 | No vulnerable-customer or accessibility handling (elderly, disability, displaced, language access) | M | CC | CC-M12/M13, `LEVEL_MANIFEST.md` row 9.11 (accessibility GAP) | Guidance cards plus escalation; accessibility modes follow row 9.11 |

### Area E. Claim workflow and documentation

| ID | Gap | Sev | Personas | Evidence | Smallest change |
|---|---|---|---|---|---|
| G21 | Claim object has no customer, insurer, claim or policy number, excess, authority, loss date, contact. Type is id, title, site, lossType, tier, technician, fee, stage, zones, options | B | CH TA CC | `scenario.ts` L77-93, CH-S2, TA-S3, CC-S4 | Add the RA loss-timeline fields (date of loss, notified, first attendance, cause) plus parties; all fictional |
| G22 | No job list, board or calendar. "Dispatch" is a label. One claim only | M | UA TA | UA-T2, TA-S13/T1, `LEVEL_MANIFEST.md` L10/L20 | Three-job board with status, next action, owner |
| G23 | No scope, no approval step, no approval states (drafted, sent, approved, queried, rejected, variation). Tech picks, world moves | B | CH | CH-S3/T2, `scenario.ts` L35-43 (commands: create-business, enter-claim, decide-claim, complete-claim) | Insert "send scope, wait for response" state between choice and work |
| G24 | Money is game points. Cost is one AUD figure; "credits = fee minus cost". No GST, excess, or insurer/customer split | M | UA CH TA CC | UA-S8, CH-S7, TA-S12, CC-S13 | Show who pays what: insurer-approved scope, excess, GST. Credits rule is a founder call (D7) |
| G25 | "Dried 100%" with no readings, dry standard, meter, equipment list or sign-off. "Wet area %" has no unit or key | B | all 4 | UA-S12/T6, CH-S6/S11, TA-S4, `L2-consequence.jpg` | Per-zone daily readings table against a stated dry target (value from a cited source) |
| G26 | No insurer or adjuster report or summary; no completeness check | B | TA CH | TA-S5/M1, `competitor-scan.md` gap #9, RA `spec.md` §20 | Report built from job state, with a completeness checklist |
| G27 | No contact log (calls and emails against the job) | M | CH TA | CH-S4/T4, TA-T2 | Append-only log on the job |
| G28 | One decision per job; real jobs run attend, make safe, extract, scope, equipment, daily visits, close out | M | TA | TA-S10 | Sequenced multi-step claim definition (extends SCENARIO_AUTHORING_SPEC) |
| G29 | No authority forms (commence, dispose, scope of works, direction to pay) or consent capture | M | UA CH | UA-T5, BM-C-A4, BM-R §2 | Form screens marked "draft, needs legal review" |
| G30 | No close-out: no invoice, no completed-job record, no follow-up task. The job "vanishes" | M | TA | TA-S14/T6 | Closed-job record and invoice step |
| G31 | No insurer-specific rules (evidence, report order, naming) | M | CH | CH-K4, BM-R `lib/insurer-profiles.ts` | Fictional insurer profiles shaped like RA's; no real portal URLs or turnaround days |
| G32 | No compliance prompts: Code of Practice timeframes, hardship, complaints, privacy and consent | M | CH | CH-S19/K5 | Prompts at the right step; wording needs a named source and legal review |

### Area F. Industry knowledge and science

| ID | Gap | Sev | Personas | Evidence | Smallest change |
|---|---|---|---|---|---|
| G33 | Only one loss type (burst hose, clean water). The storm-roof and ceiling-leak caller has no content. L17's 12 scenarios are unbuilt | B | UA CH TA | UA-S5, CH-S18, TA-R1 | Build the storm ceiling leak as the second scenario (see D9) |
| G34 | Category and Class are never asked or shown; no triage step | M | UA TA | TA-S9, BM-R-M3, RA `spec.md` §12 | Required decision before the plan, with rationale after |
| G35 | Make-safe and hazard content missing: power, wet ceilings, asbestos in older homes, WHS and SWMS, contaminated water. Manifest records these as GAP | M | UA TA CC | UA-K2/K4, TA-K3, CC-S8 | Pre-entry safety check and a hazards primer; wording from named Australian sources |
| G36 | No insurance primer for non-insurance staff (excess, authority to proceed, loss adjuster versus assessor, "will I be covered?") | M | UA TA CC | UA-K3, TA-K2, CC-M15, BM-R `INSURANCE_LITERACY_STRATEGY.md` (plan only) | One-page primer plus "do not promise cover" rule |
| G37 | Option rationale appears only after the choice; the card does not say why option 3 risks the wall | M | CH UA | CH-S12, UA-S11 | Show "why" per option before choosing; guided mode for novices |
| G38 | Unsafe power shortcut still completes and pays 550 credits (open question Q3) | M | UA CH TA | `index.html` Q3, UA-S13, CH-S13, TA-S17 | Stop-work on the unsafe option: job halts, incident recorded, no payment (D6) |
| G39 | Equipment is boxes, some solid black; no names or purpose. REALISM-GROWTH-PLAN R2 plans fixes | P | all 4 | `L1-equipment-bay.jpg`, UA-S15, CH-S16, TA-S11 | Named props with a one-line "what it does, what to tell the customer" card; assets CC0 or owned |

### Area G. Brand integration

| ID | Gap | Sev | Personas | Evidence | Smallest change |
|---|---|---|---|---|---|
| G40 | None of CARSI, RestoreAssist, Disaster Recovery or NRPG appears on screen. Only hit is a code comment (`scenario.ts` L5). Everything says "Fictional" | M | all 4 | UA-S14, CH-M3, TA-S22, CC-S11 | A brand map screen: what each does and when to refer; one entry point per brand |
| G41 | CARSI has no claims-handler or admin course. Administration Development (P8) is IDEA with no route, model or spec. The nearest content is AI centre Stages 3 and 4, concept only | M | CH CC | BM-C-G1, BM-C ecosystem map P8/P9 | Define the RW admin curriculum first, labelled "coming in CARSI" where CARSI has nothing (D2, D14) |
| G42 | NRPG facts conflict: three expansions of the name, points split differs between README and framework, module count 14/20/22/24 against the "21" RW assumes | M | all | BM-C-F3, F6, F9 | Freeze NRPG copy until D4 is answered |
| G43 | DR identity conflicts: Brisbane contractor with 1300 number, versus distributor "not service provider", versus NRPG platform. DR emergency guide content is empty (`const guide = null`) | M | CC | BM-R-G2/G3 | Pick one voice (D3); author the first-call content in RW's own words |
| G44 | Unverified numbers in brand sources: "5,300+ contractors", "$47M volume", "10,000+ claims", "25+ providers", 60-minute promise, insurer URLs | M | brand | BM-C-F8, BM-R-G5 | Ban list in the Brand Language Guard; no number reaches the game unsourced |
| G45 | Brand licence wording: CARSI is "IICRC CEC Accredited", never "IICRC Accredited"; NRPG is "not a claims advocate, broker or legal representative" | M | brand | BM-C §1 F1/F2 | Automated banned-phrase check on all authored copy |
| G46 | Hard Floors Course carries income claims that conflict with CARSI's no-income-claims rule | m | brand | BM-C §3.5 | Exclude from reuse |

### Area H. Game presentation and 1% polish

| ID | Gap | Sev | Personas | Evidence | Smallest change |
|---|---|---|---|---|---|
| G47 | HUD stats (Reputation, Business Credits, Capability, Industry Contribution) are undefined; staff watch jobs, approvals and callbacks. Four-stat header is by design (BRIEF "Four separate values") | M | all 4 | UA-S9, CH-S9, TA-S7, CC-S14 | Tooltip per stat now; add a staff task list ("call back by 4 pm") as a second panel. Replacing the stats is D5 |
| G48 | Decision card is a dense text wall with no hierarchy | M | TA UA | TA-S15, UA-S11 | Headline summary, comparison table, "why" row |
| G49 | Floating labels hard to read on white walls (known issue, backlog item 6) | m | all 4 | `index.html`, UA-S16, CH-S15 | Moisture map as a UI panel instead of world text |
| G50 | Heavy "fictional" and "simulation" repetition; no tag for "matches industry practice" versus "simplified" | m | UA CH TA | UA-S18, CH-S17, TA-S18 | One banner plus a per-rule tag |
| G51 | Little Australian specificity beyond AUD, QLD 4006 and Brisbane time zone; spelling must stay Australian (DR-Live uses "Mold") | m | UA TA CC | UA-S19, CC-S16, BM-R-M11 | State-aware script variants after the basics |
| G52 | Ground is a tiled ring pattern with a flat sky; no branded yard or van | P | TA | TA-S21 | Defer until G1 to G27 are closed |

---

## 2. Agent organisation

### 2.1 Rules all agents inherit

- **Mode.** Every agent is read-only until its Done contract is locked (`rules/done-gate.md`). With no contract, only recon and writes under `.claude/done/` are allowed.
- **State.** The service owns all state. The client only renders. No client-side rules.
- **Evidence.** Each finding or claim carries a file, frame or source. Anything inferred is marked INFERRED. A null search needs a positive control.
- **Never opens** `docs/research/IICRC-S500-facts.md` unless the founder lifts this rule. Standard text is never reproduced (CARSI IICRC AI Use Policy, BM-C §2.5).
- **Assets** are CC0 or owned.
- **P1. We are our own business.** The restoration business works for itself and its client, within the guidelines and laws of the land. It does not work for the insurance carrier; no CARSI or IICRC course says it does. The insurer is one party to a job, never the employer. Training never frames the trainee as acting for the insurer (DR-003).
- **P2. The pathway belongs to the person.** The game builds the player towards a qualified tradesperson. Skills, credentials, hours and history belong to the player and go with them if they leave a business; the business keeps only its own record (DR-004, SP-50).
- **P3. A fun complement, not a replacement.** The game sits beside courses, IICRC classes and on-the-job training and never claims to replace them. It is a game first: strategy, choices with trade-offs, several ways to build the character, progress and learn (SP-51).
- **P4. See-through and correct.** Building interiors can be made see-through to show water moving, mould inside cavities, wiring and pipe runs and other building science (SP-52). Physics, chemistry, biology and maths must be correct: every equation and constant is tested against a named open source referenced in the backend (DR-005, SP-53).
- **Founder-only actions:** push, merge, PR open, any spend, credentials, sign-ins, activation, brand or legal claims, any real-brand promise, and anything on the D-list below. The SPM queues these and never self-approves.
- **Release.** `pr-release-gate`, with an independent review bound to the exact final commit.
- **Voice.** Australian spelling, plain English, no unsourced numbers.

### 2.2 Senior Project Manager (SPM)

- **Mission.** Own the goal tree and spec list. Dispatch work, hold the dependency order, and keep one Done contract per change.
- **Inputs.** This register, the six docs, `DECISION_REGISTER.md`, agent reports.
- **Outputs.** Spec status board, weekly spec queue, founder decision queue (D-list), Done contract index.
- **Tools.** Read, Glob, Grep, task and agent dispatch. No Edit or Write outside `.claude/done/` and planning files.
- **May.** Assign, reorder, split specs, reject a report lacking evidence.
- **May not.** Build, approve its own contract, close a spec without QA's verdict, touch founder-gated actions.
- **Verified by.** QA and Evidence (SA9) audits SPM's status board against Done receipts each cycle.

### 2.3 Senior agents and sub-agents

| Senior | Mission | Sub-agents | Tools | Build or read-only | Verified by |
|---|---|---|---|---|---|
| SA1 Product and Learning Design | Own the learner journey from day one to competence; write user stories and acceptance checks; define the competence ladder | 1a Journey Walker (re-runs the four persona walkthroughs per build); 1b Curriculum Designer (first-week path by role); 1c Debrief and Check Author | Read, frame viewer, docs | Read-only plus spec files | SA9 re-walk using the same persona scripts; two reviewers blind-score time-to-competence |
| SA2 Industry Knowledge and Standards | Plain-English primers, glossary, safety lines, insurance basics, every claim sourced | 2a Glossary and Primer Author; 2b Insurance and Compliance Researcher (Code of Practice, APP, WHS, QLD rules); 2c Source Librarian and Fact Checker | Read, web search, fetch | Read-only; writes draft content only | 2c checks each claim to a named source; unsourced lines are dropped; S500 file stays closed |
| SA3 Claims and Admin Workflow | Job record, status model, scope and approval, forms, close-out, contact log | 3a Intake and Job Record Designer; 3b Scope, Approval and Forms Designer; 3c Job Board and Status Designer | Read; may propose service command specs | Read-only; specs only | SA8 implements and SA9 runs command-level checks |
| SA4 Customer Channels | Scripts, templates, scenarios for phone, email and photos, counter, complaint, vulnerable customer | 4a Phone Scripts; 4b Email and Photo; 4c In-Person and Vulnerable Customer | Read, doc drafting | Read-only; draft content | 5d banned-phrase check; legal review is a founder-gated step (D8); SA9 blind-test of scenario scoring |
| SA5 Brand Integration | Represent CARSI, RestoreAssist, Disaster Recovery, NRPG without false claims | 5a CARSI Mapper; 5b RestoreAssist Mapper; 5c DR and NRPG Mapper; 5d Brand Language Guard | Read across brand repos | Read-only; 5d owns the banned-phrase list | 5d checks all authored copy; any real-brand claim is founder-gated |
| SA6 Simulation and Science | Loss-type scenarios, drying model, consequence rules, stop-work | 6a Scenario Author (follows SCENARIO_AUTHORING_SPEC); 6b Moisture and Drying Model; 6c Safety Consequence Rules | Read, scenario schema tools | Build under contract (scenario data only) | Scenario audit with controls (see 2.4); values cite a source; no S500 text copied |
| SA7 Game Client | Interactivity, screens, HUD tooltips, accessibility | 7a Interaction (buttons, keyboard, focus); 7b Screens and Presentation; 7c Accessibility | Godot 4.7.2, headless run, frame capture | Build under contract (`client/ui/`, `client/levels/`) | SA9 live click test; frame capture compared to the acceptance check |
| SA8 Service and Data | Commands, schemas, content store, rules; the service owns all state | 8a Commands and Rules; 8b Content and Schema Store | TypeScript, test runner | Build under contract (`rw-service/apps/web/src/lib/restoration-world/`) | Unit and command tests; mutation or negative control planted per rule |
| SA9 QA and Evidence | Done contracts, controls that can fail, live walkthroughs, independent review | 9a Done Contract Keeper; 9b Control Auditor (positive control, blind tests); 9c Live Walkthrough Runner; 9d Review Lane Operator | Read, test runners, game run, `independent_review.py` | Read-only on product code; writes `.claude/done/` | Self-test of `donectl selftest` each session; 9d reports lane by lane |
| SA10 Research | Competitor and standards scans, live brand-repo reading, source currency checks | 10a Competitor Scanner; 10b Brand Repo Reader; 10c Currency Checker (prices, standards editions, quotas) | Read, web search | Read-only | Every item cites a retrieved source; stale facts are re-fetched, not recalled |

### 2.4 Verification pattern for every spec

1. 9a locks the Done contract before any work: acceptance checks, evidence class, owner.
2. The owner builds only inside its stated paths.
3. 9b adds a check that can fail (plant the defect, show red, then green).
4. 9c re-runs the persona walkthrough against the built frame.
5. 9d runs the independent review bound to the final commit. Review lanes follow `lane_registry.py --list`; any lane failure is diagnosed, not skipped.
6. The founder merges. The SPM never does.

---

## 3. Goal tree and spec list

**Goal.** A brand-new staff member, trained or untrained, handles a storm-leak phone call, a photo email and a walk-in correctly using only Restoration World, in a measured time (target set at D12).

### Objectives, in time-to-competence order

- **O1.** Make the product usable by a human (G2, G3, G5, G8).
- **O2.** Give the new admin a day-one path and the first call (G1, G9, G10, G33).
- **O3.** Email and photos (G14, G15, G16).
- **O4.** Counter, status and difficult customers (G17 to G20, G22).
- **O5.** The claim record, money and evidence behind what they say (G21, G23 to G30, G38).
- **O6.** Knowledge, brands and compliance (G31, G32, G34 to G36, G40 to G46).
- **O7.** Assurance and polish (G6, G7, G47 to G52, G39).

### Specs

Format: ID. Title. Persona story. Acceptance checks. Depends on. Owner.

**O1 Usable**
- **SP-01. Working navigation and selectable decisions.** UA: "As a new admin I can press a button and choose an option." Checks: (a) each of the six nav buttons opens a screen or a labelled "coming in L#" state; (b) clicking or pressing Enter on an option row sends `decide-claim` and the stage advances; (c) a headless test fails if a button has no handler (planted-defect control). Depends: none. Owner: SA7 with SA8.
- **SP-02. Plain labels.** CH: "I never see 'Revision' or 'Stage: briefing'." Checks: grep of `client/ui/` finds none of the retired labels; one status vocabulary shared by service and client; frame capture shows it. Depends: SP-01. Owner: SA7.
- **SP-03. Glossary with "say it like this".** UA: "I hover a term and read a plain meaning and a customer line." Checks: every term used on the L2 card (list from G5) has an entry with a source; hover works by mouse and keyboard; a test fails if a card uses an undefined term. Depends: SP-01. Owners: SA2 content, SA7 UI, SA8 store.

**O2 Day one and first call**
- **SP-04. Role picker and first-day checklist.** UA: "I choose my role and see five steps." Checks: role stored by the service; checklist item completion is service state; a frame shows step 1 within one screen of launch. Depends: SP-01, SP-03. Owner: SA1 design, SA7 and SA8 build.
- **SP-05. Call intake form creating a job.** UA/CH: "I capture the caller's details and the job exists." Checks: new service command `lodge-job`; required fields from RA `spec.md` §10; missing required field is refused; the job appears on the board. Depends: SP-04. Owner: SA3 spec, SA8 build.
- **SP-06. First 60 seconds script and triage.** UA: "I know what to ask and what never to say." Checks: triage questions and warnings present; "do not say" list enforced by a dialogue scenario that scores a banned reply as failed; Brand Language Guard passes. Depends: SP-05. Owner: SA4 (4a), SA2.
- **SP-07. Storm ceiling leak scenario.** UA: "The call I just took is playable." Checks: scenario conforms to SCENARIO_AUTHORING_SPEC; includes make-safe, power, wet ceiling and older-building hazard; unsafe options have stop-work (SP-21); every number cites a source; scenario audit with a planted defect goes red. Depends: SP-06. Owner: SA6.
- **SP-08. Phone call simulator.** UA: "I pick replies and see why." Checks: dialogue scenario type in the schema; each reply has a consequence and a reason; debrief (SP-27) records the attempt. Depends: SP-06, SP-07. Owners: SA6, SA8, SA7.

**O3 Email and photos**
- **SP-09. Email template library and compose check.** CC: "I send the right email without inventing wording." Checks: templates for the G14 list, filled from job fields; banned claim check (no "you are covered", no income claims); every template marked "draft, needs legal review" until D8. Depends: SP-05. Owner: SA4 (4b).
- **SP-10. Photo triage.** UA: "I know what a usable photo shows and what to ask for." Checks: per-loss-type required-shot list; each missing shot has a "request this" template; fictional images only. Depends: SP-09. Owner: SA4, SA2, SA7.
- **SP-11. Attachments and privacy card.** CC: "I attach the right documents and handle personal information correctly." Checks: checklist per fictional insurer profile; privacy text cites APP and passes legal review (D8). Depends: SP-09, SP-31. Owner: SA2 (2b), SA4.

**O4 Counter and status**
- **SP-12. Job record and three-job board.** TA: "I see three live jobs and who owns the next action." Checks: board lists status, next action, owner; sorted by due time; the three jobs are service state, not hard-coded in the client. Depends: SP-05. Owners: SA3 (3c), SA8, SA7.
- **SP-13. Customer status page and counter script.** UA: "A walk-in asks what is happening and I answer." Checks: status page uses only plain labels; counter script has five steps; scenario scores an over-promise as failed. Depends: SP-12. Owners: SA4 (4c), SA7.
- **SP-14. Upset customer scenario.** TA: "I handle an angry customer with the file open." Checks: scenario with listen, acknowledge, check file, options, escalate, record; complaint logged on the job (SP-20). Depends: SP-13. Owner: SA6, SA4.
- **SP-15. Vulnerable-customer and accessibility cards.** CC: "I recognise when to escalate." Checks: cards present and linked from the intake form; escalation map reachable in one click; accessibility follows row 9.11. Depends: SP-13. Owners: SA4, SA7 (7c).

**O5 Claim record, money, evidence**
- **SP-16. Job parties and loss timeline.** CH: "The job has insurer, claim number, excess, dates." Checks: schema fields added; fictional data only; refusal on missing required. Depends: SP-05. Owner: SA3, SA8.
- **SP-17. Scope and approval states.** CH: "I send scope and wait for the insurer." Checks: states drafted, sent, approved, queried, rejected, variation; work cannot start before approved unless emergency make-safe flag; each transition logged. Depends: SP-16. Owners: SA3 (3b), SA8.
- **SP-18. Who pays what.** UA/CH: "I can say what the insurer pays, what the customer pays, and GST." Checks: estimate shows excess and GST; the L2 card no longer shows fee as business income without the split; credits rule per D7. Depends: SP-17. Owners: SA3, SA8, SA7.
- **SP-19. Drying record.** TA: "I read daily readings against a dry target." Checks: readings per zone per day; target value cites a source named by SA2 (not the S500 facts file); "dried %" is replaced or explained; chart renders. Depends: SP-16, SP-07. Owner: SA6 (6b), SA8, SA7.
- **SP-20. Contact log.** CH: "Every call and email is on the job." Checks: append-only; entries carry who, when, channel; simulator and compose screens write to it. Depends: SP-16. Owner: SA8.
- **SP-21. Stop-work on unsafe action.** UA: "Doing the unsafe thing ends the job and records an incident." Checks: the unsafe option (L2 option 4) no longer pays 550; incident record created; planted-defect control proves the old payout is gone. Depends: D6. Owner: SA6 (6c), SA8.
- **SP-22. Insurer report from job state.** TA: "I produce a daily moisture summary for an insurer." Checks: report built from SP-19 and SP-20 data; completeness checklist; missing item flagged. Depends: SP-19, SP-31. Owner: SA3, SA8, SA7.
- **SP-23. Authority forms and close-out.** CH: "I issue the forms and close the job with an invoice." Checks: forms listed in G29; marked "draft, needs legal review"; close-out record and invoice step; job leaves the open board. Depends: SP-17, SP-18. Owner: SA3 (3b), SA8.

**O6 Knowledge, brands, compliance**
- **SP-24. Insurance and make-safe primers.** UA: "I can answer 'will I be covered?' without promising." Checks: one page each; every claim sourced; "do not promise cover" rule enforced in SP-06 and SP-09. Depends: SP-03. Owner: SA2.
- **SP-25. Brand map and entry points.** All: "I know when to refer someone to CARSI, RestoreAssist, Disaster Recovery or NRPG." Checks: one screen; each brand states what it does in its own docs' terms; Brand Language Guard passes; no unsourced numbers; "IICRC CEC Accredited" wording used. Depends: D1, D3, D4. Owner: SA5.
- **SP-26. CARSI link-outs on decision cards.** CC: "I see the training behind a decision." Checks: each link is either a verified live course (Q5, BM-C) or a "coming in CARSI" label; nothing implies a credential is issued (`scenario.ts` L5 rule). Depends: SP-25, D14. Owner: SA5 (5a).
- **SP-27. Compliance prompts.** CH: "I am prompted at acknowledgement, update and complaint." Checks: each prompt cites a named source; legal review gate (D8). Depends: SP-17. Owner: SA2 (2b).
- **SP-28. Fictional insurer profiles.** CH: "I learn that evidence rules differ by insurer." Checks: profiles shaped like RA's six; no real portal URLs or turnaround days; every profile flagged fictional. Depends: D11. Owner: SA5 (5b), SA3.

**O7 Assurance and polish**
- **SP-29. Competence check and debrief.** UA: "After each scenario I see what the standard says versus what I did." Checks: debrief text exists per scenario; attempt stored by service; pass rule set per D12. Depends: SP-07, SP-08. Owners: SA1 (1c), SA8.
- **SP-30. Four-persona regression.** QA: "Every build, the four walkthroughs re-run." Checks: scripted live walkthroughs for UA, CH, TA, CC; each sticking point from this register that is marked closed is checked on a frame; report lists S-codes still open. Depends: SP-01. Owner: SA9 (9c).
- **SP-31. What-is-built indicator.** TA: "I can see what is real versus planned." Checks: state derived from `LEVEL_MANIFEST.md` status; test fails if the manifest and the indicator disagree. Depends: SP-01. Owner: SA7.
- **SP-32. HUD tooltips and staff task panel.** CH: "I see jobs and callbacks, not only game stats." Checks: each stat has a tooltip; task panel shows due times from service state. Depends: SP-12, D5. Owner: SA7.
- **SP-33. Decision card redesign and moisture map panel.** TA: "I can read the card." Checks: headline, comparison table, "why" row; map is a UI panel; frame capture legible on white walls. Depends: SP-19. Owner: SA7 (7b).
- **SP-34. Equipment names and cards, ground and van polish.** All: "I learn what an air mover looks like." Checks: named props, assets CC0 or owned with a licence note; no solid black props in frames. Depends: all above. Owner: SA7.

**O8 Growth and scenario engine (v0.2)**
- **SP-35. Loss-aware call judge (OP-01).** CH: "What I miss on the call shows up when I reach the house." Checks: 20 scripted calls with known-wrong answers each score FAILED; a golden-sample run keeps every grade when the model changes; a service test shows the site state differs by the call choices. Depends: SP-05, SP-08, D18, D30. Owners: SA4, SA8, SA9.
- **SP-36. Code of Practice clock (OP-02).** Staff member: "I know what the insurer must do and when, so I can keep my client informed." The Code binds the insurer, not us (P1). Checks: a claim run past day 10 without an information request raises the complaint event; every timeframe row cites its Code paragraph and edition (the October 2023 update is current; a redraft is pending); a control that deletes a row goes red. Depends: SP-27, G57, D8. Owners: SA2 (2b), SA8.
- **SP-37. Supervisor view and competency crosswalk (OP-03).** Supervisor: "With my staff member's consent, I see where they are." Checks: the view shows a player's progress only while that player's consent is recorded, and a control without consent shows nothing (P2); every mapped SP appears in the export against the CPP restoration units; an unmapped competency is listed as a gap, not dropped. Depends: SP-29, G60, D31. Owners: SA1, SA7.
- **SP-38. Standards tags on results (OP-04).** UA: "I see which rule each deduction comes from." Checks: any result-screen deduction without a clause or competency tag fails the build; each tag names an edition; no standard text enters the repo (D22). Depends: SP-29, D22. Owners: SA2, SA9.
- **SP-39. Numbers register (OP-05, council A4).** All: "Every number I am shown has a source." Checks: every constant, material and house value has a row (value, unit, source tag published, tuned or UNVERIFIED, edition); the service loader refuses a scenario that uses a constant with no row; a lint control with an untagged value goes red. Depends: none. Owners: SA8, SA10.
- **SP-40. Mould index (OP-06).** TA: "Slow response grows mould, faster on some materials." Checks: at equal humidity and temperature, particleboard reaches visible mould before plasterboard; the model is named and cited before release; no fixed onset hour is shown. Depends: SP-39, D21. Owners: SA6, SA10.
- **SP-41. cmi5 and xAPI emitter (OP-07).** Employer: "Our learning system records the session." Checks: a test learning record store receives "initialized" and "completed" from a launch with cmi5 parameters; a launch without them records nothing and says so on screen. Depends: SP-29. Owners: SA8, SA7.
- **SP-42. Credential sample (OP-08).** Technician: "I can show a signed record of what I practised." Checks: the sample validates against Open Badges 3.0; it states "not IICRC certification"; the NRPG name follows D4. Depends: D4, SP-29. Owners: SA5, SA8.
- **SP-43. Day-2 recall (OP-09).** New handler: "Two days later I am asked what I chose and why." Checks: a recall answer is stored against the original decision id with its timestamp; a recall with no matching decision is refused. Depends: SP-29. Owners: SA1, SA8.
- **SP-44. Seeded house layouts (OP-10).** Trainer: "No two trainees see the same house." Checks: seeds 1 to 20 give connected room graphs with no unreachable room; the same seed gives the same house twice. Depends: SP-46. Owners: SA7, SA6.
- **SP-45. Data-driven scenario (council A1).** Dev: "W1 is data, not code." Checks: W1 loads from a validated scenario file; `ZoneId`, `OptionId` and the fee become data; old and new W1 give identical `/world` state and replay; a malformed file is refused with a reason. Depends: SP-39. Owners: SA8, SA9.
- **SP-46. House description and generator with parity (council A2, A3).** Dev: "The house is a description file." Checks: the generator, given today's house, outputs the same 58 pieces as `PIECES`; `claim_audit.gd` passes unchanged; a control that drops one piece fails; the audits take a house and a scenario as input. Depends: none. Owners: SA7, SA9.
- **SP-47. Phase-0 spikes (council A5).** SPM: "We know what T3, fibro and the ABS ranking cost before we commit." Checks: three reports, each listing what was searched or built: a filmed T3 raised-floor room; a CC0 search for fibro, weatherboard and lath and plaster with its query log; an ABS TableBuilder dwelling-structure query. Depends: none. Owners: SA10, SA7.
- **SP-48. Commit-before-reveal triage (council B1).** TA: "I call category, class and hazards before I see the cause." Checks: the service records the prediction before the cause is shown; a reveal before the prediction is refused; the debrief names the specific miss. Depends: SP-45, SP-49. Owners: SA8, SA1.
- **SP-49. Decision-structure matrix and practitioner panel (council B5).** SPM: "Each scenario earns its place by a decision the others lack." Checks: every slate scenario has a distinct critical decision in the matrix, or is merged and the merge reported; at least 5 practitioners rate the options with agreement published; split decisions are unscored or labelled "defensible either way". Depends: D16, D24. Owners: SA6, SA2, SPM.

**O9 Player pathway and building science (v0.3)**
- **SP-50. Portable person record (P2, DR-004).** Player: "If I leave this business, my skills and credentials come with me." Checks: the service holds a person record separate from the business, with Capability, Industry Contribution, credentials, hours and a personal reputation; Business Credits and the business's reputation stay on the business; a service test where the player leaves one business and joins another keeps every person value and leaves the old business's values behind; a planted defect that clears the person record on leaving turns the test red; the HUD shows person and business values apart and the filmed run shows the screen equals the service; an existing save loads into the new shape without losing a value. Depends: D35. Owners: SA8, SA7, SA9.
- **SP-51. Progression paths and character building (P3).** Player: "I choose how I grow, and there is more than one way to get there." Checks: at least three paths (technician, admin, business owner) plus specialist branches, defined as service data; progress can be earned at least three ways (scenarios, strategy choices with trade-offs, events or mentoring); a service test shows two players reach the same rung by different routes; no path or rung claims a real qualification (CARSI and IICRC courses stay the route to those). Depends: SP-50, founder approval of the path list. Owners: SA1, SA8, SA7.
- **SP-52. See-through building view (P4).** Learner: "I can look inside the wall and watch the water, the mould and the wiring." Checks: a view toggle makes walls, floors and ceilings see-through and shows studs, insulation, pipes and cables from the house description (SP-46); water and moisture are drawn from a moisture field the service computes, and mould from the service's mould index per surface (SP-40); the client computes nothing (claim audit control: a client-side moisture change is caught); every drawn layer has a source in SP-53. Depends: SP-46, SP-53, SP-40. Owners: SA7, SA6, SA8.
- **SP-53. Backend source register (P4, DR-005).** Learner: "I can ask where any number comes from." Checks: the service holds a source row (id, title, publisher, URL, licence, retrieved date, exact location) for every constant and model; every constant names a source; the loader refuses a constant with no source or a source with no licence; each model has a validation test against its source (input, expected output from the source, tolerance) and a control that breaks the model goes red; the client shows a value's source on request without computing anything. Extends SP-39. Depends: none. Owners: SA8, SA10, SA9.

---

## 4. Founder decisions

- **D1. Are the CARSI Campus, Disaster Recovery and NRPG GAP rows approved?** ANSWERED: yes. DR-002 (20 October 2026) approves all four brands and the rows 9.3B, 9.3C and 9.3D. Still open under D3 and D4: which real-brand facts may appear on screen. Until then, brand screens use each brand's own published wording and no unsourced numbers.

- **D2. How does the admin and claims-handler track relate to the existing levels?**
  - **Option A (recommended).** A parallel Front Desk track starting as a sibling of L2. L11 Administration becomes its capstone, and L20 (interlocking claim) reuses its job record, board and scripts.
  - **Option B.** Fold the whole track into L11. This leaves a new admin with nothing to do until L10 and earlier are built (`LEVEL_MANIFEST.md`).
  - **Option C.** Make the track a separate product. This breaks "service owns state" and the shared progression model.
  - Recommendation: A. It is the only option where a new admin can start on day one.
- **D3. Which Disaster Recovery voice does the trainee hear?** The sources conflict: a Brisbane contractor with a 1300 line (`DR-New/SITE_STRUCTURE.md`), a distributor "not service provider" (`Disaster Recovery/CLAUDE.md`), or the NRPG platform (`DR-New/AGENTS.md`) (BM-R). It blocks SP-25 and the phone scripts.
- **D4. Which NRPG name, points split and module list are canonical?** The opportunity scan found the same three name expansions in public sources (its FD3); SP-42 waits on this. The file evidence:
  - Three name expansions (BM-C-F3).
  - Two points splits (BM-C-F9).
  - Module counts of 14, 20, 22 and 24, against the "21" RW assumes (BM-C-F6).
  - This blocks L18/L19 acceptance tests and SP-25.
- **D5. May the staff-facing screens sit beside the four-stat HUD, or must the HUD change?** BRIEF decision 10 says "owner first", and the four separate values are by design (BRIEF). I recommend keeping the stats, adding tooltips and a staff task panel (SP-32), and amending decision 10 to allow staff-first entry.
- **D6. Does the unsafe power shortcut stop the job, or stay as a paid option?** Today it completes and pays 550 (`index.html` Q3). I recommend stop-work plus an incident record (SP-21). This changes the credits rule.
- **D7. Does "credits = fee minus cost" stay?** Four personas found money framed as game points (UA-S8, CH-S7, TA-S12, CC-S13). I recommend showing who pays what (insurer, excess, GST) on screen and keeping credits as a separate progression number.
- **D8. Who legally reviews the scripts, forms and privacy text?** `Legal_Templates` is headed "DRAFT VERSIONS - REQUIRE LEGAL REVIEW BEFORE USE" (BM-C). RA's front-desk spec says a lawyer must sign off call scripts (BM-R). Until named, every such item ships labelled "draft, needs legal review".
- **D9. Is the storm ceiling leak the second built scenario?** It is the exact call UA made. I recommend yes (SP-07).
- **D10. Author in RW's own words, or reuse NRPG and CARSI material?** The tracker marks all NRP modules "Content Review: Pending" (BM-C-Q4). I recommend using them as source structure only (SCOPE method, claim lifecycle, quiz shape; BM-C §4 A1 to A8) and rewriting with fictional data.
- **D11. May fictional insurers be modelled on real ones?** RA's profiles name six real insurer groups, with portal URLs and turnaround days I could not source (BM-R). I recommend fictional insurer names and no real contact details.
- **D12. What is the measurable time-to-competence target, and what counts as pass?** I recommend the founder sets it. The only pass mark in the evidence is CARSI/NRPG quizzes at 80% with 3 attempts (BM-C §2.2). That is a precedent, not a decision for this track.
- **D13. Authorise a live click test of the client?** Partly answered: the coordinator confirmed G2 and G3 in the code (see the evidence note at the top); SP-01 (882d37d) has since closed both. A live click test needs no founder approval; SA9 (9c) runs it as the first step of SP-01.
- **D14. Does RW define the admin curriculum before CARSI builds Administration Development (P8, IDEA, no spec), or wait?** I recommend RW goes first, with "coming in CARSI" labels (BM-C-Q3).
- **D15. Who owns the "1%" backlog in G52 and G39 (assets, branded yard, van)?** I recommend deferral until O1 to O5 are closed, and CC0 or owned assets only.
- **D16. Who reviews industry content (G54)?** A restoration reviewer and an insurance reviewer, named by the founder. Every content item ships with a source line and a reviewer tick. Also the opportunity scan's FD8.
- **D17. May one named agent open `docs/research/IICRC-S500-facts.md` for category checks (G55)?** Until answered, no agent opens it.
- **D18. How are calls presented to the trainee: text, recorded audio or synthetic voice (G62)?** I recommend text first, voice after the D30 trial.
- **D19. What "36 scenarios" means (council D1).** I recommend 36 distinct base scenarios as the long-run target, tiers as a difficulty setting, and release one shipping only the water scenarios that pass the matrix (SP-49).
- **D20. Release one scope (council D2).** I recommend water only, on T1 and T2, with T3 only if its spike passes (SP-47).
- **D21. Approve or defer mould, fire, crime scene and biohazard (council D3).** I recommend mould approved for phase 2 design only (SP-40), and fire, crime scene and biohazard deferred until after the pilot and a psychologist review.
- **D22. Licence route for IICRC material (council D4).** I recommend in-house rules only, no standard text in the repo or any AI pipeline, until a lawyer rules; physics from open or government references.
- **D23. Strata as house type T6 (council D5).** I recommend yes in the model, built in phase 2 or later (also G58).
- **D24. Scenario count set by evidence (council D6).** I recommend the matrix (SP-49) sets the honest count; scenarios that share a critical decision merge into one scenario with levers.
- **D25. Sharing and user-written scenarios (council D7).** I recommend release one single-user, with a reviewed parameter whitelist and no free text.
- **D26. Correctness of the science (council D8, revised by the founder).** ANSWERED: correctness is the goal (P4). Every equation and constant is tested against a named open source referenced in the backend (DR-005, SP-53). "Indicative" is a temporary label on a value that has not yet passed its test, and comes off when it does; it never stands in for correctness.
- **D27. Neuroscience scope (council D9).** I recommend two testable mechanisms only: a time-pressure unlock and occupant communication decisions.
- **D28. Expert and asset spend (council D10).** Founder only. I recommend a small subject-matter-expert budget for water in phase 1 (an electrician and a water restoration practitioner); it is not sized yet.
- **D29. Pilot offers (opportunity FD1).** May the agents prepare, without contacting anyone, pilot offers for one IICRC school, one RTO, one insurer and one TAFE?
- **D30. Voice and AI-judge budget (opportunity FD2).** Decide after a 20-call trial (SP-35).
- **D31. Audience (opportunity FD4).** ANSWERED by DR-003: anybody wanting to learn restoration and building science. Insurers are not a buyer target (P1).
- **D35. Which stats belong to the person and which to the business?** ANSWERED by DR-004: Capability, Industry Contribution, credentials and a personal reputation belong to the person; Business Credits and the business's reputation belong to the business (SP-50).
- **D36. Sources for building science without paid standards.** ANSWERED by DR-005: university, government and open-source material only, each value referenced in the backend (SP-53). Buying a standard stays a founder decision (D28).
- **D32. Continuing-education credit (opportunity FD5).** May we ask IICRC whether simulation hours can count?
- **D33. Disaster Ready Fund (opportunity FD6).** Pursue a grant? The applicant must be a state agency, council or non-profit.
- **D34. Next market (opportunity FD7).** New Zealand before the UK and US, or hold both until the Australian insurer module is proven?

---

## 5. Order of work and limits

**Recommended sequence.**
1. SP-01 to SP-03, with the D13 click test first.
2. SP-04 to SP-08 (day one and first call).
3. SP-09 to SP-15 (email, counter, difficult customers).
4. SP-16 to SP-23 (job record, money, evidence).
5. SP-24 to SP-28 (knowledge, brands).
6. SP-29 to SP-34 (assurance and polish).

SP-30 (four-persona regression) should start as soon as SP-01 lands, so every later spec is walked.

**Founder decisions that gate work.**

| Blocks | Decisions |
|---|---|
| Content freeze | D3, D4 |
| Legal wording | D8 |
| Rules change | D6, D7 |
| Scope | D2, D9 |

**Not checked or unreliable.**
- The architect did not re-open any frame, doc or source. All findings are from the supplied walkthroughs.
- G7 rests on code search only. G2 and G3 were confirmed in the code (top of this file) and are closed by SP-01 (882d37d).
- The `rw-service` source was only partly read (`scenario.ts`). What commands and data it holds beyond that is unknown.
- Industry-practice items marked INFERRED in the walkthroughs (Code of Practice, APP, WHS, asbestos in older homes, QLD rules) have no named Australian source yet. SA2 must source each before it ships.
- The CARSI course catalogue is stale (BM-C-Q5), so no course link should ship without a live check.
- `docs/research/IICRC-S500-facts.md` was not opened by any agent. Spec SP-19's dry target needs a source that does not require opening it, or a founder decision to lift the rule.

---

## 6. Additions from the completeness critic

The critic's point CG1 (no roster, no checks) came from a truncated copy of this framework; the full text above has both.
CG15 is settled by DR-002. The rest become gaps G53 to G62, each with an owner. Specs for them come in v0.2.

| ID | Gap | Sev | Owner | Work that closes it |
|---|---|---|---|---|
| G53 | No live run by a person: every persona was a model reading files; no real novice has used the product (CG2) | B | SA9 (9c), SA1 | Live click test first (D13), then a timed trial with 3 to 5 real novices against the D12 target |
| G54 | No named industry reviewer for content truth: insurance, make-safe, WHS and drying content have no sign-off (CG3) | B | SPM, founder | Founder names a restoration reviewer and an insurance reviewer (D16); each content item ships with a source line and a reviewer tick |
| G55 | The L2 water category may not match the source: a washing machine supply hose versus discharge changes the category (CG5) | M | SA6, SA2 | A source other than `docs/research/IICRC-S500-facts.md`, or a founder decision to let one named agent open it (D17) |
| G56 | After-hours emergency calls not walked; DR's emergency guide content is empty (CG6) | M | SA4 (4a) | A 2 am call persona walk; roster, escalation and dispatch rules; depends on D3 |
| G57 | Complaints and internal dispute resolution under the General Insurance Code of Practice not sourced or built (CG7) | M | SA2 (2b), SA4 | Source the obligations; one complaint scenario with a recorded outcome; legal review (D8) |
| G58 | Strata, commercial and tenant or landlord claims: no persona, no scenario ("the caller is not the policyholder") (CG9) | M | SA6, SA4 | One strata and one commercial scenario on the L17 list |
| G59 | Insurer, loss adjuster and builder relationships: no walked approval chase; no excess, scope dispute or cash settlement content (CG10) | M | SA3, SA2 | Persona walk of the approval chase; content authored with fictional insurers (D11) |
| G60 | No supervisor or owner view: nobody can see a new starter's progress, so "fast-tracked" cannot be measured (CG12) | M | SA1, SA7 | Supervisor persona; progress report (modules, pass marks, call-simulator results) |
| G61 | Brand assets not mapped (logos, colours, fonts, tone rules) and brand wording rules not machine-checked (CG13, CG16) | M | SA5 (5d) | Brand asset inventory; a build-time banned-phrase and unsourced-number check |
| G62 | Call presentation undecided: text, recorded audio or synthetic voice (CG19); privacy, Spam Act, call recording and state variation not applied (CG20) | m | SA4, SA2 | A format decision before call scripts are authored (D18); sources for each rule; legal review (D8) |

New founder decisions from this section are D16, D17 and D18 in section 4.

## 7. How the agents run

Claude Code sub-agents cannot start other sub-agents. The Senior Project Manager is therefore the main session, or a
workflow script, following `.claude/agents/rw-spm.md`. It dispatches the senior agents. Each senior agent's sub-agents run
as separate dispatches carrying that senior's brief, not as nested calls.

## 8. Link to the scenario library work

A separate council (house types, scenario catalogue and science, learning science, market) is running for the founder's
scenario-library directive: 36 or more scenarios across water, fire and smoke, mould, crime scene and biohazard, on the
five most common Australian house types. Its result is section 10.

---

## 9. Opportunity register (v0.2)

Six market scouts (training simulations, claims handling, Australian building science, credentials and learning,
adjacent markets, technology) ran 57 searches and returned 44 opportunities; a strategist ranked them by value to the
founder's goals, speed of a first slice and difficulty to copy (workflow `wf_628b2847-333`, 20 October 2026). Sources are
scout-reported (class L). Three were reopened by the coordinator: the Insurance Council Code of Practice page and the
1EdTech Open Badges page confirmed the memo; training.gov.au returned no text to the fetch tool, so CPPCLO4104 is not
checked. Fifteen claims the scouts flagged as unverified (vendor outcome figures, market sizes, insurer willingness to pay,
mould onset hours) are leads only and must not appear in product or marketing copy.

- **OP-01. Claims-handler track where the call hits the same simulated house.** A wrong answer on the phone produces a wrong outcome on site. No competitor links the two. Build: a scripted FNOL call with hidden facts drawn from L2 state and a rubric judge. Run it text-only first, voice later. Three dialogue choices change what the site visit finds. Benefits: new handlers, insurers, TPAs, restorers. Brands: RestoreAssist, Disaster Recovery, CARSI. First step: attach one call scene to the burst-hose loss. Serves: G9, G12, G34, G33, SP-05, SP-08, SP-20. The AI-judge layer is a new spec (SP-35). Sources: https://www.outdoo.ai/solutions/claims-roleplay-training ; https://wireface.dev/simulator/ ; https://github.com/aws-samples/sample-ai-assisted-call-center-agent-training ; https://tsagroup.com.au/services/ai-conversation-simulation/
- **OP-02. Code of Practice timeline from the restorer's side.** The trainee learns what the insurer must do under the General Insurance Code of Practice and when, so they can keep their client informed and know the client's complaint route (AFCA). The Code binds the insurer, not the restorer (P1). Build: a rules table plus calendar, then 5 scenario cards, each with a clean path and a failure path. Benefits: restoration staff and their clients. Brands: CARSI, NRPG, RestoreAssist. First step: encode Code paragraphs 68-77 and 81 and run 3 scripted claims. Serves: G32, G57, SP-27, SP-14. New spec: SP-36. Sources: https://insurancecouncil.com.au/cop/ ; https://www.afca.org.au/media/2104/download ; https://financialrights.org.au/wp-content/uploads/2025/09/250829_afcaapproach_gi-claims-handling.pdf
- **OP-03. Surge-week pack for restoration businesses.** A 90-minute "first catastrophe week" module for a restoration business taking on new staff when a storm or flood brings a surge of jobs, plus a supervisor view with the staff member's consent (P2). Build: map 8-10 SPs to the CPP restoration units, then a skills record the player owns. Benefits: restoration businesses and their new staff. Brands: RestoreAssist, CARSI, NRPG. First step: a one-page crosswalk. Serves: G1, G60, SP-04, SP-29, SP-32. New spec: SP-37. The insurer sources below describe surge workforce pressure; they are context, not a buyer list. Sources: https://insurancecouncil.com.au/wp-content/uploads/2025/09/ICA-Submission_Building-a-skilled-and-adaptable-workforce.pdf ; https://anziif.com/-/media/files/about/claims-handling-framework/anziif-claims-handling-framework-pdf.pdf?hash=0E12DD47C000F6789DEFBEF62E050D6E&rev=59550ed814f04b099d72eff2f6e5e4b0 ; https://www.fma.govt.nz/assets/Reports/Weather-Events-Claims-Insights.pdf ; https://tools.naturalhazards.com.au/recommendation/rec330-4415
- **OP-04. Standards-tagged scoring (S500/S520, CPPCLO4104, ANZIIF) on every result screen.** Every score deduction shows the standard or competency behind it. Build: a tag table plus an evidence export mapped to unit elements. This is mapping, not replacement of an RTO assessor. Benefits: RTOs, employers, insurers. Brands: CARSI, NRPG. First step: tag 3 L2 outcomes. Serves: G6, G25, G34, SP-19, SP-29. New spec: SP-38. Sources: https://www.insurancenews.com.au/local/water-restoration-standard-sets-new-benchmark-for-claims ; https://incleanmag.com.au/recognition-not-reinvention/ ; https://training.gov.au/training/details/CPPCLO4104 ; https://www.asqa.gov.au/sites/default/files/2025-10/Practice%20Guide%20%20-%20Recognition%20of%20Prior%20Learning%20and%20Credit%20Transfer.pdf
- **OP-05. Cited house library: five archetypes, climate zone, labelled materials.** Every house, zone and material value carries a source tag. Published values are separated from tuned ones. Build: an archetype table (ABS, CSIRO), a postcode-to-climate-zone lookup, and a materials CSV with a "source" column. Benefits: learners, facility builders, marketing. Brands: CARSI, Disaster Recovery, RestoreAssist. First step: a one-page table of five archetypes against their ABS and CSIRO rows. Serves: scenario library work (section 8 of the framework), G51, G55. New spec: SP-39. Sources: https://www.abs.gov.au/census/about-census/census-statistical-independent-assurance-panel-report/36-dwellings ; https://ahd.csiro.au/australian-housing-data/ ; https://www.abcb.gov.au/abcb-data-resources ; https://abcb.prod.abcb.gov.au/editions/ncc-2025/adopted/volume-one/j-energy-efficiency/36-material-properties
- **OP-06. Mould engine and graph-based moisture/smoke solver.** The player feels slow response. Particleboard hits visible mould before plasterboard. Build: an RH/temperature/time index per material, then a room-graph moisture model. Validate offline only. Benefits: learners, CARSI assessment. Brands: CARSI, Disaster Recovery. First step: a scratch-scene index test. Serves: G25, G55, SP-19. New spec: SP-40. Sources: https://web.ornl.gov/sci/buildings/conf-archive/2007%20B10%20papers/162_Viitanen.pdf ; https://github.com/FireDynamics/ARTSS ; https://github.com/godotengine/godot-proposals/issues/2094
- **OP-07. Godot cmi5/xAPI emitter and scenario ladder (guided, challenge, unguided).** Any LMS or RTO can launch and track the game. Unguided results feed a manager skills-gap view. Build: cmi5 launch, "initialized" and "completed" statements to a test LRS, and a mode flag on the L2 card. Benefits: employers, RTOs. Brands: CARSI, RestoreAssist. First step: the mode flag with a local JSON log, then the emitter. Serves: G3, G6, G60, SP-01, SP-29. New spec: SP-41. Sources: https://aicc.github.io/CMI-5_Spec_Current/flows/cmi5-overview.html ; https://github.com/xapijs/cmi5 ; https://github.com/e-ucm/xasu ; https://www.knoxlabs.com/products/interplay-learning
- **OP-08. Verifiable credential ledger plus NRPG registry feed.** Signed Open Badges 3.0 with replay evidence. NRPG profiles show live verified training next to IICRC status. Build: one JSON-LD sample, a credential schema and a mock NRPG profile. CARSI credentials stay "not IICRC certification". Benefits: technicians, employers, insurers. Brands: CARSI, NRPG, Disaster Recovery. First step: the sample. Settle the NRPG legal name first (FD3). Serves: G6, G42, G45, G60, SP-25, SP-29. New spec: SP-42. Sources: https://www.1edtech.org/standards/open-badges ; https://standards.1edtech.org/open-badges/guides/standards/v3p0/impl ; https://disasterrecovery.com.au/about/nrpg-expertise ; https://iicrc.org/iicrcfaqs/
- **OP-09. Spaced retrieval loop with measured retention.** Day-2, week-1 and month-1 recall prompts keyed to L2 decisions, with published retention data. Build: a 3-question day-2 prompt logged against the original choice. Benefits: new handlers, employers, CEC applications. Brands: CARSI, RestoreAssist. First step: the day-2 prompt and one week of internal pilot data. Serves: G6, SP-29. New spec: SP-43. Sources: https://www.frontiersin.org/journals/education/articles/10.3389/feduc.2021.581216/full ; https://journals.sagepub.com/doi/full/10.3102/0034654320933544 ; https://doi.org/10.1186/s40594-024-00468-5
- **OP-10. Procedural AU house generator plus learner-built facility.** Seeded layouts of the five builds, so no two trainees see the same loss. Players design a training facility and export it. Build: a treemap and backbone-corridor generator whose room graph doubles as the water-migration and smoke graph. Add a minimal facility data file that L1 writes and L2 reads. Benefits: learners, aspiring RTOs. Brands: CARSI, NRPG, Disaster Recovery. First step: one house type, seeds 1-20. Serves: G33, G58, scenario library. New spec: SP-44. Sources: https://github.com/Ryan-M3/housify ; https://mpewsey.github.io/ManiaMap.Godot/md_pages_layout_generation_instructions.html ; https://www.accuserve.com/flood-house-training ; https://www.lever360.com/lv/rti/restoration-technical-institute

Later, not top 10:
- IICRC schools lab-extension (https://www.coach8.com.au/).
- CEC approval for logged game hours (https://iicrc.org/iicrcfaqs/).
- NZ pack (https://www.branz.co.nz/design-build/publications/household-energy-end-use-project-2-moisture-in-new-zealand-homes).
- Disaster Ready Fund community game (https://www.nema.gov.au/our-work/key-programs/disaster-ready-fund).
- Strata first hour of a leak (https://www.strataplus.com.au/wp-content/uploads/2025/04/Australasian_Strata_Insights_2024_Report.pdf).
- Biohazard pack (https://incleanmag.com.au/recognition-not-reinvention/).
- Godot 4.6 uplift (https://godotengine.org/releases/4.6/).
- Gaussian splats (https://godotengine.org/asset-library/asset/5076).

## 10. Scenario library (v0.2)

From the scenario-library council's DEV agent (workflow `wf_6ec7c8c4-998`, 20 October 2026). It verified four code facts
itself: `PIECES` in `claim_site.gd` is a hard-coded list of pieces (58, counted 20/10/2026; the council's figure of 62
was wrong); `tools/build_room_kit.py` takes no room list; `scenario.ts` holds `ZoneId` and `OptionId` as closed unions
and the fee as a constant; `claim_audit.gd` walks `PIECES` directly, and since commit a0cb06c also compares the built
house with its own independent inventory, `REQUIRED_PIECES`.

**Verdict.** Build a data-driven simulator: houses are parameter sets, scenarios are data files, the service computes
every outcome. Release one is water only on two or three house types, single-user, with every number tagged by source and
labelled "indicative" where it is not calibrated (D20, D26).

**House types.** Rank order is UNVERIFIED: ABS publishes no count by build type, and wall-material shares are 2008 data.

| Code | Type | Release |
|---|---|---|
| T1 | Slab-on-ground brick veneer or clad project home, c. 1990 to now | Release one |
| T2 | Post-war to 1980s brick veneer cottage, slab or subfloor; high asbestos probability to about 1990 | Release one |
| T3 | Raised timber "Queenslander" on stumps, c. 1880 to 1940s | If the SP-47 spike passes |
| T4 | Fibro cottage, c. 1940s to 1980s | Phase 2, if assets exist |
| T5 | Federation, Victorian or interwar double brick, terraces | Phase 2 or later |
| T6 | Low-rise strata (D23) | Phase 2 or later |

**Phase 1 water slate**, one distinct critical decision each, subject to the matrix (SP-49):
- W1 washing machine hose (built; the guided onboarding run).
- W3 kitchen flexi hose under cabinetry: remove cabinetry or dry in place.
- W9 dishwasher leak under timber flooring: dry the floor or replace it.
- W4 concealed wall pipe leak: cavity drying or removal, as category ages with time.

Mould (WM1 to WM10, M1 to M5) is design-only until D21. Fire, crime scene and biohazard are not scheduled.

**Phases.**
- Phase 0, no new content: SP-45, SP-46, SP-39, SP-47. Gate: the service check, the type check, the claim audit and the filmed run all pass with W1 played identically.
- Phase 1, first variation: SP-48, T1 and T2 as parameter sets, the slate above, levers (hours to response, occupant, hidden-damage reveal), SP-49, a pilot with about 10 experienced restorers and 10 novices.
- Phase 2: the rest of the water slate the matrix supports, T4 to T6 where assets allow, a single-user facility builder, mould if D21 says yes.

**Fidelity rules.** Psychrometrics is a real model with public formulas. Material drying is a tagged lookup with property
tests (more airflow cannot slow drying; wetter cannot dry sooner) until compared with real dry logs. Mould needs a named
published model before any mould scenario ships (SP-40). Hard safety rules are service code, each with a test that tries
the forbidden action and a control that goes red when the rule is removed.

**Facility builder.** A facility is a saved configuration (site, climate zone, season, house type, era, rooms from a
whitelist, occupants, loss source, hours before response, hazard overlays), validated by the service, which refuses
invalid combinations with a reason (D25).
