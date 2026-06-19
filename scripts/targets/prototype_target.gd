class_name PrototypeTarget
extends Area2D

const KIND_ASTEROID := "asteroid"
const KIND_CRYSTAL := "crystal"
const KIND_MONSTER := "monster"

@export_enum("asteroid", "crystal", "monster") var target_kind: String = KIND_ASTEROID:
	set(value):
		target_kind = value
		queue_redraw()

@export var target_name: String = "Prototype Target"

@export_range(44.0, 80.0, 1.0) var tap_radius: float = 52.0:
	set(value):
		tap_radius = value
		if is_node_ready():
			_apply_collision_radius()
		queue_redraw()

@export_range(18.0, 44.0, 1.0) var visual_radius: float = 28.0:
	set(value):
		visual_radius = value
		queue_redraw()

@export_range(1.0, 500.0, 1.0) var max_health: float = 30.0
@export_range(1, 100, 1) var drop_amount: int = 5

var _selected := false
var _current_health := 0.0
var _destroyed := false

@onready var _collision_shape: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	add_to_group("prototype_targets")
	_current_health = max_health
	_apply_collision_radius()
	queue_redraw()


func contains_world_point(world_position: Vector2) -> bool:
	if is_destroyed():
		return false

	return global_position.distance_to(world_position) <= tap_radius


func set_selected(selected: bool) -> void:
	if is_destroyed():
		selected = false

	if _selected == selected:
		return

	_selected = selected
	queue_redraw()


func is_selected() -> bool:
	return _selected


func apply_damage(amount: float) -> bool:
	if is_destroyed() or amount <= 0.0:
		return false

	_current_health = maxf(_current_health - amount, 0.0)
	if _current_health <= 0.0:
		_mark_destroyed()
		return true

	queue_redraw()
	return false


func is_destroyed() -> bool:
	return _destroyed


func get_health_ratio() -> float:
	if max_health <= 0.0:
		return 0.0

	return clampf(_current_health / max_health, 0.0, 1.0)


func get_resource_name() -> String:
	match target_kind:
		KIND_CRYSTAL:
			return "Prismite"
		KIND_MONSTER:
			return "Neurocores"
		_:
			return "Ferrite"


func get_laser_color() -> Color:
	match target_kind:
		KIND_CRYSTAL:
			return Color(0.22, 0.62, 1.0, 0.95)
		KIND_MONSTER:
			return Color(1.0, 0.18, 0.22, 0.95)
		_:
			return Color(0.25, 1.0, 0.36, 0.95)


func _apply_collision_radius() -> void:
	var circle_shape := _collision_shape.shape as CircleShape2D
	if circle_shape != null:
		circle_shape.radius = tap_radius


func _draw() -> void:
	if _selected and not is_destroyed():
		_draw_selection()

	match target_kind:
		KIND_CRYSTAL:
			_draw_crystal()
		KIND_MONSTER:
			_draw_monster()
		_:
			_draw_asteroid()

	if is_destroyed():
		_draw_destroyed_overlay()
	else:
		_draw_health_bar()


func _mark_destroyed() -> void:
	_destroyed = true
	_selected = false
	set_deferred("monitoring", false)
	set_deferred("monitorable", false)
	if _collision_shape != null:
		_collision_shape.set_deferred("disabled", true)

	queue_redraw()


func _draw_selection() -> void:
	draw_arc(Vector2.ZERO, tap_radius, 0.0, TAU, 96, Color(1.0, 0.92, 0.28, 0.95), 3.0)
	draw_arc(Vector2.ZERO, tap_radius + 5.0, 0.0, TAU, 96, Color(1.0, 1.0, 1.0, 0.35), 1.5)


