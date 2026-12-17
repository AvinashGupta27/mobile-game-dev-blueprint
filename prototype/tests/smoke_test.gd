extends SceneTree

func _initialize() -> void:
	call_deferred("_run_smoke_test")

func _fail(message: String) -> void:
	push_error("Smoke test failed: " + message)
	quit(1)

func _run_smoke_test() -> void:
	var main_scene := load("res://scenes/main.tscn") as PackedScene
	if main_scene == null:
		_fail("main scene could not be loaded.")
		return

	var gameplay_scripts: Array[String] = [
		"res://scripts/main.gd",
		"res://scripts/player_controller.gd",
		"res://scripts/guard_ai.gd",
		"res://scripts/input_setup.gd",
		"res://scripts/touch_controls.gd",
		"res://scripts/touch_overlay.gd",
		"res://scripts/world_builder.gd",
		"res://scripts/content_catalog.gd"
	]
	for script_path in gameplay_scripts:
		var script_resource := ResourceLoader.load(script_path) as Script
		if script_resource == null or not script_resource.can_instantiate():
			_fail("gameplay script could not be parsed: %s" % script_path)
			return

	var instance := main_scene.instantiate()
	root.add_child(instance)
	await process_frame
	await physics_frame
	await physics_frame

	var main_controller := instance as Node3D
	var guard_data := ContentCatalog.load_dictionary("res://data/enemies/cedar_guard.json")
	if not ContentCatalog.has_required_keys(guard_data, ["id", "health", "vision_fov_degrees"]):
		_fail("guard JSON data did not load with its required keys.")
		return
	var mission_data := ContentCatalog.load_dictionary("res://data/missions/cedar_shrine_clue.json")
	if not ContentCatalog.has_required_keys(mission_data, ["id", "world_position", "interaction_range", "checkpoint_offset"]):
		_fail("mission JSON data did not load with its required keys.")
		return
	var player := root.find_child("Player", true, false) as PlayerController
	if player == null:
		_fail("PlayerController node was not created.")
		return
	if player.health != 3 or player.is_dead:
		_fail("player did not initialize in the alive three-health state.")
		return

	var guard := root.find_child("Guard", true, false) as GuardAI
	if guard == null:
		_fail("GuardAI node was not created.")
		return
	if guard.health != 3 or not is_equal_approx(guard.vision_fov_degrees, float(guard_data.get("vision_fov_degrees", 110.0))):
		_fail("guard JSON configuration was not applied.")
		return

	if root.find_child("ShrineObjectiveBeacon", true, false) == null:
		_fail("shrine objective beacon was not created.")
		return
	if root.find_child("TreeTrunkObstacle", true, false) == null:
		_fail("tree trunk collision obstacle was not created.")
		return
	if root.find_child("ToriiPillarLeft", true, false) == null:
		_fail("torii collision obstacle was not created.")
		return

	if not InputMap.has_action("attack") or not InputMap.has_action("move_forward"):
		_fail("input actions were not configured.")
		return

	var camera := player.get_node("CameraPivot/Camera3D") as Camera3D
	if not is_zero_approx(camera.rotation.x):
		_fail("camera child has an extra local pitch rotation.")
		return
	if not is_equal_approx(player.camera_pivot.rotation.x, -0.22):
		_fail("camera pivot does not own the initial pitch.")
		return

	if not player.request_attack():
		_fail("first attack request should be accepted.")
		return
	if player.request_attack():
		_fail("attack cooldown did not reject an immediate repeated attack.")
		return

	player.take_damage(3)
	if not player.is_dead or player.health != 0:
		_fail("lethal damage did not enter the dead state.")
		return
	player.velocity = Vector3(4.0, 0.0, 4.0)
	player._physics_process(0.016)
	if player.velocity.length_squared() > 0.001:
		_fail("dead player did not have movement velocity cleared.")
		return
	if player.take_damage(1):
		_fail("dead player accepted additional damage.")
		return
	if player.request_interact() or player.request_attack():
		_fail("dead player accepted gameplay input.")
		return

	player.respawn(Vector3(0.0, 0.05, 6.0))
	if player.is_dead or player.health != 3 or not player.is_invulnerable():
		_fail("respawn did not restore health, control state, and temporary immunity.")
		return
	if player.take_damage(1):
		_fail("respawn protection did not block immediate damage.")
		return

	var objective_position: Vector3 = main_controller.get("objective_position")
	var configured_world_position: Dictionary = mission_data.get("world_position", {})
	if not is_equal_approx(objective_position.x, float(configured_world_position.get("x", 7.0))):
		_fail("mission JSON world position was not applied.")
		return
	player.global_position = objective_position
	main_controller.call("_on_player_interact")
	if not bool(main_controller.get("objective_complete")):
		_fail("shrine interaction did not complete the objective.")
		return
	var saved_checkpoint: Vector3 = main_controller.get("checkpoint_position")
	if saved_checkpoint.distance_to(objective_position) < 1.0:
		_fail("shrine completion did not update the checkpoint.")
		return

	player.global_position = Vector3(24.0, 0.05, 0.0)
	main_controller.call("_process", 0.016)
	if player.global_position.distance_to(saved_checkpoint) > 0.05:
		_fail("out-of-bounds player was not recovered to the latest checkpoint.")
		return

	var original_home := guard.home_position
	guard.global_position = original_home + Vector3(2.0, 0.0, 8.0)
	guard.force_return_to_home()
	guard._return_to_patrol_step()
	if guard.velocity.z >= 0.0:
		_fail("guard return movement did not restore its original Z coordinate.")
		return

	# Verify raycast visibility and that an obstacle blocks the guard's sight.
	guard.set_physics_process(false)
	player.set_physics_process(false)
	guard.global_position = Vector3(-2.0, 0.05, 0.0)
	player.global_position = Vector3(-2.0, 0.05, -4.0)
	guard.look_at(player.global_position, Vector3.UP)
	await physics_frame
	if not guard._has_line_of_sight(player):
		_fail("guard could not see the player with a clear ray path.")
		return

	var blocker := StaticBody3D.new()
	blocker.position = Vector3(-2.0, 1.0, -2.0)
	var blocker_shape := CollisionShape3D.new()
	var blocker_box := BoxShape3D.new()
	blocker_box.size = Vector3(2.0, 2.0, 0.5)
	blocker_shape.shape = blocker_box
	blocker.add_child(blocker_shape)
	root.add_child(blocker)
	await physics_frame
	if guard._has_line_of_sight(player):
		_fail("guard vision ray did not stop at an obstacle.")
		return
	blocker.queue_free()

	guard.global_position = player.global_position + Vector3(0.0, 0.0, -1.0)
	player.look_at(guard.global_position, Vector3.UP)
	main_controller.call("_on_player_attack")
	main_controller.call("_on_player_attack")
	main_controller.call("_on_player_attack")
	if main_controller.get("guard") != null:
		_fail("three valid attacks did not defeat the guard.")
		return

	print("Smoke test passed: scripts parse; content data; world collisions; camera pitch; attack cooldown; death/input lock; respawn immunity; shrine checkpoint; fall recovery; guard return; raycast line of sight; and guard defeat.")
	quit(0)
