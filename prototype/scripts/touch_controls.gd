extends CanvasLayer
class_name TouchControls

@export_range(0.5, 2.0, 0.05) var touch_sensitivity_multiplier: float = 1.0
@export_range(0.7, 1.3, 0.05) var button_scale: float = 1.0

var player: PlayerController

var _joystick_index: int = -1
var _camera_index: int = -1
var _joystick_origin: Vector2 = Vector2.ZERO
var _joystick_vector: Vector2 = Vector2.ZERO
var _overlay: Control
var _buttons: Array[Button] = []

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
	_create_button(ui, "SNEAK", "stealth")
	_create_button(ui, "INTERACT", "interact")
	_create_button(ui, "DODGE", "dodge")
	_create_button(ui, "JUMP", "jump")
	_create_button(ui, "ATTACK", "attack")
	get_viewport().size_changed.connect(_layout_controls)
	_layout_controls()

func _create_button(parent: Control, caption: String, action: StringName) -> void:
	var button := Button.new()
	button.text = caption
	button.focus_mode = Control.FOCUS_NONE
	button.custom_minimum_size = Vector2(96.0, 48.0)
	button.add_theme_font_size_override("font_size", 16)
	button.button_down.connect(_press_action.bind(action))
	button.button_up.connect(_release_action.bind(action))
	parent.add_child(button)
	_buttons.append(button)

func _layout_controls() -> void:
	if _buttons.is_empty():
		return
	var viewport_size := get_viewport().get_visible_rect().size
	var reference_scale := minf(viewport_size.x / 1280.0, viewport_size.y / 720.0)
	var scale_factor := clampf(reference_scale * button_scale, 0.72, 1.15)
	var button_size := Vector2(
		clampf(128.0 * scale_factor, 88.0, 144.0),
		clampf(58.0 * scale_factor, 44.0, 72.0)
	)
	var gap := clampf(10.0 * scale_factor, 7.0, 13.0)
	var margins := _get_safe_margins(viewport_size, scale_factor)
	var layout_cells: Array[Vector2i] = [
		Vector2i(0, 2), # Sneak
		Vector2i(0, 1), # Interact
		Vector2i(1, 0), # Dodge
		Vector2i(1, 1), # Jump
		Vector2i(1, 2)  # Attack
	]
	for index in range(_buttons.size()):
		var cell := layout_cells[index]
		var x := viewport_size.x - margins.x - button_size.x - float(cell.x) * (button_size.x + gap)
		var y := viewport_size.y - margins.y - button_size.y - float(cell.y) * (button_size.y + gap)
		_buttons[index].position = Vector2(maxf(margins.z, x), maxf(margins.w, y))
		_buttons[index].size = button_size

func _get_safe_margins(viewport_size: Vector2, scale_factor: float) -> Vector4:
	var base_margin := clampf(18.0 * scale_factor, 12.0, 28.0)
	var left_margin := base_margin
	var top_margin := base_margin
	var right_margin := base_margin
	var bottom_margin := base_margin
	if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_FULLSCREEN:
		var screen_size := DisplayServer.screen_get_size()
		var safe_area := DisplayServer.get_display_safe_area()
		if screen_size.x > 0 and screen_size.y > 0 and safe_area.size.x > 0 and safe_area.size.y > 0:
			var x_scale := viewport_size.x / float(screen_size.x)
			var y_scale := viewport_size.y / float(screen_size.y)
			left_margin = maxf(left_margin, float(safe_area.position.x) * x_scale)
			top_margin = maxf(top_margin, float(safe_area.position.y) * y_scale)
			right_margin = maxf(right_margin, float(screen_size.x - safe_area.end.x) * x_scale)
			bottom_margin = maxf(bottom_margin, float(screen_size.y - safe_area.end.y) * y_scale)
	return Vector4(right_margin, bottom_margin, left_margin, top_margin)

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
			var radius := _joystick_radius(get_viewport().get_visible_rect().size)
			if offset.length() > radius:
				offset = offset.normalized() * radius
			_joystick_vector = offset / radius
			_apply_joystick()
			_update_overlay(true)
		elif event.index == _camera_index and player != null:
			player.rotate_camera(event.relative, touch_sensitivity_multiplier)

func _is_button_zone(position: Vector2, viewport_size: Vector2) -> bool:
	return position.x > viewport_size.x * 0.66 and position.y > viewport_size.y * 0.45

func _joystick_radius(viewport_size: Vector2) -> float:
	return clampf(minf(viewport_size.x, viewport_size.y) * 0.09, 44.0, 68.0)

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
		_overlay.call("set_joystick", _joystick_origin, _joystick_vector, active)

func _release_all_touch_input() -> void:
	_joystick_index = -1
	_camera_index = -1
	_joystick_vector = Vector2.ZERO
	_apply_joystick()
	for action in ["attack", "interact", "stealth", "dodge", "jump"]:
		Input.action_release(action)
	_update_overlay(false)

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_WM_WINDOW_FOCUS_OUT:
		_release_all_touch_input()
