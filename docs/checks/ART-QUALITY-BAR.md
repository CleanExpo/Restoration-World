# Art quality bar: the seven points (DRAFT, not ratified)

Drafted 12 October 2026 for founder decision D2 (docs/REALISM-GROWTH-PLAN.md). LEVEL_MANIFEST.md (ACC-18c, ACC-21)
and RESTORATION_WORLD_BLUEPRINT.md line 30 cite "seven art quality-bar points", but no document in this repo lists them.
Nothing in this file binds a level until the founder ratifies it as a manifest wording change (no level change).

## Source, and what is inferred

- Source: Linear "Project $3B Spec 03", section 9.3, "Visual language" (read 12 October 2026, document updated
  25 September 2026). It lists exactly seven design goals under a direction of "stylised-realistic industrial
  restoration, not childish/cartoon and not unnecessarily photorealistic".
- Inference, not confirmed: the seven quality-bar points are these seven design goals. The blueprint names the visual
  language and the seven points together, and the blueprint implements section 9.3. No document states the mapping.
  The founder confirms or replaces it.

## Founder attention: realism versus the spec's direction

The current goal asks for "graphic updates to realism". Spec 03 asks for stylised-realistic, "not unnecessarily
photorealistic", and efficient on ordinary hardware. This draft reads the two as compatible: real-scale equipment,
real materials and real light, without chasing photographs. If the founder wants photoreal, point 6 and the
direction line change, and that is a Spec 03 change.

## The seven points, each with a test on the reviewer's frames

Each point is judged on the filmed checkpoint frames of a level (receipts/<level>/checkpoints/*.png) by the
cross-vendor reviewer, who did not build the level. A point passes only with a named frame and a named reason.

1. Readable at a glance. Test: a reviewer names every area, label, HUD value and piece of equipment in each frame
   without zooming; nothing needed is clipped or lost in shadow. Fails on a cropped label or a prop lost against the floor.
2. Professional enough for adults and business owners. Test: no cartoon proportions, toy colours or mascot styling;
   text and HUD read as a work tool. Fails on placeholder primitives in a finished frame.
3. Visually dramatic during catastrophe and claim events. Test (claim and event levels only): the frame shows the event
   through light, weather or water state that the service holds (storm, flood extent). Fails on a claim frame that
   looks like a calm day. Not applicable to the home base.
4. Warm and aspirational as the business develops. Test: a later business stage looks better than an earlier one, and
   each visible upgrade maps to a service state (Spec 03: upgrades are not merely cosmetic). Fails on an upgrade with no
   state behind it.
5. Accurate enough to teach equipment, hazards, room relationships and workflow. Test: equipment is at real scale and
   recognisable by type; hazards and room layout match the scenario. Fails on wrong-scale or unrecognisable equipment.
6. Efficient enough for ordinary desktop and mobile hardware. Test: the level's benchmark on the exported player meets
   PRF-22 (60 fps average, 45 fps 1 percent low at 1080p medium). Record-only before L22, binding from L22.
7. Scalable to full spatial and XR presentation. Test: rules stay in the service and the scene only renders (ONE WORLD
   STATE, MANY RENDERERS); assets are real-scale, metric and reusable. Fails on a rule or number held only in the client.

## Where the home base stands after R1 (from receipts/R1/round2-codex.md, not a ratified judgement)

- Point 1: partly. Labels and HUD readable; drying storage and dispatch are cropped in the close views.
- Point 2: not yet. Primitive equipment and empty rooms still read as a diagram.
- Point 5: not yet. Equipment is not at real scale (plan step R2).
- Point 6: meets the numbers, record-only (104.6 fps average, 92.5 fps 1 percent low).
- Points 3, 4, 7: 3 does not apply to the home base; 4 needs a second business stage; 7 holds by the L1 design.
