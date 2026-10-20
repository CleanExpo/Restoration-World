# RESTORATION WORLD BLUEPRINT (design v0.1, draft for review)

Implements: Spec 03 sections 9.2, 9.14 (one world state, hub and instance). Source of truth for scope: BRIEF v1.4 and LEVEL_MANIFEST v0.5. Nothing here changes either.

## What it is
- A persistent restoration-industry game. The player runs a fictional restoration business and grows it through consequence, not spending.
- Owner first. Technician content is one claim (L2). Business Coaching, Staff pathways and NRPG onboarding are in scope. All data is fictional; one local test identity.

## One world state, many renderers (BRIEF architecture rule)
- Service: headless, deterministic, event-sourced (TypeScript, Unite-Group apps/web). It owns every rule, every value and every permission.
- Godot 4.7 client: draws the world, captures input, sends commands. It never computes an effect and never stores truth.
- Mission Control World tab and the non-game dashboard read the same state (L4 RUL-4, L7 ACC-7c).
- Command shape follows scenario.ts: command, expectedRevision, replay. A stale revision is rejected, never merged.

## Hub and instance (9.14)
- Hub: home base (L1). Always present, shows earned state.
- Instance: a claim site (L2). The player enters, acts, and returns to the hub with the change visible (ACC-2e).
- District map (L6): WORLD, REGION, NETWORK, BUSINESS breadcrumb. Decorative regions with no operational data are flagged (NEG-6).

## Four separate values
- Reputation, Business Credits, Capability, Industry Contribution. Never combined into one number (NEG-4b).
- Simulated values always carry the label "simulation" and a provenance tag: verified, self-declared, simulated, inferred (ACC-4a, NEG-7).

## Evidence ladder
- LEARNED, REMEMBERED, SIMULATED, DEMONSTRATED, VERIFIED. Detail in PROGRESSION_EVIDENCE_MODEL.md.
- The word "certified" is never used against a person.

## Region and presentation
- Australian and New Zealand addresses, AUD, local time (Australia/Brisbane for the test business).
- Visual language and the seven art quality-bar points are checked at L21 and per screen in L18/L19.
- Budget: under 150,000 triangles on screen, under 2 GB textures resident.

## Out of scope (approved deferrals, decision 5)
- External training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
## Not yet approved (GAP rows, shown in the manifest crosswalk)
- Referral and plumbing partner; returning professional; work placement and career entry; disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
