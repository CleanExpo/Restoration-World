# How the see-through house is built

House type T1 (`docs/STAFF_TRACK_FRAMEWORK.md`): slab-on-ground brick veneer project home, 12 x 10 m, hip roof at 22.5 degrees.
Built by `tools/see_through_house/build_house.py` and `fitout.py`. Every size below is what the builder draws.
The model is a drawing aid. It is not a design, a certificate or a compliance check, and no size here is shown to a player
as advice.

**Source marks.** A named source means the size was read there on 29 December 2026. **UNV** means normal trade practice as
drawn from general knowledge, with no source read yet. An Australian builder should check every UNV row before the model is
used to teach that detail.

Sources:
- **HP 5.6, 5.7**: ABCB Housing Provisions Standard 2022, parts 5.6 and 5.7 (masonry accessories, weatherproofing),
  https://ncc.abcb.gov.au/editions/ncc-2022/adopted/housing-provisions/5-masonry/
- **YH**: YourHome, Lightweight framing, https://www.yourhome.gov.au/materials/lightweight-framing
- **DN**: Draftsperson.net, notes on waffle pod slabs, https://blog.draftsperson.net
- **T1**: the house library entry for T1 in the Restoration World service.

## Ground and slab

| Part | Drawn | Source |
|---|---|---|
| Ground below floor level | 240 mm; 160 mm below the flashing | HP 5.7.4: 150 mm or more above ground |
| Paving below the flashing | 90 mm | HP 5.7.4: 75 mm or more above paving |
| Vapour film under the slab | continuous, thickness exaggerated to be visible | UNV |
| Waffle pods | 1090 x 1090 x 225 mm at 1200 mm centres | DN |
| Ribs / edge beam | 110 mm / 300 mm wide | DN |
| Slab over the pods | 85 mm | DN |
| Brick rebate | 172 mm deep, two courses | DN gives 150 mm for the first two courses; 172 mm is two 86 mm courses (UNV) |
| Mesh | SL72, 200 mm grid, near the top; 3 bars in each edge beam | DN; bar positions UNV |

## Outside walls, from outside to inside

| Part | Drawn | Source |
|---|---|---|
| Brick skin | 110 mm, 230 x 76 mm bricks, 10 mm joints, stretcher bond | T1; joints HP 5.6.4 |
| Brick overhang past the slab edge | 10 mm | HP 5.7.2: 15 mm or less |
| Cavity | 40 mm | HP 5.7.2: 25 to 75 mm |
| Cavity flashing | up the frame, across the cavity, out through the joint one course below floor level | HP 5.7.4 and 5.7.5; the exact fold is UNV |
| Weepholes | open upright joints, 1.2 m apart, in the course above the flashing | HP 5.7.5 |
| Brick ties | 450 mm along, 600 mm up | HP 5.6.5 |
| Wall wrap | continuous over the frame, cut round openings | T1; laps UNV |
| Wall frame | 90 x 35 mm pine studs at 450 mm, one row of noggings, one bottom plate, two top plates | YH |
| Bracing | a steel strap cross in the longest clear run of each outside wall | UNV; a real house has a bracing layout worked out for its site |
| Lintels over openings | 90 x 190 mm timber, no brick above: openings run up to the eave lining | UNV |
| Wall batts | cut to each bay between studs | T1; thickness UNV |
| Plasterboard | 10 mm, held 10 mm off the slab | UNV |
| Skirting and architrave | 67 mm architrave, 75 mm skirting | UNV |

## Ceiling and roof

| Part | Drawn | Source |
|---|---|---|
| Ceiling height | 2412 mm to the board | UNV |
| Ceiling board | 10 mm on steel channels at 450 mm | UNV |
| Cornice | cove | UNV |
| Ceiling batts | about 185 to 205 mm, between the trusses | UNV |
| Trusses | 90 x 35 mm chords, about 600 mm apart, steel nail plates; cut-off trusses, a doubled girder and jacks at each hip end | T1 gives trusses; layout UNV |
| Sarking | foil, over the trusses and under the battens, into the gutter | UNV |
| Tile battens | 38 x 25 mm, one to each course | UNV |
| Tiles | flat concrete, 300 mm cover, 22 mm thick, laid broken bond, each hung on a batten and lapped over the course below, black vented comb at the eave, bedded ridge and hip caps | T1 gives tile; profile UNV |
| Eaves | 450 mm, sheet lining, metal fascia, quad gutter, four downpipes | UNV |

## Wet rooms, pipes and wiring

| Part | Drawn | Source |
|---|---|---|
| Waterproofing | whole bathroom floor, walls to 1.8 m round the shower and 150 mm elsewhere | UNV |
| Water pipes | hot red and cold blue, over the ceiling and down inside the walls | colours chosen here to tell them apart; route UNV |
| Drains | 100 mm toilet drain and 50 mm wastes, under the slab, falling to the side of the house; one vent through the roof | UNV |
| Fans | bathroom and laundry, ducted to the eave | UNV |
| Cables | from the meter box over the ceiling and down the studs to each point | UNV |

## Floor plan

Three bedrooms (one set up as a study), bathroom, laundry, linen cupboard, hall, and one kitchen, dining and living room
round a corner. The plan is made here. It copies no builder's plan.
