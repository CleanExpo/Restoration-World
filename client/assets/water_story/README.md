# Moving water: assets and licence log

Everything here was made for this project. Nothing was downloaded and nothing cost money.

| Asset | Made by | Licence |
|---|---|---|
| hose_map.tres, hose_map.json | tools/water_story/make_hose_map.py | project-owned |
| film, soak, spray, run and hose .gdshader, water_story.gdshaderinc | written by hand | project-owned |

What it is: one burst flexi hose under the kitchen sink, drawn on the see-through house.
The map says when the water reaches each spot of floor. Every picture is worked out from
one story value from 0 to 1, so the learner can wind it back.

**Illustrative.** The path, its order and its speed do not come from the rules service. The
service only knows how wet three places in one job are. The screen always says so and shows
no number. When the service computes a tested water path, it replaces hose_map.tres.

Chosen to teach, not measured: how fast and how high boards draw water up, how deep the slab takes it, and that the
washable paint in the kitchen shows no damp line while the flat paint in the study does.

Known gaps: the space under the kitchen cabinets is solid in the house model, so water trapped there cannot be shown yet.
No frame rate has been measured on a real phone or graphics card. The wet floor's mirror draws part of the house a second
time, for two frames each time the view comes to rest.

Needs the see-through house (pull request 22). Merge that first. Without it the screen
opens and says the house is missing.

Rebuild the map: `python3 tools/water_story/make_hose_map.py` (needs numpy and scipy).
Check: `godot --headless --path client --script res://harness/water_story_audit.gd -- --control`
