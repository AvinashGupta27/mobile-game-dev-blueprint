extends RefCounted
class_name WorldBuilder

static func build(parent: Node3D) -> void:
	var builder := WorldBuilder.new()
	builder._build_environment(parent)
	builder._build_world(parent)

func _build_environment(parent: Node3D) -> void:
	var world_environment := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.37, 0.53, 0.61)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.72, 0.78, 0.8)
	environment.ambient_light_energy = 0.65
	world_environment.environment = environment
	parent.add_child(world_environment)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48.0, -32.0, 0.0)
	sun.light_energy = 1.05
	sun.shadow_enabled = true
	parent.add_child(sun)

func _build_world(parent: Node3D) -> void:
	var ground_body := StaticBody3D.new()
	ground_body.name = "Ground"
	var ground_mesh := BoxMesh.new()
	ground_mesh.size = Vector3(36.0, 0.6, 36.0)
	var ground_visual := MeshInstance3D.new()
	ground_visual.mesh = ground_mesh
	ground_visual.position = Vector3(0.0, -0.3, 0.0)
	ground_visual.material_override = _make_material(Color(0.24, 0.31, 0.25))
	ground_body.add_child(ground_visual)
	var ground_shape := CollisionShape3D.new()
	var ground_collision := BoxShape3D.new()
	ground_collision.size = ground_mesh.size
	ground_shape.shape = ground_collision
	ground_shape.position = Vector3(0.0, -0.3, 0.0)
	ground_body.add_child(ground_shape)
	parent.add_child(ground_body)

	_add_box_visual(parent, "ForestPath", Vector3(3.2, 0.025, 25.0), Vector3(0.0, 0.015, -2.0), Color(0.46, 0.39, 0.29))
	_add_box_visual(parent, "River", Vector3(2.2, 0.025, 22.0), Vector3(-12.0, 0.02, 0.0), Color(0.16, 0.42, 0.53))
	_build_torii_gate(parent, Vector3(7.0, 0.0, -7.2))

	var tree_positions: Array[Vector3] = [
		Vector3(-7.0, 0.0, -10.0), Vector3(-8.5, 0.0, -2.0),
		Vector3(-7.5, 0.0, 8.0), Vector3(8.5, 0.0, 7.0),
		Vector3(12.0, 0.0, 1.0), Vector3(13.0, 0.0, -9.0),
		Vector3(-13.5, 0.0, -12.0), Vector3(2.0, 0.0, -14.0)
	]
	for tree_position in tree_positions:
		_build_tree(parent, tree_position)

func _build_torii_gate(parent: Node3D, origin: Vector3) -> void:
	_add_box_obstacle(parent, "ToriiPillarLeft", Vector3(0.32, 3.0, 0.32), origin + Vector3(-1.35, 1.5, 0.0), Color(0.62, 0.17, 0.12))
	_add_box_obstacle(parent, "ToriiPillarRight", Vector3(0.32, 3.0, 0.32), origin + Vector3(1.35, 1.5, 0.0), Color(0.62, 0.17, 0.12))
	_add_box_obstacle(parent, "ToriiCrossbeam", Vector3(3.8, 0.32, 0.48), origin + Vector3(0.0, 2.85, 0.0), Color(0.48, 0.12, 0.1))
	_add_box_obstacle(parent, "ToriiLowerBeam", Vector3(3.2, 0.18, 0.24), origin + Vector3(0.0, 2.25, 0.0), Color(0.58, 0.16, 0.12))

func _build_tree(parent: Node3D, origin: Vector3) -> void:
	var trunk_body := StaticBody3D.new()
	trunk_body.name = "TreeTrunkObstacle"
	trunk_body.position = origin
	var trunk := MeshInstance3D.new()
	var trunk_mesh := CylinderMesh.new()
	trunk_mesh.top_radius = 0.16
	trunk_mesh.bottom_radius = 0.24
	trunk_mesh.height = 1.8
	trunk.mesh = trunk_mesh
	trunk.position = Vector3(0.0, 0.9, 0.0)
	trunk.material_override = _make_material(Color(0.29, 0.2, 0.14))
	trunk_body.add_child(trunk)
	var trunk_collision := CollisionShape3D.new()
	var cylinder_shape := CylinderShape3D.new()
	cylinder_shape.radius = 0.24
	cylinder_shape.height = 1.8
	trunk_collision.shape = cylinder_shape
	trunk_collision.position = Vector3(0.0, 0.9, 0.0)
	trunk_body.add_child(trunk_collision)
	parent.add_child(trunk_body)

	var crown := MeshInstance3D.new()
	var crown_mesh := PrismMesh.new()
	crown_mesh.size = Vector3(2.2, 2.6, 2.2)
	crown.mesh = crown_mesh
	crown.position = origin + Vector3(0.0, 2.55, 0.0)
	crown.material_override = _make_material(Color(0.13, 0.29, 0.22))
	parent.add_child(crown)

func _add_box_visual(parent: Node3D, node_name: String, size: Vector3, position: Vector3, color: Color) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	var visual := MeshInstance3D.new()
	visual.name = node_name
	visual.mesh = mesh
	visual.position = position
	visual.material_override = _make_material(color)
	parent.add_child(visual)

func _add_box_obstacle(parent: Node3D, node_name: String, size: Vector3, position: Vector3, color: Color) -> void:
	var body := StaticBody3D.new()
	body.name = node_name
	body.position = position

	var mesh := BoxMesh.new()
	mesh.size = size
	var visual := MeshInstance3D.new()
	visual.mesh = mesh
	visual.material_override = _make_material(color)
	body.add_child(visual)

	var collision := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = size
	collision.shape = shape
	body.add_child(collision)
	parent.add_child(body)

func _make_material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.92
	return material
