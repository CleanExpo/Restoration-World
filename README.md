# Restoration World

Run your own restoration business, walk into real Australian homes after a water loss, find the hidden damage and make
the right call. A 3D game built in Godot 4.7, with every job rule held by a separate service so the game shows only
what the rules decide.

**The game we are building:** [docs/PITCH.md](docs/PITCH.md).

Private staging build. Release to paying clients needs founder sign-off. Everything shown is fictional and marked
"simulation".

## Where it is now

Two playable levels. All pictures are rendered by the game itself.

### Level 1: your business and home base

You create a fictional business (Australian or New Zealand address only). The service sets the currency, time zone and
the five areas of your home base: office, dispatch, equipment bay, drying storage and vehicle area.

![Home base from the street](docs/media/l1-exterior.jpg)

| Office at eye height | Equipment bay at eye height |
|---|---|
| ![Office](docs/media/l1-office-eye.jpg) | ![Equipment bay](docs/media/l1-bay-eye.jpg) |

The overhead view the game opens on cuts the roof away so you can see every room and its label:

![Home base overhead](docs/media/l1-overhead.jpg)

### Level 2: the first claim, a burst washing-machine hose

A single-storey house with water in the laundry and the lounge. Each wet zone shows the service's readings. You choose
a drying plan on the decision card, and the house shows the consequence.

| Lounge at eye height | The house from the street |
|---|---|
| ![Lounge](docs/media/l2-lounge-eye.jpg) | ![Claim house](docs/media/l2-exterior.jpg) |

After the decision: the card shows the chosen plan and its consequence, and every zone reads dried. Left, the house
before the windows, roof and lawn were added; right, the house now.

![Decision and consequence](docs/media/l2-consequence.jpg)

### What changed most recently

| Date | Change |
|---|---|
| 20/10/2026 | Level 1 home base in the Level 2 look: white walls, windows, roof, lawn, furniture, three new camera views |
| 20/10/2026 | The HUD reads Capability and Industry Contribution from the player's own person record, not the business |
| 20/10/2026 | GitHub runs the client checks on every push (`.github/workflows/ci.yml`) |
| 20/10/2026 | Level 2 house: windows, ceiling, galvanised roof, lawn, roof cutaway, eye-level and street views |
| 20/10/2026 | Level 2 lounge furnished with free (CC0) Poly Haven models |
| 20/10/2026 | Afternoon HDRI sky and sun; white plaster walls, tiles and carpet |

## Run it

The game needs two parts: the world service (rules and state) and the Godot client (what you see).

1. Start the service from the `rw-service` checkout (`apps/web`):
   `node_modules/.bin/tsx src/lib/restoration-world/service/serve.ts --mode live --port 8787`
2. Start the client from this repository, with Godot 4.7.2:
   `godot --path client -- --rw-service=http://127.0.0.1:8787`

On the founder's machine, a page of recorded runs and frames is served at http://127.0.0.1:8766/ while its local
server is running. It is reachable only from that machine.

## Checks

- **On GitHub, every push:** the scene, claim-site, material and look audits with their planted controls, the gdUnit
  client tests, the kit check and the staff-framework check.
- **Locally, before a release:** `tools/phase4_check.py` (service tests, types, export, scripted runs, benchmark) and
  `tools/run_level.py client/harness/runs/l1-home-base.json` and `.../l2-claim.json` (filmed level runs).

## Where things are

| Path | What |
|---|---|
| `client/` | The Godot project: levels, UI, harness, tests |
| `client/levels/l1_home_base/`, `client/levels/l2_claim_site/` | The two levels |
| `client/assets/` | Room kit, equipment, materials, CC0 furniture and sky, each with a manifest |
| `tools/` | Checks, level runs, the export check and the Blender kit builders |
| `docs/` | Brief, plan, decision register, specs, checks and research |
| `receipts/` | Recorded evidence from earlier releases and reviews |
