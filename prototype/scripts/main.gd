extends Node3D

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const GUARD_SCENE: PackedScene = preload("res://scenes/guard.tscn")
const TOUCH_CONTROLS_SCRIPT: Script = preload("res://scripts/touch_controls.gd")

var player: PlayerController
var guard: GuardAI
var status_label: Label
var mission_label: Label
var health_label: Label
var objective_position: Vector3 = Vector3(7.0, 0.0, -9.0)
var objective_complete: bool = false

func _ready() -> void:
	InputSetup.configure()
	_build_environment()
	_build_world()
	_spawn_player()
	_spawn_guard()
	_build_objective()
	_build_hud()
	_build_touch_controls()
	_update_hud()

func _build_environment() -> void:
	var world_environment := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = Color(0.37, 0.53, 0.61)
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.72, 0.78, 0.8)
	environment.ambient_light_energy = 0.65
	world_environment.environment = environment
	add_child(world_environment)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-48.0, -32.0, 0.0)
	sun.light_energy = 1.05
	sun.shadow_enabled = true
	add_child(sun)

func _build_world() -> void:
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
	add_child(ground_body)

	_add_box_visual("ForestPath", Vector3(3.2, 0.025, 25.0), Vector3(0.0, 0.015, -2.0), Color(0.46, 0.39, 0.29))
	_add_box_visual("River", Vector3(2.2, 0.025, 22.0), Vector3(-12.0, 0.02, 0.0), Color(0.16, 0.42, 0.53))
	_build_torii_gate(Vector3(7.0, 0.0, -7.2))

	var tree_positions: Array[Vector3] = [
		Vector3(-7.0, 0.0, -10.0), Vector3(-8.5, 0.0, -2.0),
		Vector3(-7.5, 0.0, 8.0), Vector3(8.5, 0.0, 7.0),
		Vector3(12.0, 0.0, 1.0), Vector3(13.0, 0.0, -9.0),
		Vector3(-13.5, 0.0, -12.0), Vector3(2.0, 0.0, -14.0)
	]
	for tree_position in tree_positions:
		_build_tree(tree_position)

func _build_torii_gate(origin: Vector3) -> void:
	_add_box_visual("ToriiPillarLeft", Vector3(0.32, 3.0, 0.32), origin + Vector3(-1.35, 1.5, 0.0), Color(0.62, 0.17, 0.12))
	_add_box_visual("ToriiPillarRight", Vector3(0.32, 3.0, 0.32), origin + Vector3(1.35, 1.5, 0.0), Color(0.62, 0.17, 0.12))
	_add_box_visual("ToriiCrossbeam", Vector3(3.8, 0.32, 0.48), origin + Vector3(0.0, 2.85, 0.0), Color(0.48, 0.12, 0.1))
	_add_box_visual("ToriiLowerBeam", Vector3(3.2, 0.18, 0.24), origin + Vector3(0.0, 2.25, 0.0), Color(0.58, 0.16, 0.12))

func _build_tree(origin: Vector3) -> void:
	var trunk := MeshInstance3D.new()
	var trunk_mesh := CylinderMesh.new()
	trunk_mesh.top_radius = 0.16
	trunk_mesh.bottom_radius = 0.24
	trunk_mesh.height = 1.8
	trunk.mesh = trunk_mesh
	trunk.position = origin + Vector3(0.0, 0.9, 0.0)
	trunk.material_override = _make_material(Color(0.29, 0.2, 0.14))
	add_child(trunk)

	var crown := MeshInstance3D.new()
	var crown_mesh := PrismMesh.new()
	crown_mesh.size = Vector3(2.2, 2.6, 2.2)
	crown.mesh = crown_mesh
	crown.position = origin + Vector3(0.0, 2.55, 0.0)
	crown.material_override = _make_material(Color(0.13, 0.29, 0.22))
	add_child(crown)

func _add_box_visual(node_name: String, size: Vector3, position: Vector3, color: Color) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	var visual := MeshInstance3D.new()
	visual.name = node_name
	visual.mesh = mesh
	visual.position = position
	visual.material_override = _make_material(color)
	add_child(visual)

func _make_material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.92
	return material

func _spawn_player() -> void:
	player = PLAYER_SCENE.instantiate() as PlayerController
	player.position = Vector3(0.0, 0.05, 6.0)
	player.attack_requested.connect(_on_player_attack)
	player.interact_requested.connect(_on_player_interact)
	player.health_changed.connect(_on_player_health_changed)
	player.stealth_changed.connect(_on_stealth_changed)
	player.defeated.connect(_on_player_defeated)
	add_child(player)

func _spawn_guard() -> void:
	guard = GUARD_SCENE.instantiate() as GuardAI
	guard.position = Vector3(-3.0, 0.05, -3.5)
	guard.player_spotted.connect(_on_guard_spotted)
	guard.player_attacked.connect(_on_guard_attack)
	guard.defeated.connect(_on_guard_defeated)
	add_child(guard)

