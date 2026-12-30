# Restoration World

Run your own restoration business, walk into real Australian homes after a water loss, find the hidden damage and make
the right call. A 3D game built in Godot 4.7, with every job rule held by a separate service so the game shows only
what the rules decide.

**The game we are building:** [docs/PITCH.md](docs/PITCH.md).

Private staging build. Release to paying clients needs founder sign-off. Everything shown is fictional and marked
"simulation".

## Where it is now

Three places to play: the Level 1 home base, the Level 2 claim house, and a job site that builds the house for a job
you start from the job board (the scenario catalogue on ten Australian house types). All pictures are rendered by the
game itself, all on 16/11/2026.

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

![The claim house with its decision card](docs/media/l2-claim-wide.jpg)

| Lounge at eye height | The house from the street |
|---|---|
| ![Lounge](docs/media/l2-lounge-eye.jpg) | ![Claim house](docs/media/l2-exterior.jpg) |

After the decision: the card shows the chosen plan and its consequence, and every zone reads dried.

![Decision and consequence](docs/media/l2-consequence.jpg)

The wet surfaces are sized from the service's readings: standing water on the laundry tiles, a damp patch on the
lounge carpet, and a damp band with a tide line on the lounge wall. As the zones dry, the wet areas shrink.

| Standing water in the laundry | The lounge with the roof cut away |
|---|---|
| ![Standing water on the laundry tiles](docs/media/l2-wet-laundry.jpg) | ![The lounge zones, the meter reading and the dry standard](docs/media/l2-wet-lounge.jpg) |

The wall behind the laundry is hidden damage: it looks dry until you use the moisture meter (M). The meter goes on the
plaster, the damp band rises, and the meter reads "over 10% above dry standard" until the service says the wall is
fully dried, then "within 10% of dry standard". A second meter on an unaffected wall marks the dry standard. The game
shows no meter number, because the service sends no reading.

![The moisture meter on the lounge wall](docs/media/l2-meter.jpg)

### The job board and the house library

On the home base, the job board lists the catalogue scenarios by group (water first). You pick a scenario, then one
of the house types that suit it (ten in all), and the board shows how that house is built: era, storeys, floor, walls
and roof. Start this job asks the service to start that job, and the game opens it at that house.

![The job board on the home base](docs/media/job-board.jpg)

Before you go in, you tick every safety stop the job needs and call them, then make the water call if the job needs
one. The service marks each call right or wrong. The job card then asks the questions that matter for that job and
house, and each answer comes back right or wrong with its source.

| T1 slab-on-ground brick veneer project home | T3 Queenslander on stumps | T4 fibro cottage |
|---|---|---|
| ![T1 house](docs/media/house-t1.jpg) | ![T3 house](docs/media/house-t3.jpg) | ![T4 house](docs/media/house-t4.jpg) |

| T7 Victorian terrace | T9 post-war weatherboard cottage | Debrief after a finished job |
|---|---|---|
| ![T7 house](docs/media/house-t7.jpg) | ![T9 house](docs/media/house-t9.jpg) | ![Debrief](docs/media/house-t3-debrief.jpg) |

### Playing it

Each play action sends one command to the service, and the screen shows what the service returns. Next view (V)
and Use the meter (M) move the camera only and send nothing.

| Start your business | Take the job | Finish the job |
|---|---|---|
| ![Start your business form](docs/media/play-start-form.jpg) | ![Take the job on the home base](docs/media/play-take-job.jpg) | ![Finish the job after the decision](docs/media/play-finish.jpg) |

### What changed most recently

| Date | Change |
|---|---|
| 18/12/2026 | Plain job status on the HUD and the claim card (On site, Plan chosen, Finished); the revision and the service's stage ids are off the screen (SP-02). The pictures above were rendered before this change |
| 15/11/2026 | ACTIVE.json is local state and no longer tracked in git (#15) |
| 15/11/2026 | Checks plant each test fault in a temporary copy, never in the real file (#14) |
| 15/11/2026 | Economy save kept on the device (#13) |
| 15/11/2026 | Tax engine, with the drying step and gear resolver it was built on (#12) |
| 15/11/2026 | check_l2_values compares the decided claim and A1 files as text (#10) |
| 15/11/2026 | One send gate per screen (#9) |
| 14/11/2026 | Mobile profile: a real LightmapGI light bake for the Level 1 home base (#8) |
| 14/11/2026 | Mobile render profile for iPhone and iPad, with a full-state live check (#7) |
| 14/11/2026 | Research: MuJoCo and DeepMind tools, and a homeowner test with Gemma 4 (#6) |
| 14/11/2026 | Research: the screens-first platform report and decision DR-006 (#5) |
| 13/11/2026 | Job board for the 49 catalogue scenarios, ten house types, and the finished burst-hose job (#4) |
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
