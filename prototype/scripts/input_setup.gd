extends RefCounted
class_name InputSetup

static func configure() -> void:
	_add_action("move_left")
	_add_action("move_right")
	_add_action("move_forward")
	_add_action("move_back")
	_add_action("jump")
	_add_action("attack")
	_add_action("interact")
	_add_action("stealth")
	_add_action("dodge")
	_add_action("pause")

	_add_key("move_left", KEY_A)
	_add_key("move_left", KEY_LEFT)
	_add_key("move_right", KEY_D)
	_add_key("move_right", KEY_RIGHT)
	_add_key("move_forward", KEY_W)
	_add_key("move_forward", KEY_UP)
	_add_key("move_back", KEY_S)
	_add_key("move_back", KEY_DOWN)
	_add_key("jump", KEY_SPACE)
	_add_key("attack", KEY_J)
	_add_key("interact", KEY_E)
	_add_key("stealth", KEY_C)
	_add_key("dodge", KEY_SHIFT)
	_add_key("pause", KEY_ESCAPE)

	var attack_mouse := InputEventMouseButton.new()
	attack_mouse.button_index = MOUSE_BUTTON_LEFT
	InputMap.action_add_event("attack", attack_mouse)

static func _add_action(action_name: StringName) -> void:
	if not InputMap.has_action(action_name):
		InputMap.add_action(action_name, 0.18)

static func _add_key(action_name: StringName, key_code: int) -> void:
	var event := InputEventKey.new()
	event.physical_keycode = key_code
	InputMap.action_add_event(action_name, event)
