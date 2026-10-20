# Realism, growth and expansion plan (draft v0.1, 11 October 2026)

Founder ask (goal set in session 5): growth, expansion, and graphic updates toward realism, so the game becomes
something people want to play and make part of their learning journey.

This is a plan, not a build. It changes no level, no rule and no asset. Everything below stays inside the BRIEF:
one world state, many renderers (the service owns every rule); fictional data; included free inference only,
no spend, no metered or rented compute (decision 13); under 150,000 triangles on screen and 2 GB of textures
resident; levels only as the manifest defines them. Where a step needs a founder decision it is marked D-n.

## Where we are (facts from the receipts)

- L1 is built and filmed: a textured concrete and beige-wall home base, five labelled areas, seven equipment
  props, HUD with six nav items and four stats, owner camera tilt-and-zoom. Scene budget used: 1,032 of
  150,000 triangles. Frame rate on this PC at 1080p: 144.9 fps average, 0 stalls (record-only).
- Review round 1 returned BLOCKED on checker gaps, not on look. Round 2 is running on eb1b569.
- The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (first thought inside-out; R2 measured it and its faces point outward, so the dark look came from the pre-R1 lighting).
  No vehicle mesh. No sky, no shadows from a real sky, flat ambient light. This is why the game reads as a
  diagram, not a place.

## What "realism" means here, in plain words

A frame should look like a photo of a real Queensland restoration yard on a weekday: sunlight with soft
shadows, a sky, worn concrete, equipment with real proportions and labels, a van, dust in the air, and a HUD
that looks like a business tool. Players should recognise the equipment from their own job.

Three things make that happen, in order of effect per hour of work:

1. Light and sky (biggest change, lowest cost). Today: flat colour background, constant ambient. Godot 4.7
   can do, for free, with no new assets: a sun with soft shadows, sky-based ambient light from an HDRI, screen
   space ambient occlusion (corners get dark), SDFGI (light bounces off the walls), glow, a filmic tone map,
   and a touch of fog. One Poly Haven HDRI sky (CC0, same licence as our textures) gives real reflections and
   sky light. Expected result: the same L1 scene looks like a photo instead of a drawing.
2. Real props (medium cost, biggest recognition win). Replace the box stand-ins with CC0 models (Poly Haven
   has 3D models under the same CC0 terms as its textures) and Blender-built equipment to real dimensions,
   then add decals and labels (brand-free). A van for the vehicle area. Worn-edge and dirt layers on the kit.
3. Detail and life (ongoing). Signage, pallets, hoses, cables, a whiteboard with the day's jobs from the
   service state, moisture-map boards, weather from the service's time zone (rain in Brisbane at 3 pm).
   Every visible fact must come from the service, so each of these is a renderer of state, never a rule.

## The free path (no decision needed, no spend)

| Step | What changes | Evidence that it worked |
|---|---|---|
| R1 Lighting pass on L1 | New Environment: HDRI sky (Poly Haven, CC0), sun shadows, SSAO, SDFGI, filmic tone map, light fog; camera exposure | Same filmed run; checkpoint PNGs re-filmed; benchmark stays over PRF-22 (60 fps avg, 45 fps 1 percent low) |
| R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier (R2 measured it: it was not inside-out; its dark look came from the pre-R1 lighting) | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
| R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
| R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |
| R5 Yard and van | A van at the real size of its class (Toyota HiAce SLWB van) in the vehicle area, built in tools/build_equipment.py; a concrete apron of floor kit around the building so views end at a yard | check_kit and scene audit pass; tools/check_r5.py (van and apron placed); photo frames in receipts/R5 |

## Steps that need a founder decision

- D1 Poly Haven 3D models as an approved source. BRIEF lists Poly Haven for textures and skies only.
  Recommendation: approve, same CC0 licence, logged per file like the textures.
- D2 The seven art quality-bar points. The manifest and blueprint cite them for L18, L19 and L21, but no
  document in this repo lists them. They must be written down before any art is judged. Recommendation:
  draft them from Spec 03 next session and ratify as a manifest wording change (no level change).
- D3 Included free inference for props. Decision 13 allows it; this repo denies the generation MCP servers
  (artlist, higgsfield, minimax) in its settings, so any generated prop would be made outside this repo and
  imported with its licence logged. Recommendation: Blender and CC0 first; generation only for things
  Blender cannot do cheaply (fabric, cluttered shelves), each logged with provider terms.
- D4 Anything paid stays banned (stop condition 1). No decision needed unless the founder wants to change it.

## Growth and expansion: what to build next, in manifest order

The manifest is ratified; growth means finishing Tier A (the owner slice, L1 to L8) so there is a game loop
to play, then the levels that make the world bigger.

1. L2 Technician claim (prerequisite L1). The first job: a water-loss site, moisture zones on film, a
   decision card with four options, consequences from the service, return to home base with the change
   visible. This is the moment the game becomes a game.
2. L3 Workforce and recruitment, L4 baseline and first resource decision, L5 claim management.
3. L6 Regional map, Queensland: zoom from Australia to Queensland, claims as markers from service state.
   This is the expansion level: it makes the world feel bigger than one yard.
4. L8 Business coaching session: the first-session loop (business confirmed, warehouse seen, person invited,
   baseline seen, one decision, growth effect, next step) in one sitting, no registration wall.
5. L14 Growth, finances, succession and branches; L15 Equipment and supplier bay: the business grows on
   screen (second branch, bigger bay).
6. L21 Art direction pass and L22 Performance: the formal realism gate. R1 to R4 above are done early so
   L21 is a check, not a rebuild.

Learning journey: every level already maps to Spec 03 pathways (PLAYER_PATHWAY_MAP.md). Realism serves it
by making the simulated workplace recognisable; the evidence ladder (LEARNED to VERIFIED) and the rule that
simulation never creates professional status do not change.

## Order of work, next sessions

1. Finish L1: round 2 verdict, receipts, HANDOFF. (In progress.)
2. R1 lighting pass on L1 as its own commit with the full gate, verify and review (it changes tracked
   code, so it binds a new review). Record frame rate before and after.
3. Write L2 exact checks (docs/checks/L2-exact-checks.md) and show them before building, per the manifest
   rule. Build L2.
4. R2 equipment at real scale alongside L2 (the claim site needs the same equipment).
5. D2 quality-bar points drafted for ratification.

## Risks

- R-a Realism features cost frame time. SDFGI and SSAO are the expensive ones; PRF-22 (60 fps average,
  45 fps 1 percent low at 1080p medium) is the limit, measured by the existing benchmark, record-only until
  L22. Mitigation: presets (L22) and measure after every pass.
- R-b Look drifts from the rule "nothing shown that the service does not hold". Mitigation: decorative
  detail is allowed; any number, name, state or weather must come from state (NEG-6 already flags a
  decorative region with no operational data).
- R-c Asset provenance. Every file logged in ASSET_LOG with source and licence, md5 against the publisher
  where one exists (the texture check already does this).
