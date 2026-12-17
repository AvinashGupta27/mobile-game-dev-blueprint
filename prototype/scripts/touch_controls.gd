extends CanvasLayer
class_name TouchControls

var player: PlayerController

var _joystick_index: int = -1
var _camera_index: int = -1
var _joystick_origin: Vector2 = Vector2.ZERO
var _joystick_vector: Vector2 = Vector2.ZERO
var _overlay: Control

func _ready() -> void:
	var overlay := Control.new()
	overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	overlay.set_script(preload("res://scripts/touch_overlay.gd"))
	add_child(overlay)
	_overlay = overlay

	var ui := Control.new()
	ui.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	ui.mouse_filter = Control.MOUSE_FILTER_PASS
	add_child(ui)
	_create_button(ui, "SNEAK", -292.0, -174.0, "stealth")
	_create_button(ui, "INTERACT", -292.0, -100.0, "interact")
	_create_button(ui, "DODGE", -156.0, -248.0, "dodge")
	_create_button(ui, "JUMP", -156.0, -174.0, "jump")
	_create_button(ui, "ATTACK", -156.0, -100.0, "attack")

func _create_button(parent: Control, caption: String, left: float, top: float, action: StringName) -> void:
	var button := Button.new()
	button.text = caption
	button.focus_mode = Control.FOCUS_NONE
	button.anchor_left = 1.0
	button.anchor_top = 1.0
	button.anchor_right = 1.0
	button.anchor_bottom = 1.0
	button.offset_left = left
	button.offset_top = top
	button.offset_right = left + 128.0
	button.offset_bottom = top + 58.0
	button.add_theme_font_size_override("font_size", 16)
	button.button_down.connect(_press_action.bind(action))
	button.button_up.connect(_release_action.bind(action))
	parent.add_child(button)

func _press_action(action: StringName) -> void:
	Input.action_press(action)

func _release_action(action: StringName) -> void:
	Input.action_release(action)

func _input(event: InputEvent) -> void:
	var viewport_size: Vector2 = get_viewport().get_visible_rect().size
	if event is InputEventScreenTouch:
		if event.pressed:
			if event.position.x < viewport_size.x * 0.45 and _joystick_index == -1:
				_joystick_index = event.index
				_joystick_origin = event.position
				_joystick_vector = Vector2.ZERO
				_update_overlay(true)
			elif event.position.x >= viewport_size.x * 0.45 and not _is_button_zone(event.position, viewport_size) and _camera_index == -1:
				_camera_index = event.index
		else:
			if event.index == _joystick_index:
				_joystick_index = -1
				_joystick_vector = Vector2.ZERO
				_apply_joystick()
				_update_overlay(false)
			if event.index == _camera_index:
				_camera_index = -1
	elif event is InputEventScreenDrag:
		if event.index == _joystick_index:
			var offset: Vector2 = event.position - _joystick_origin
			if offset.length() > 66.0:
				offset = offset.normalized() * 66.0
			_joystick_vector = offset / 66.0
			_apply_joystick()
			_update_overlay(true)
		elif event.index == _camera_index and player != null:
			player.rotate_camera(event.relative)

func _is_button_zone(position: Vector2, viewport_size: Vector2) -> bool:
	return position.x > viewport_size.x * 0.68 and position.y > viewport_size.y * 0.62

func _apply_joystick() -> void:
	_set_axis("move_left", "move_right", _joystick_vector.x)
	_set_axis("move_forward", "move_back", _joystick_vector.y)

func _set_axis(negative_action: StringName, positive_action: StringName, value: float) -> void:
	Input.action_release(negative_action)
	Input.action_release(positive_action)
	if value < -0.12:
		Input.action_press(negative_action, minf(absf(value), 1.0))
	elif value > 0.12:
		Input.action_press(positive_action, minf(value, 1.0))

func _update_overlay(active: bool) -> void:
	if _overlay != null and _overlay.has_method("set_joystick"):
		_overlay.call("set_joystick", _joystick_origin, _joystick_vector * 42.0, active)
