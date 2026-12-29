# How the see-through house is built

House type T1 (`docs/STAFF_TRACK_FRAMEWORK.md`): slab-on-ground brick veneer project home, 12 x 10 m, hip roof at 22.5 degrees.
Built by `tools/see_through_house/build_house.py` and `fitout.py`. Every size below is what the builder draws.
The model is a drawing aid. It is not a design, a certificate or a compliance check, and no size here is shown to a player
as advice.

**Source marks.** A named source means the size was read there on 29 December 2026. **UNV** means normal trade practice as
drawn from general knowledge, with no source read yet. An Australian builder should check every UNV row before the model is
used to teach that detail.

Sources:
- **HP 3.3, 4.2, 5.6, 5.7**: ABCB Housing Provisions Standard 2022, parts 3.3 (drainage), 4.2 (slabs), 5.6 and 5.7 (masonry accessories, weatherproofing),
  https://ncc.abcb.gov.au/editions/ncc-2022/adopted/housing-provisions/ (sections 3-site-preparation, 4-footings-and-slabs, 5-masonry)
- **YH**: YourHome, Lightweight framing, https://www.yourhome.gov.au/materials/lightweight-framing
- **DN**: Draftsperson.net, notes on waffle pod slabs, https://blog.draftsperson.net
- **T1**: the house library entry for T1 in the Restoration World service.

## Ground and slab

| Part | Drawn | Source |
|---|---|---|
| Ground below floor level | 240 mm; 160 mm below the flashing | HP 5.7.4: 150 mm or more above ground |
| Paving below the flashing | 90 mm | HP 5.7.4: 75 mm or more above paving that slopes away. The paving is drawn flat, so this row does not show compliance |
| Slab above the ground | 240 mm | HP 3.3.3: 150 mm or more |
| Vapour film under the slab | continuous, turned up the edge beam to ground level, thickness exaggerated to be visible | HP 4.2.8 |
| Waffle pods | 1090 x 1090 x 225 mm at 1200 mm centres | DN |
| Ribs / edge beam | 110 mm / 350 mm wide, leaving 210 mm of concrete behind the brick rebate | ribs DN; the width behind the rebate UNV |
| Slab over the pods | 85 mm | DN |
| Brick rebate | 172 mm deep, two courses | two 86 mm courses (UNV) |
| Mesh | SL72, 200 mm grid, near the top; 3 bars in each edge beam, one bar in each rib | DN; bar positions UNV |

## Outside walls, from outside to inside

| Part | Drawn | Source |
|---|---|---|
| Brick skin | 110 mm, 230 x 76 mm bricks, 10 mm joints, stretcher bond | T1; joints HP 5.6.4 |
| Brick overhang past the slab edge | 10 mm | HP 5.7.2: 15 mm or less |
| Cavity | 40 mm | HP 5.7.2: 25 to 75 mm |
| Cavity flashing | up the frame, falling 20 mm across the cavity, out through the brick, under the doors as well, through the joint one course below floor level | HP 5.7.4 and 5.7.5; the exact fold is UNV |
| Sill flashing | under the sill bricks, across the cavity, up the frame behind the wrap, 150 mm past the opening each side | HP 5.7.4 |
| Head flashing | none: the eave shelters the heads and there is no brick above them | HP 5.7.4 |
| Movement joints | 10 mm sealed upright joints, 5 m apart at most, within 1.2 m of openings | HP 5.6.8 |
| Weepholes | open upright joints through the brick, 1.2 m apart, in the course above the flashing | HP 5.7.5 |
| Brick ties | bedded in the mortar at every stud line, 516 mm up, in the first two courses above floor level, beside openings and below sills | HP 5.6.5: 450 mm along and 600 mm up at most |
| Wall wrap | continuous over the frame, cut round openings, lapped over the flashings so water sheds outward | T1; lap order from the wrap makers' guides, UNV |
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
| Bathroom floor | drawn flat | A simplification. A real floor falls to its waste (UNV) |
| Hot water unit | storage unit on its own slab outside the laundry | UNV |
| Waterproofing | whole bathroom floor, walls to 1.8 m round the shower and 150 mm elsewhere | UNV |
| Water pipes | hot red and cold blue, over the ceiling and down inside the walls | colours chosen here to tell them apart; route UNV |
| Drains | 100 mm toilet and kitchen drains at 1:60 or steeper, 50 mm wastes, a trap at each sink, all under the slab and falling to the side of the house; one vent through the roof; an overflow relief gully outside | UNV |
| Fans | bathroom and laundry, ducted to the eave | UNV |
| Cables | from the meter box over the ceiling and down the studs to each point; one run from light to light; one smoke alarm in the hall | UNV |

## Floor plan

Three bedrooms (one set up as a study), bathroom, laundry, linen cupboard, hall, and one kitchen, dining and living room
round a corner. The plan is made here. It copies no builder's plan.

## Left out, on purpose

The model does not show termite management, roof tie-down, a site-specific bracing layout, eave framing, falls in the
bathroom floor or the fall of the ground away from the house (HP 3.3.3 asks for 50 mm over the first metre). A trainer using
it should say so.

## The words on the screen

The "dry it, open it or take it out" lines in the viewer are general trade teaching written for this project, with no
figures. They are not taken from any standard, and **a qualified restorer has still to check them**. The asbestos and ceiling safety lines
follow the Asbestos and Silica Safety and Eradication Agency (https://www.asbestossafety.gov.au/diy-renovators) and the
Victorian Building and Plumbing Commission (https://www.bpc.vic.gov.au/resource-hub/safety-guides/storm-and-flood-information).
