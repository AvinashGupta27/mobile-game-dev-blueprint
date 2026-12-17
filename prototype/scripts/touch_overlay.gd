extends Control

var joystick_origin: Vector2 = Vector2(118.0, 565.0)
var joystick_offset: Vector2 = Vector2.ZERO
var joystick_active: bool = false

func set_joystick(origin: Vector2, offset: Vector2, active: bool) -> void:
	joystick_origin = origin
	joystick_offset = offset
	joystick_active = active
	queue_redraw()

func _draw() -> void:
	var center := joystick_origin
	if not joystick_active:
		center = Vector2(118.0, get_viewport_rect().size.y - 118.0)
	draw_circle(center, 66.0, Color(0.08, 0.12, 0.16, 0.34))
	draw_arc(center, 66.0, 0.0, TAU, 48, Color(0.75, 0.83, 0.86, 0.72), 3.0)
	draw_circle(center + joystick_offset, 26.0, Color(0.72, 0.82, 0.86, 0.68))
