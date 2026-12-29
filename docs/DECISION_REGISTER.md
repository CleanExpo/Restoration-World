# DECISION REGISTER — Restoration World

Founder-intent conflicts and how each was handled (BRIEF stop condition 5). A conflict stops only the affected unit.

## DR-001 — Onboarding module count: 21 vs 24
- Source A: Linear "Project $3B Spec 03", section 9.5, Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING".
- Source B: founder stated 24, attributed to the Founder Master Intent v1.2. Not verified against the Founder Master document in this repo.
- Source order: Spec 03 says the Founder Master wins on conflict. Because the Founder Master figure is unverified, there is no verified conflict to apply.
- Founder answer (grill, recorded in GOVERNANCE.md): build to 21 per Spec 03.
- Applied: LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21).
- Status: APPLIED and RATIFIED by the founder (manifest v0.5, 11 October 2026). Reopen only if the Founder Master is checked and says 24; then a new manifest version re-scopes L19.

## DR-002 — All four brands approved: CARSI, RestoreAssist, Disaster Recovery, NRPG
- Source: founder message, 20 October 2026: "yes, all four brands are approved". Context: the founder said the product represents CARSI, RestoreAssist, Disaster Recovery and NRPG, and asked for a first-time claims-handler walkthrough of the whole product.
- Before: BRIEF decision 11 scoped the game to Business Coaching, the Staff pathways and NRPG onboarding. LEVEL_MANIFEST v0.5 and the blueprint listed the CARSI Campus and Disaster Recovery districts as GAP, not approved; RestoreAssist was not named.
- Now approved scope:
  - 9.3B CARSI Campus district (was GAP, CARSI-owned).
  - 9.3C NRPG Headquarters district beyond eligibility: membership, mentoring, forums (was partial).
  - 9.3D Disaster Recovery centre (was GAP).
  - RestoreAssist job and claim workflows, for the admin and claims-handler track.
- Not changed by this entry: the level manifest, the blueprint and the BRIEF. They are re-versioned when the new goals and specs are written, and the new manifest version goes to the founder for ratification as before.
- Status: APPROVED by the founder, 20 October 2026.

## DR-003 — Audience: anybody wanting to learn restoration and building science
- Source: founder message, 20 October 2026, answering Q1: "Any body wanting to learn about Restoration, Building Science, etc". Same review: "we dont work for the insurance carriers. We are our own business ... We work for the benifit of the business, the client, and within the guidelines and laws of the land."
- Before: framework v0.2 D31 recommended insurers and their claims contractors as the lead buyer; OP-03 was pitched as white-label for insurers.
- Now: the audience is anybody wanting to learn restoration and building science. Insurers are a party to a job, not a buyer target and never the trainee's employer (framework principle P1).
- Status: APPROVED by the founder, 20 October 2026.

## DR-004 — Person and business stats
- Source: founder message, 20 October 2026, answering Q2: "Follow your recommendations". Same review: the player builds towards a qualified tradesperson and, if they leave one business, continues with their current position wherever they go.
- Now: Capability, Industry Contribution, credentials and a personal reputation belong to the person; Business Credits and the business's reputation belong to the business (framework principle P2, spec SP-50). When decided, all four stats sat in the service's business record (`world.schema.json` Business.stats), so SP-50 changes the schema. Since SP-50a (20 Oct 2026) the HUD reads Capability and Industry Contribution from the person record (`client/ui/hud.gd`).
- Status: APPROVED by the founder, 20 October 2026.

## DR-005 — Open sources, referenced in the backend
- Source: founder message, 20 October 2026, answering Q3 (paid Australian Standards such as AS/NZS 3000 and AS 3740): "You need to find solutions, univercity and open source projects available for you to scrape and put together. Just make sure you are backend referenceing them".
- Now: building science comes from university, government and open-source material whose licence allows use. Every value carries a backend reference: a source row in the service with title, publisher, URL, licence, retrieved date and exact location (framework principle P4, spec SP-53). Material is gathered only within its licence and the source's terms of use. No paid standard is bought or copied without a new founder decision.
- Status: APPROVED by the founder, 20 October 2026.

## DR-006 — Platform and price: keep the iPhone and iPad pitch
- Source: founder message, 13 November 2026, answering "Should Restoration World lead with organisation seats on desktop and tablet?": "Keep iPhone pitch".
- Before: the research report of 13 November 2026 (`docs/research/2026-11-13-screens-first-platform-research.md`) recommended desktop and tablet first, phone after, with seats sold directly to organisations as the lead sales model.
- Now: the pitch line stays: Restoration World is coming to the App Store for iPhone and iPad, as one subscription at $29 per user per month (`docs/PITCH.md` on branch `rw/m1-reframe`, commit f34a3eb, not yet merged). Consequences taken from the report, not decided by the founder: a subscription sold inside the iPhone or iPad app uses Apple in-app purchase; Apple keeps 15% under its Small Business Program, otherwise 30% in a subscriber's first year and 15% after. The iPhone and iPad builds need a Godot Mobile renderer profile, which does not exist yet.
- Still open: whether seats are also sold directly to organisations; whether crime scene, trauma and drug-lab content sits in the main app, given its age rating.
- Status: APPROVED by the founder, 13 November 2026.

## DR-007 — The look: realistic architectural visualisation
- Source: founder message, 29 December 2026: "The look: realistic architectural visualisation, with real materials, real light and true-to-build construction. This replaces the 'not unnecessarily photorealistic' direction quoted in ART-QUALITY-BAR.md."
- Before: Spec 03 section 9.3, as quoted in `docs/checks/ART-QUALITY-BAR.md`, asked for "stylised-realistic industrial restoration, not childish/cartoon and not unnecessarily photorealistic".
- Now: realistic architectural visualisation. ART-QUALITY-BAR.md itself is not edited by this entry; where its direction line differs, this entry wins.
- Status: APPROVED by the founder, 29 December 2026.

## DR-008 — Priority: the see-through house comes first
- Source: founder message, 29 December 2026: "the see-through house comes first. Label wording, the glossary and Level 4 wait."
- Now: work on label wording, the glossary and Level 4 is paused until the founder says otherwise.
- Status: APPROVED by the founder, 29 December 2026.

## DR-009 — Rented GPU time for art work only, capped at A$50 a month
- Source: founder message, 29 December 2026: "rented GPU time on my RunPod account is allowed for art work only (making, rendering and baking assets), capped at A$50 a month in total, used only when it saves real time, every pod shut down after its batch, every use logged with its cost. All other spending needs my yes first."
- Before: BRIEF decision 13 and stop condition 1 banned metered and rented compute.
- Now: that ban is lifted for this one use, inside this cap. It stands for everything else.
- Use so far: none (A$0).
- Status: APPROVED by the founder, 29 December 2026.
