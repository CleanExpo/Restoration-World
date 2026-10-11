# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand | project-owned | loads as Environment in headless Godot |

Totals: 8 meshes, 212 triangles (budget under 150,000 on screen).

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Not done yet: Poly Haven CC0 textures (each download needs founder OK, licence recorded per file), textures and materials on the meshes, equipment from "included free inference" (these props are procedural stand-ins).