func _draw_asteroid() -> void:
	draw_circle(Vector2.ZERO, visual_radius, Color(0.45, 0.42, 0.38))
	draw_arc(Vector2.ZERO, visual_radius, 0.0, TAU, 72, Color(0.22, 0.2, 0.18), 2.0)
	draw_circle(Vector2(-9.0, -6.0), 5.0, Color(0.28, 0.26, 0.23))
	draw_circle(Vector2(8.0, 7.0), 4.5, Color(0.3, 0.28, 0.25))
	draw_circle(Vector2(4.0, -11.0), 3.5, Color(0.62, 0.58, 0.52))


func _draw_crystal() -> void:
	var points := PackedVector2Array(
		[
			Vector2(0.0, -visual_radius - 8.0),
			Vector2(visual_radius * 0.72, -visual_radius * 0.18),
			Vector2(visual_radius * 0.46, visual_radius),
			Vector2(0.0, visual_radius + 9.0),
			Vector2(-visual_radius * 0.46, visual_radius),
			Vector2(-visual_radius * 0.72, -visual_radius * 0.18),
		]
	)
	draw_colored_polygon(points, Color(0.33, 0.62, 1.0))
	draw_polyline(_closed_points(points), Color(0.84, 0.95, 1.0), 2.0)
	draw_line(
		Vector2(0.0, -visual_radius - 5.0),
		Vector2(0.0, visual_radius + 6.0),
		Color(0.9, 1.0, 1.0),
		1.5
	)
	draw_line(
		Vector2.ZERO,
		Vector2(visual_radius * 0.62, -visual_radius * 0.12),
		Color(0.12, 0.28, 0.62, 0.55),
		1.0
	)


func _draw_monster() -> void:
	draw_circle(Vector2.ZERO, visual_radius, Color(0.78, 0.18, 0.24))
	draw_arc(Vector2.ZERO, visual_radius, 0.0, TAU, 72, Color(0.34, 0.04, 0.08), 2.0)
	draw_line(
		Vector2(-visual_radius * 0.8, -visual_radius * 0.1),
		Vector2(-visual_radius - 10.0, -visual_radius * 0.5),
		Color(0.95, 0.35, 0.36),
		4.0
	)
	draw_line(
		Vector2(visual_radius * 0.8, -visual_radius * 0.1),
		Vector2(visual_radius + 10.0, -visual_radius * 0.5),
		Color(0.95, 0.35, 0.36),
		4.0
	)
	draw_circle(Vector2(-8.0, -4.0), 4.0, Color(1.0, 0.92, 0.4))
	draw_circle(Vector2(8.0, -4.0), 4.0, Color(1.0, 0.92, 0.4))
	draw_line(Vector2(-9.0, 10.0), Vector2(9.0, 10.0), Color(0.22, 0.02, 0.04), 2.0)


func _draw_health_bar() -> void:
	var bar_size := Vector2(62.0, 7.0)
	var bar_position := Vector2(-bar_size.x * 0.5, -tap_radius - 18.0)
	draw_rect(Rect2(bar_position, bar_size), Color(0.03, 0.05, 0.07, 0.85), true)
	draw_rect(Rect2(bar_position, bar_size), Color(0.85, 0.9, 0.95, 0.75), false, 1.0)

	var health_size := Vector2(bar_size.x * get_health_ratio(), bar_size.y)
	draw_rect(Rect2(bar_position, health_size), get_laser_color(), true)


func _draw_destroyed_overlay() -> void:
	draw_circle(Vector2.ZERO, tap_radius * 0.72, Color(0.03, 0.04, 0.05, 0.62))
	draw_line(
		Vector2(-visual_radius, -visual_radius),
		Vector2(visual_radius, visual_radius),
		Color(0.95, 0.95, 0.95, 0.85),
		3.0
	)
	draw_line(
		Vector2(-visual_radius, visual_radius),
		Vector2(visual_radius, -visual_radius),
		Color(0.95, 0.95, 0.95, 0.85),
		3.0
	)


func _closed_points(points: PackedVector2Array) -> PackedVector2Array:
	var closed := PackedVector2Array()
	for point in points:
		closed.append(point)

	if not points.is_empty():
		closed.append(points[0])

	return closed