func _build_objective() -> void:
	var beacon := MeshInstance3D.new()
	beacon.name = "ShrineObjectiveBeacon"
	var beacon_mesh := SphereMesh.new()
	beacon_mesh.radius = 0.42
	beacon_mesh.height = 0.84
	beacon.mesh = beacon_mesh
	beacon.position = objective_position + Vector3(0.0, 0.9, 0.0)
	var beacon_material := _make_material(Color(0.92, 0.67, 0.24))
	beacon_material.emission_enabled = true
	beacon_material.emission = Color(0.55, 0.24, 0.05)
	beacon_material.emission_energy_multiplier = 0.5
	beacon.material_override = beacon_material
	add_child(beacon)

	var label := Label3D.new()
	label.text = "SHRINE CLUE"
	label.position = objective_position + Vector3(0.0, 1.7, 0.0)
	label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	label.font_size = 32
	label.modulate = Color(1.0, 0.88, 0.58)
	add_child(label)

func _build_hud() -> void:
	var canvas := CanvasLayer.new()
	add_child(canvas)
	var panel := PanelContainer.new()
	panel.position = Vector2(18.0, 18.0)
	panel.custom_minimum_size = Vector2(520.0, 126.0)
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.035, 0.055, 0.07, 0.84)
	panel_style.set_content_margin_all(14.0)
	panel.add_theme_stylebox_override("panel", panel_style)
	canvas.add_child(panel)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 6)
	panel.add_child(layout)
	var title := Label.new()
	title.text = "CEDAR VALLEY  /  FIELD TEST"
	title.add_theme_font_size_override("font_size", 20)
	title.add_theme_color_override("font_color", Color(0.93, 0.82, 0.6))
	layout.add_child(title)
	mission_label = Label.new()
	mission_label.add_theme_font_size_override("font_size", 15)
	mission_label.add_theme_color_override("font_color", Color(0.9, 0.93, 0.92))
	layout.add_child(mission_label)
	health_label = Label.new()
	health_label.add_theme_font_size_override("font_size", 15)
	health_label.add_theme_color_override("font_color", Color(0.98, 0.69, 0.63))
	layout.add_child(health_label)
	status_label = Label.new()
	status_label.add_theme_font_size_override("font_size", 15)
	status_label.add_theme_color_override("font_color", Color(0.63, 0.82, 0.88))
	layout.add_child(status_label)

	var help_label := Label.new()
	help_label.text = "WASD: move   •   Right-drag: camera   •   J: attack   •   E: interact   •   C: sneak   •   Shift: dodge"
	help_label.position = Vector2(20.0, 670.0)
	help_label.add_theme_font_size_override("font_size", 14)
	help_label.add_theme_color_override("font_color", Color(0.94, 0.95, 0.92))
	canvas.add_child(help_label)

func _build_touch_controls() -> void:
	var controls := TOUCH_CONTROLS_SCRIPT.new() as TouchControls
	controls.player = player
	add_child(controls)

func _on_player_attack() -> void:
	if guard == null or not is_instance_valid(guard):
		_set_status("No guard remains nearby. Continue to the shrine clue.")
		return
	var to_guard: Vector3 = guard.global_position - player.global_position
	to_guard.y = 0.0
	if to_guard.length() > 2.7:
		_set_status("The guard is out of sword range. Move closer.")
		return
	var player_forward := -player.global_transform.basis.z
	if player_forward.dot(to_guard.normalized()) < 0.15:
		_set_status("Turn toward the guard before attacking.")
		return
	var defeated_guard := guard.take_hit()
	if defeated_guard:
		guard = null
		_set_status("Guard defeated. The shrine path is clear.")
	else:
		_set_status("Hit confirmed. Guard health remaining: %d" % guard.health)

func _on_player_interact() -> void:
	if objective_complete:
		_set_status("Shrine clue recorded. This prototype objective is complete.")
		return
	var distance := player.global_position.distance_to(objective_position)
	if distance > 2.9:
		_set_status("Follow the path to the glowing shrine clue.")
		return
	objective_complete = true
	_set_status("Objective complete: you found the Cedar Valley shrine clue.")
	_update_hud()

func _on_guard_spotted() -> void:
	_set_status("The guard has spotted you and is moving to intercept.")

func _on_guard_attack() -> void:
	if player == null:
		return
	if player.is_dodging:
		_set_status("Dodge successful. The guard missed.")
		return
	player.take_damage()
	_set_status("The guard struck you. Use DODGE to evade its next attack.")
	_update_hud()

func _on_player_health_changed(remaining_health: int) -> void:
	if health_label != null:
		health_label.text = "Health: %d / 3" % remaining_health

func _on_stealth_changed(stealthed: bool) -> void:
	_set_status("Stealth enabled: movement is slower and detection range is reduced." if stealthed else "Stealth disabled.")

func _on_player_defeated() -> void:
	_set_status("You were overwhelmed. Respawning at the forest path...")
	await get_tree().create_timer(1.2).timeout
	if player != null and is_instance_valid(player):
		player.respawn(Vector3(0.0, 0.05, 6.0))
		_set_status("Respawned. Use stealth, dodge, or engage the guard.")
		_update_hud()

func _on_guard_defeated() -> void:
	_set_status("Guard defeated. Continue exploring the shrine area.")

func _set_status(message: String) -> void:
	if status_label != null:
		status_label.text = message

func _update_hud() -> void:
	if mission_label != null:
		mission_label.text = "Objective: %s" % ("Find the glowing shrine clue" if not objective_complete else "Complete")
	if health_label != null and player != null:
		health_label.text = "Health: %d / 3" % player.health
	if status_label != null and status_label.text.is_empty():
		status_label.text = "Explore the clearing. Use sneak, dodge, or attack the patrolling guard."
