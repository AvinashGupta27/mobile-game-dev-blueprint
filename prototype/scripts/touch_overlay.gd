extends Control

var joystick_origin: Vector2 = Vector2.ZERO
var joystick_offset: Vector2 = Vector2.ZERO
var joystick_active: bool = false

func set_joystick(origin: Vector2, normalized_offset: Vector2, active: bool) -> void:
	joystick_origin = origin
	var radius := _joystick_radius()
	joystick_offset = normalized_offset * radius
	joystick_active = active
	queue_redraw()

func _joystick_radius() -> float:
	var viewport_size := get_viewport_rect().size
	return clampf(minf(viewport_size.x, viewport_size.y) * 0.09, 44.0, 68.0)

func _draw() -> void:
	var viewport_size := get_viewport_rect().size
	var radius := _joystick_radius()
	var center := Vector2(viewport_size.x * 0.14, viewport_size.y * 0.82)
	if joystick_active:
		center = joystick_origin
	draw_circle(center, radius, Color(0.08, 0.12, 0.16, 0.34))
	draw_arc(center, radius, 0.0, TAU, 48, Color(0.75, 0.83, 0.86, 0.72), 3.0)
	draw_circle(center + joystick_offset, radius * 0.39, Color(0.72, 0.82, 0.86, 0.68))
