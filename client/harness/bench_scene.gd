extends Node3D
## Fixed synthetic load for validating the benchmark itself (Phase 4). Level benchmarks will point
## --rw-bench-scene at the real level scene instead. Deterministic: no randomness, fixed layout.

const GRID := 40          # 40 x 40 = 1,600 boxes
const SPACING := 2.0


func _ready() -> void:
	var env := WorldEnvironment.new()
	env.environment = Environment.new()
	env.environment.background_mode = Environment.BG_COLOR
	env.environment.background_color = Color(0.55, 0.62, 0.7)
	add_child(env)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-50, 30, 0)
	sun.shadow_enabled = true
	add_child(sun)

	var mesh := BoxMesh.new()
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.7, 0.66, 0.6)
	mat.roughness = 0.8
	mesh.material = mat
	var multi := MultiMesh.new()
	multi.transform_format = MultiMesh.TRANSFORM_3D
	multi.mesh = mesh
	multi.instance_count = GRID * GRID
	for x in GRID:
		for z in GRID:
			var y := 0.5 + float((x * 7 + z * 13) % 5) * 0.4
			multi.set_instance_transform(x * GRID + z, Transform3D(Basis.IDENTITY.scaled(Vector3(1, y * 2.0, 1)), Vector3(x * SPACING, y, z * SPACING)))
	var mmi := MultiMeshInstance3D.new()
	mmi.multimesh = multi
	add_child(mmi)

	var cam := Camera3D.new()
	cam.position = Vector3(GRID * SPACING * 0.5, 30, GRID * SPACING * 1.25)
	cam.look_at_from_position(cam.position, Vector3(GRID * SPACING * 0.5, 0, GRID * SPACING * 0.5))
	add_child(cam)
	cam.make_current()


func _process(delta: float) -> void:
	rotate_y(delta * 0.05)
