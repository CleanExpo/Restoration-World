# Restoration World

Run your own restoration business, walk into real Australian homes after a water loss, find the hidden damage and make
the right call. A 3D game built in Godot 4.7, with every job rule held by a separate service so the game shows only
what the rules decide.

**The game we are building:** [docs/PITCH.md](docs/PITCH.md).

Private staging build. Release to paying clients needs founder sign-off. Everything shown is fictional and marked
"simulation".

## Where it is now

Two playable levels. All pictures are rendered by the game itself.

The game shows whatever the service holds, and every play action only sends the service's own command: a Start your
business form while there is no business, Take the job on the home base, the drying plan on the Level 2 decision
card, and Finish the job and return to base once the plan is chosen. Next view (or V) only steps the camera views
and sends nothing. The
scripted level runs (`tools/run_level.py`, see Checks below) play the same steps for the filmed checks.

### Level 1: your business and home base

A fictional business is created (Australian or New Zealand address only). The service sets the currency, time zone and
the five areas of the home base: office, dispatch, equipment bay, drying storage and vehicle area.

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

The wet surfaces are sized from the service's readings: standing water on the laundry tiles, a damp patch on the
lounge carpet, and a damp band with a tide line on the lounge wall. As the zones dry, the wet areas shrink.

| Standing water in the laundry | Carpet patch and wall tide line |
|---|---|
| ![Standing water on the laundry tiles](docs/media/l2-wet-laundry.jpg) | ![Damp carpet and wall tide line in the lounge](docs/media/l2-wet-lounge.jpg) |

The wall behind the laundry is hidden damage: it looks dry until you use the moisture meter (M). The meter goes on the
plaster, the damp band rises, and the meter reads WET until the service says the wall is dry. The meter shows no number,
because the service sends no reading.

![The moisture meter on the lounge wall](docs/media/l2-meter.jpg)

### Playing it

Each play action sends one command to the service, and the screen shows what the service returns. Next view (V)
and Use the meter (M) move the camera only and send nothing.

| Start your business | Take the job | Finish the job |
|---|---|---|
| ![Start your business form](docs/media/play-start-form.jpg) | ![Take the job on the home base](docs/media/play-take-job.jpg) | ![Finish the job after the decision](docs/media/play-finish.jpg) |

### What changed most recently

| Date | Change |
|---|---|
| 21/10/2026 | Moisture meter: Use the meter (M) finds the hidden damp in the lounge wall; the meter reads WET or DRY from the service |
| 21/10/2026 | Wet look: standing water, carpet patch and wall tide line, sized from the service's wet area and drying numbers |
| 21/10/2026 | Play controls: Start your business, Take the job, Finish the job and return to base, Next view (V) |
| 20/10/2026 | Level 1 home base in the Level 2 look: white walls, windows, roof, lawn, furniture, three new camera views |
| 20/10/2026 | The HUD reads Capability and Industry Contribution from the player's own person record, not the business |
| 20/10/2026 | A GitHub workflow set to run the client checks on every push (`.github/workflows/ci.yml`) |
| 20/10/2026 | Level 2 house: windows, ceiling, galvanised roof, lawn, roof cutaway, eye-level and street views |
| 20/10/2026 | Level 2 lounge furnished with free (CC0) Poly Haven models |
| 20/10/2026 | Afternoon HDRI sky and sun; white plaster walls, tiles and carpet |

## Run it

The game needs two parts: the world service (rules and state) and the Godot client (what you see). Started this way,
the client opens on the home base with the Start your business form, and you play from there.

1. Start the service from the `rw-service` checkout (`apps/web`):
   `node_modules/.bin/tsx src/lib/restoration-world/service/serve.ts --mode live --port 8787`
2. Start the client from this repository, with Godot 4.7.2:
   `godot --path client -- --rw-service=http://127.0.0.1:8787`

On the founder's machine, a page of recorded runs and frames is served at http://127.0.0.1:8766/ while its local
server is running. It is reachable only from that machine.

## Checks

- **On GitHub, set to run on every push:** the scene, claim-site, material, look and UI audits with their planted controls, the gdUnit
  client tests, the kit check and the staff-framework check.
- **Locally, before a release:** `tools/phase4_check.py` (service tests, types, export, scripted runs, benchmark) and
  the filmed level runs, each into its own folder:
  `tools/run_level.py client/harness/runs/l1-home-base.json --out receipts/L1` and
  `tools/run_level.py client/harness/runs/l2-claim.json --out receipts/L2` (without `--out`, a run writes to
  `receipts/L1`).

## Where things are

| Path | What |
|---|---|
| `client/` | The Godot project: levels, UI, harness, tests |
| `client/levels/l1_home_base/`, `client/levels/l2_claim_site/` | The two levels |
| `client/assets/` | Room kit, equipment, materials, CC0 furniture and sky, each with a manifest |
| `tools/` | Checks, level runs, the export check and the Blender kit builders |
| `docs/` | Brief, plan, decision register, specs, checks and research |
| `receipts/` | Recorded evidence from earlier releases and reviews |
