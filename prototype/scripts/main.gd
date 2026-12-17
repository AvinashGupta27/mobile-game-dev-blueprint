extends Node3D

const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const GUARD_SCENE: PackedScene = preload("res://scenes/guard.tscn")
const TOUCH_CONTROLS_SCRIPT: Script = preload("res://scripts/touch_controls.gd")

const PLAYER_SPAWN := Vector3(0.0, 0.05, 6.0)
const OUT_OF_BOUNDS_Y := -3.0
const OUT_OF_BOUNDS_XZ := 21.0

var player: PlayerController
var guard: GuardAI
var status_label: Label
var mission_label: Label
var health_label: Label
var objective_position: Vector3 = Vector3(7.0, 0.0, -9.0)
var objective_complete: bool = false
var checkpoint_position: Vector3 = PLAYER_SPAWN
var _respawn_sequence: int = 0
var _mission_config: Dictionary = {}

func _ready() -> void:
	InputSetup.configure()
	_mission_config = ContentCatalog.load_dictionary("res://data/missions/cedar_shrine_clue.json")
	if not _mission_config.is_empty():
		var world_data: Dictionary = _mission_config.get("world_position", {})
		objective_position = Vector3(
			float(world_data.get("x", objective_position.x)),
			float(world_data.get("y", objective_position.y)),
			float(world_data.get("z", objective_position.z))
		)
	WorldBuilder.build(self)
	_spawn_player()
	_spawn_guard()
	_build_objective()
	_build_hud()
	_build_touch_controls()
	_update_hud()

func _process(_delta: float) -> void:
	if player != null and is_instance_valid(player) and not player.is_dead:
		if _is_out_of_bounds(player.global_position):
			player.respawn(checkpoint_position)
			_set_status("You left the playable area. Returned to the latest checkpoint.")
			_update_hud()

	if guard != null and is_instance_valid(guard):
		if _is_out_of_bounds(guard.global_position):
			guard.recover_to_home()
		elif player != null and is_instance_valid(player) and _is_out_of_bounds(player.global_position):
			guard.force_return_to_home()

func _is_out_of_bounds(position: Vector3) -> bool:
	return (
		position.y < OUT_OF_BOUNDS_Y
		or absf(position.x) > OUT_OF_BOUNDS_XZ
		or absf(position.z) > OUT_OF_BOUNDS_XZ
	)

func _spawn_player() -> void:
	player = PLAYER_SCENE.instantiate() as PlayerController
	player.position = PLAYER_SPAWN
	player.attack_requested.connect(_on_player_attack)
	player.interact_requested.connect(_on_player_interact)
	player.health_changed.connect(_on_player_health_changed)
	player.stealth_changed.connect(_on_stealth_changed)
	player.defeated.connect(_on_player_defeated)
	add_child(player)

func _spawn_guard() -> void:
	guard = GUARD_SCENE.instantiate() as GuardAI
	var guard_config := ContentCatalog.load_dictionary("res://data/enemies/cedar_guard.json")
	if not guard_config.is_empty():
		guard.apply_config(guard_config)
	guard.position = Vector3(-3.0, 0.05, -3.5)
	guard.player_spotted.connect(_on_guard_spotted)
	guard.attack_windup_started.connect(_on_guard_attack_windup)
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
	var beacon_material := StandardMaterial3D.new()
	beacon_material.albedo_color = Color(0.92, 0.67, 0.24)
	beacon_material.roughness = 0.9
	beacon_material.emission_enabled = true
	beacon_material.emission = Color(0.55, 0.24, 0.05)
	beacon_material.emission_energy_multiplier = 0.5
	beacon.material_override = beacon_material
	add_child(beacon)

	var label := Label3D.new()
	label.text = str(_mission_config.get("title", "SHRINE CLUE")).to_upper()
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
	help_label.text = "WASD: move  •  Right-drag: camera  •  J: attack  •  E: interact  •  C: sneak  •  Shift: dodge"
	help_label.position = Vector2(20.0, 670.0)
	help_label.add_theme_font_size_override("font_size", 14)
	help_label.add_theme_color_override("font_color", Color(0.94, 0.95, 0.92))
	canvas.add_child(help_label)

func _build_touch_controls() -> void:
	var controls := TOUCH_CONTROLS_SCRIPT.new() as TouchControls
	controls.player = player
	add_child(controls)

func _on_player_attack() -> void:
	if player == null or player.is_dead:
		return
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
	if player == null or player.is_dead:
		return
	if objective_complete:
		_set_status("Shrine clue recorded. This prototype objective is complete.")
		return
	var distance := player.global_position.distance_to(objective_position)
	var interaction_range := float(_mission_config.get("interaction_range", 2.9))
	if distance > interaction_range:
		_set_status("Follow the path to the glowing shrine clue.")
		return
	objective_complete = true
	var checkpoint_data: Dictionary = _mission_config.get("checkpoint_offset", {"x": 0.0, "y": 0.05, "z": 2.5})
	var checkpoint_offset := Vector3(
		float(checkpoint_data.get("x", 0.0)),
		float(checkpoint_data.get("y", 0.05)),
		float(checkpoint_data.get("z", 2.5))
	)
	checkpoint_position = objective_position + checkpoint_offset
	_set_status(str(_mission_config.get("completion_message", "Objective complete. Checkpoint updated.")))
	_update_hud()

func _on_guard_spotted() -> void:
	_set_status("The guard has spotted you and is moving to intercept.")

func _on_guard_attack_windup() -> void:
	_set_status("The guard is preparing a strike. Dodge now.")

func _on_guard_attack() -> void:
	if player == null or player.is_dead:
		return
	if player.is_dodging:
		_set_status("Dodge successful. The guard missed.")
		return
	if player.take_damage():
		_set_status("The guard struck you. Watch its wind-up and dodge the next attack.")
	else:
		_set_status("The strike did not connect. You are temporarily protected.")
	_update_hud()

func _on_player_health_changed(remaining_health: int) -> void:
	if health_label != null:
		health_label.text = "Health: %d / 3" % remaining_health

func _on_stealth_changed(stealthed: bool) -> void:
	_set_status("Stealth enabled: movement is slower and detection range is reduced." if stealthed else "Stealth disabled.")

func _on_player_defeated() -> void:
	_respawn_sequence += 1
	var sequence_id := _respawn_sequence
	_set_status("You were overwhelmed. Respawning at the latest checkpoint...")
	await get_tree().create_timer(1.2).timeout
	if sequence_id != _respawn_sequence:
		return
	if player != null and is_instance_valid(player) and player.is_dead:
		player.respawn(checkpoint_position)
		_set_status("Respawned with brief damage protection. Continue exploring.")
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
