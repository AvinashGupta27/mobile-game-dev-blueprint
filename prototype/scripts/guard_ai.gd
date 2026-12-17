extends CharacterBody3D
class_name GuardAI

signal player_spotted
signal attack_windup_started
signal player_attacked
signal defeated

enum GuardState { PATROL, INVESTIGATE, CHASE, RETURN_TO_PATROL }

@export var patrol_speed: float = 1.1
@export var chase_speed: float = 2.4
@export var patrol_distance: float = 3.5
@export var detection_range: float = 8.0
@export_range(30.0, 180.0, 1.0) var vision_fov_degrees: float = 110.0
@export var attack_range: float = 1.55
@export_range(0.0, 1.0, 0.01) var attack_facing_dot: float = 0.5
@export var attack_windup: float = 0.38
@export var attack_cooldown: float = 1.25
@export var investigate_duration: float = 2.8
@export var health: int = 3

var home_position: Vector3
var current_state: GuardState = GuardState.PATROL
var _patrol_direction: float = 1.0
var _gravity: float = 9.8
var _last_known_player_position: Vector3 = Vector3.ZERO
var _investigate_time_left: float = 0.0
var _attack_windup_left: float = 0.0
var _attack_cooldown_left: float = 0.0
var _is_defeated: bool = false

func _ready() -> void:
	home_position = global_position
	_last_known_player_position = home_position
	_gravity = float(ProjectSettings.get_setting("physics/3d/default_gravity"))
	add_to_group("enemies")

func apply_config(data: Dictionary) -> void:
	if data.is_empty():
		return
	health = maxi(1, int(data.get("health", health)))
	patrol_speed = maxf(0.05, float(data.get("patrol_speed", patrol_speed)))
	chase_speed = maxf(0.05, float(data.get("chase_speed", chase_speed)))
	patrol_distance = maxf(0.5, float(data.get("patrol_distance", patrol_distance)))
	detection_range = maxf(0.5, float(data.get("detection_range", detection_range)))
	vision_fov_degrees = clampf(float(data.get("vision_fov_degrees", vision_fov_degrees)), 30.0, 180.0)
	attack_range = maxf(0.5, float(data.get("attack_range", attack_range)))
	attack_facing_dot = clampf(float(data.get("attack_facing_dot", attack_facing_dot)), -1.0, 1.0)
	attack_windup = maxf(0.05, float(data.get("attack_windup", attack_windup)))
	attack_cooldown = maxf(0.1, float(data.get("attack_cooldown", attack_cooldown)))
	investigate_duration = maxf(0.1, float(data.get("investigate_duration", investigate_duration)))

func _physics_process(delta: float) -> void:
	if _is_defeated:
		return

	_attack_cooldown_left = maxf(0.0, _attack_cooldown_left - delta)
	var player_node: Node = get_tree().get_first_node_in_group("player")
	var player: PlayerController = player_node as PlayerController
	var can_see_player := player != null and not player.is_dead and _can_see_player(player)

	if can_see_player and player != null:
		_last_known_player_position = player.global_position
		if current_state != GuardState.CHASE:
			current_state = GuardState.CHASE
			player_spotted.emit()
	elif current_state == GuardState.CHASE:
		current_state = GuardState.INVESTIGATE
		_investigate_time_left = investigate_duration

	if _attack_windup_left > 0.0:
		_attack_windup_left = maxf(0.0, _attack_windup_left - delta)
		_stop_horizontal_motion()
		if _attack_windup_left == 0.0:
			_resolve_attack(player)
		_apply_gravity_and_move(delta)
		return

	match current_state:
		GuardState.PATROL:
			_patrol_step()
		GuardState.INVESTIGATE:
			_investigate_step(delta)
		GuardState.CHASE:
			_chase_step(player, can_see_player)
		GuardState.RETURN_TO_PATROL:
			_return_to_patrol_step()

	if current_state == GuardState.CHASE and can_see_player and player != null:
		var flat_to_player := player.global_position - global_position
		flat_to_player.y = 0.0
		if flat_to_player.length() <= attack_range and _faces_target(player.global_position):
			if _attack_cooldown_left <= 0.0:
				_attack_windup_left = attack_windup
				attack_windup_started.emit()
				_stop_horizontal_motion()

	_apply_gravity_and_move(delta)

