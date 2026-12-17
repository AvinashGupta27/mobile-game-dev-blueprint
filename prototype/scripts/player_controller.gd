extends CharacterBody3D
class_name PlayerController

signal attack_requested
signal interact_requested
signal health_changed(remaining_health: int)
signal stealth_changed(is_stealthed: bool)
signal defeated

@export var movement_speed: float = 4.5
@export var stealth_speed_multiplier: float = 0.55
@export var jump_velocity: float = 4.2
@export var mouse_sensitivity: float = 0.0025

@onready var camera_pivot: Node3D = $CameraPivot

var health: int = 3
var is_stealthed: bool = false
var is_dodging: bool = false
var _gravity: float = 9.8
var _camera_pitch: float = -0.22
var _dodge_cooldown: float = 0.0
var _dodge_time_left: float = 0.0
var _dodge_direction: Vector3 = Vector3.ZERO

func _ready() -> void:
	add_to_group("player")
	_gravity = float(ProjectSettings.get_setting("physics/3d/default_gravity"))
	camera_pivot.rotation.x = _camera_pitch

func _physics_process(delta: float) -> void:
	var input_axis: Vector2 = Input.get_vector(
		"move_left", "move_right", "move_forward", "move_back"
	)
	var camera_forward: Vector3 = -camera_pivot.global_transform.basis.z
	camera_forward.y = 0.0
	camera_forward = camera_forward.normalized()
	var camera_right: Vector3 = camera_pivot.global_transform.basis.x
	camera_right.y = 0.0
	camera_right = camera_right.normalized()
	var move_direction: Vector3 = camera_right * input_axis.x + camera_forward * -input_axis.y
	if move_direction.length_squared() > 1.0:
		move_direction = move_direction.normalized()

	var current_speed := movement_speed * (stealth_speed_multiplier if is_stealthed else 1.0)
	if _dodge_cooldown > 0.0:
		_dodge_cooldown = maxf(0.0, _dodge_cooldown - delta)
	if Input.is_action_just_pressed("dodge") and _dodge_cooldown == 0.0:
		_dodge_direction = move_direction
		if _dodge_direction.length_squared() < 0.0025:
			_dodge_direction = camera_forward
		_dodge_time_left = 0.24
		_dodge_cooldown = 0.8
		is_dodging = true

	if _dodge_time_left > 0.0:
		_dodge_time_left = maxf(0.0, _dodge_time_left - delta)
		velocity.x = _dodge_direction.x * 10.5
		velocity.z = _dodge_direction.z * 10.5
		if _dodge_time_left == 0.0:
			is_dodging = false
	else:
		if move_direction.length_squared() > 0.0025:
			velocity.x = move_direction.x * current_speed
			velocity.z = move_direction.z * current_speed
			look_at(global_position + move_direction, Vector3.UP)
		else:
			velocity.x = move_toward(velocity.x, 0.0, current_speed * 7.0 * delta)
			velocity.z = move_toward(velocity.z, 0.0, current_speed * 7.0 * delta)

	if not is_on_floor():
		velocity.y -= _gravity * delta
	elif Input.is_action_just_pressed("jump"):
		velocity.y = jump_velocity

	if Input.is_action_just_pressed("stealth"):
		is_stealthed = not is_stealthed
		stealth_changed.emit(is_stealthed)
	if Input.is_action_just_pressed("attack"):
		attack_requested.emit()
	if Input.is_action_just_pressed("interact"):
		interact_requested.emit()

	move_and_slide()

func rotate_camera(relative_motion: Vector2) -> void:
	rotate_y(-relative_motion.x * mouse_sensitivity)
	_camera_pitch = clampf(
		_camera_pitch - relative_motion.y * mouse_sensitivity,
		deg_to_rad(-42.0),
		deg_to_rad(28.0)
	)
	camera_pivot.rotation.x = _camera_pitch

func take_damage(amount: int = 1) -> void:
	if is_dodging or health <= 0:
		return
	health = maxi(0, health - amount)
	health_changed.emit(health)
	if health == 0:
		defeated.emit()

func respawn(spawn_position: Vector3) -> void:
	health = 3
	velocity = Vector3.ZERO
	global_position = spawn_position
	is_stealthed = false
	is_dodging = false
	_dodge_time_left = 0.0
	_dodge_cooldown = 0.0
	_dodge_direction = Vector3.ZERO
	health_changed.emit(health)
	stealth_changed.emit(is_stealthed)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	elif event is InputEventMouseMotion:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			rotate_camera(event.relative)
	elif event is InputEventKey:
		if event.pressed and event.keycode == KEY_ESCAPE:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
