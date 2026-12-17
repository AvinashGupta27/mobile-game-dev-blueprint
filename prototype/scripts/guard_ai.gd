extends CharacterBody3D
class_name GuardAI

signal player_spotted
signal player_attacked
signal defeated

@export var patrol_speed: float = 1.1
@export var chase_speed: float = 2.4
@export var patrol_distance: float = 3.5
@export var detection_range: float = 8.0
@export var attack_range: float = 1.55
@export var health: int = 3

var _home_position: Vector3
var _patrol_direction: float = 1.0
var _is_alert: bool = false
var _gravity: float = 9.8
var _attack_cooldown: float = 0.0

func _ready() -> void:
	_home_position = global_position
	_gravity = float(ProjectSettings.get_setting("physics/3d/default_gravity"))
	add_to_group("enemies")

func _physics_process(delta: float) -> void:
	_attack_cooldown = maxf(0.0, _attack_cooldown - delta)
	var player_node: Node = get_tree().get_first_node_in_group("player")
	var player: PlayerController = player_node as PlayerController
	var direction := Vector3.ZERO
	var sees_player := false
	var distance_to_player := INF

	if player != null:
		var to_player: Vector3 = player.global_position - global_position
		to_player.y = 0.0
		distance_to_player = to_player.length()
		var effective_range := detection_range
		if player.is_stealthed:
			effective_range *= 0.45
		if distance_to_player > 0.01 and distance_to_player <= effective_range:
			var forward := -global_transform.basis.z
			sees_player = distance_to_player < 2.5 or forward.dot(to_player.normalized()) > -0.15
			if sees_player:
				direction = to_player.normalized()

	if sees_player and player != null:
		if not _is_alert:
			_is_alert = true
			player_spotted.emit()
		if distance_to_player <= attack_range and _attack_cooldown == 0.0:
			_attack_cooldown = 1.25
			player_attacked.emit()
		velocity.x = direction.x * chase_speed
		velocity.z = direction.z * chase_speed
		if direction.length_squared() > 0.01:
			look_at(global_position + direction, Vector3.UP)
	else:
		if _is_alert:
			_is_alert = false
		var target_x := _home_position.x + _patrol_direction * patrol_distance
		if absf(global_position.x - target_x) < 0.25:
			_patrol_direction *= -1.0
		direction = Vector3(_patrol_direction, 0.0, 0.0)
		velocity.x = direction.x * patrol_speed
		velocity.z = 0.0
		look_at(global_position + direction, Vector3.UP)

	if not is_on_floor():
		velocity.y -= _gravity * delta
	else:
		velocity.y = 0.0
	move_and_slide()

func take_hit() -> bool:
	health -= 1
	if health <= 0:
		defeated.emit()
		queue_free()
		return true
	return false