func _can_see_player(player: PlayerController) -> bool:
	var to_player := player.global_position - global_position
	to_player.y = 0.0
	var distance := to_player.length()
	if distance <= 0.01:
		return false

	var effective_range := detection_range
	if player.is_stealthed:
		effective_range *= 0.45
	if distance > effective_range:
		return false

	var forward := -global_transform.basis.z
	forward.y = 0.0
	forward = forward.normalized()
	var direction := to_player.normalized()
	var minimum_dot := cos(deg_to_rad(vision_fov_degrees * 0.5))
	if forward.dot(direction) < minimum_dot:
		return false

	return _has_line_of_sight(player)

func _has_line_of_sight(player: PlayerController) -> bool:
	var ray_origin := global_position + Vector3.UP * 1.2
	var ray_target := player.global_position + Vector3.UP * 1.0
	var query := PhysicsRayQueryParameters3D.create(ray_origin, ray_target)
	query.exclude = [get_rid()]
	query.collision_mask = 1
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if hit.is_empty():
		return true
	return hit.get("collider") == player

func _patrol_step() -> void:
	var target := home_position + Vector3(_patrol_direction * patrol_distance, 0.0, 0.0)
	_move_towards(target, patrol_speed)
	if _flat_distance_to(target) <= 0.3:
		_patrol_direction *= -1.0

func _investigate_step(delta: float) -> void:
	_investigate_time_left = maxf(0.0, _investigate_time_left - delta)
	_move_towards(_last_known_player_position, patrol_speed * 1.35)
	if _investigate_time_left <= 0.0 or _flat_distance_to(_last_known_player_position) <= 0.55:
		current_state = GuardState.RETURN_TO_PATROL

func _chase_step(player: PlayerController, can_see_player: bool) -> void:
	if player == null or not can_see_player:
		current_state = GuardState.INVESTIGATE
		_investigate_time_left = investigate_duration
		return
	_move_towards(player.global_position, chase_speed)

func _return_to_patrol_step() -> void:
	_move_towards(home_position, patrol_speed * 1.4)
	if _flat_distance_to(home_position) <= 0.35:
		global_position.x = home_position.x
		global_position.z = home_position.z
		current_state = GuardState.PATROL
		_patrol_direction = 1.0
		_stop_horizontal_motion()

func _move_towards(target: Vector3, speed: float) -> void:
	var direction := target - global_position
	direction.y = 0.0
	if direction.length_squared() <= 0.01:
		_stop_horizontal_motion()
		return
	direction = direction.normalized()
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	look_at(global_position + direction, Vector3.UP)

func _faces_target(target: Vector3) -> bool:
	var direction := target - global_position
	direction.y = 0.0
	if direction.length_squared() <= 0.01:
		return true
	var forward := -global_transform.basis.z
	forward.y = 0.0
	return forward.normalized().dot(direction.normalized()) >= attack_facing_dot

func _resolve_attack(player: PlayerController) -> void:
	if player == null or player.is_dead:
		return
	var to_player := player.global_position - global_position
	to_player.y = 0.0
	if to_player.length() > attack_range or not _faces_target(player.global_position):
		return
	if not _has_line_of_sight(player):
		return
	_attack_cooldown_left = attack_cooldown
	player_attacked.emit()

func _flat_distance_to(target: Vector3) -> float:
	var difference := target - global_position
	difference.y = 0.0
	return difference.length()

func _stop_horizontal_motion() -> void:
	velocity.x = 0.0
	velocity.z = 0.0

func _apply_gravity_and_move(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= _gravity * delta
	else:
		velocity.y = 0.0
	move_and_slide()

func force_return_to_home() -> void:
	if _is_defeated:
		return
	current_state = GuardState.RETURN_TO_PATROL
	_attack_windup_left = 0.0
	_investigate_time_left = 0.0
	_last_known_player_position = home_position
	_stop_horizontal_motion()

func recover_to_home() -> void:
	if _is_defeated:
		return
	global_position = home_position
	velocity = Vector3.ZERO
	_attack_windup_left = 0.0
	_investigate_time_left = 0.0
	current_state = GuardState.PATROL
	_patrol_direction = 1.0

func take_hit() -> bool:
	if _is_defeated:
		return true
	health -= 1
	if health <= 0:
		_is_defeated = true
		defeated.emit()
		queue_free()
		return true
	return false
