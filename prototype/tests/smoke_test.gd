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
		"res://scripts/touch_overlay.gd"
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

	var main_controller := instance as Node3D
	var player := root.find_child("Player", true, false) as PlayerController
	if player == null:
		_fail("PlayerController node was not created.")
		return
	if player.health != 3:
		_fail("player health did not initialize to three.")
		return

	var guard := root.find_child("Guard", true, false) as GuardAI
	if guard == null:
		_fail("GuardAI node was not created.")
		return
	if guard.health != 3:
		_fail("guard health did not initialize to three.")
		return

	var objective := root.find_child("ShrineObjectiveBeacon", true, false)
	if objective == null:
		_fail("shrine objective beacon was not created.")
		return

	if not InputMap.has_action("attack") or not InputMap.has_action("move_forward"):
		_fail("input actions were not configured.")
		return

	player.take_damage(1)
	if player.health != 2:
		_fail("player damage did not update health.")
		return
	player.respawn(Vector3(0.0, 0.05, 6.0))
	if player.health != 3:
		_fail("player respawn did not restore health.")
		return

	var objective_position: Vector3 = main_controller.get("objective_position")
	player.global_position = objective_position
	main_controller.call("_on_player_interact")
	if not bool(main_controller.get("objective_complete")):
		_fail("shrine interaction did not complete the objective.")
		return

	player.global_position = Vector3(0.0, 0.05, 6.0)
	guard.global_position = player.global_position + Vector3(0.0, 0.0, -1.0)
	player.look_at(guard.global_position, Vector3.UP)
	main_controller.call("_on_player_attack")
	main_controller.call("_on_player_attack")
	main_controller.call("_on_player_attack")
	if main_controller.get("guard") != null:
		_fail("three valid attacks did not defeat the guard.")
		return

	print("Smoke test passed: gameplay scripts parse; scene, player/guard stats, input map, damage/respawn, shrine objective, and three-hit guard encounter.")
	quit(0)
