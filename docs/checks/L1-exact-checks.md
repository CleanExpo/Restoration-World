# L1 — Business profile and home base: exact checks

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
- Material audit (semantic) on every mesh in the home base. The scene audit allows no renderer other than MeshInstance3D and Label3D (a CSG shape, MultiMesh, particles, sprite or decal fails), so every mesh is every node that draws.
- Performance: record numbers only for L1; pass conditions apply from L22.
- Cross-vendor review of frames and code: no blocking finding.

## Prerequisites
- None. L1 is the first level.

## Blocked until
- Governance gates G1 (enforcer) and G2 (manifest ratified) are approved. See PLAN.md.
