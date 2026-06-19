class_name PlayerShip
extends CharacterBody2D

signal attack_landed(target, damage: float)
signal target_destroyed(target, resource_name: String, amount: int)

const PROTOTYPE_TARGET_SCRIPT = preload("res://scripts/targets/prototype_target.gd")

@export var move_speed: float = 260.0
@export var attack_range: float = 130.0
@export var arrival_distance: float = 8.0
@export var prototype_attack_damage: float = 10.0
@export var prototype_attack_interval: float = 0.45

var _destination := Vector2.ZERO
var _has_destination := false
var _target: PROTOTYPE_TARGET_SCRIPT = null
var _attack_cooldown := 0.0
var _is_attacking := false


func _ready() -> void:
	_destination = global_position
	queue_redraw()


func _physics_process(delta: float) -> void:
	if _has_valid_target():
		_move_toward_target_range(delta)
	elif _has_destination:
		_move_toward_destination(delta)
	else:
		velocity = Vector2.ZERO

	move_and_slide()
	_process_auto_attack(delta)

	if is_moving() or is_attacking():
		queue_redraw()


func move_to(world_position: Vector2) -> void:
	_target = null
	_destination = world_position
	_has_destination = true
	_reset_attack_state()
	queue_redraw()


func move_into_attack_range(target: PROTOTYPE_TARGET_SCRIPT) -> void:
	if target == null or target.is_destroyed():
		clear_target()
		return

	_target = target
	_has_destination = false
	_reset_attack_state()
	queue_redraw()


func clear_target() -> void:
	_target = null
	_has_destination = false
	velocity = Vector2.ZERO
	_reset_attack_state()
	queue_redraw()


func is_moving() -> bool:
	if _has_valid_target():
		return global_position.distance_to(_target.global_position) > attack_range

	if _has_destination:
		return global_position.distance_to(_destination) > arrival_distance

	return false


func is_target_in_range() -> bool:
	if not _has_valid_target():
		return false

	return global_position.distance_to(_target.global_position) <= attack_range


func is_attacking() -> bool:
	return _is_attacking and _has_valid_target() and is_target_in_range()


func _move_toward_target_range(delta: float) -> void:
	var to_target := _target.global_position - global_position
	var remaining_distance := to_target.length() - attack_range
	if remaining_distance <= 0.0:
		velocity = Vector2.ZERO
		return

	_set_velocity_toward(to_target, remaining_distance, delta)


func _move_toward_destination(delta: float) -> void:
	var to_destination := _destination - global_position
	var remaining_distance := to_destination.length() - arrival_distance
	if remaining_distance <= 0.0:
		_has_destination = false
		velocity = Vector2.ZERO
		queue_redraw()
		return

	_set_velocity_toward(to_destination, remaining_distance, delta)


func _set_velocity_toward(direction: Vector2, remaining_distance: float, delta: float) -> void:
	if direction.is_zero_approx() or delta <= 0.0:
		velocity = Vector2.ZERO
		return

	var frame_speed := minf(move_speed, remaining_distance / delta)
	velocity = direction.normalized() * frame_speed


func _has_valid_target() -> bool:
	return _target != null and is_instance_valid(_target) and not _target.is_destroyed()


func _process_auto_attack(delta: float) -> void:
	if not _has_valid_target() or not is_target_in_range():
		if _is_attacking:
			_is_attacking = false
			queue_redraw()
		return

	_is_attacking = true
	_attack_cooldown -= delta
	if _attack_cooldown > 0.0:
		return

	_attack_cooldown = maxf(prototype_attack_interval, 0.05)
	_land_attack()


func _land_attack() -> void:
	if not _has_valid_target():
		return

	var attacked_target := _target
	var destroyed := attacked_target.apply_damage(prototype_attack_damage)
	attack_landed.emit(attacked_target, prototype_attack_damage)

	if destroyed:
		target_destroyed.emit(
			attacked_target, attacked_target.get_resource_name(), attacked_target.drop_amount
		)
		clear_target()


func _reset_attack_state() -> void:
	_attack_cooldown = 0.0
	_is_attacking = false


func _draw() -> void:
	if _has_valid_target():
		draw_arc(Vector2.ZERO, attack_range, 0.0, TAU, 96, Color(0.25, 0.95, 1.0, 0.35), 2.0)

	if is_attacking():
		var local_target_position := to_local(_target.global_position)
		var laser_color := _target.get_laser_color()
		draw_line(Vector2.ZERO, local_target_position, laser_color, 4.0)
		draw_circle(local_target_position, 6.0, laser_color)

	if _has_destination:
		var local_destination := to_local(_destination)
		draw_line(Vector2.ZERO, local_destination, Color(0.35, 0.8, 1.0, 0.3), 1.0)
		draw_circle(local_destination, 5.0, Color(0.35, 0.8, 1.0, 0.65))

	var hull_points := PackedVector2Array(
		[Vector2(24.0, 0.0), Vector2(-16.0, -14.0), Vector2(-9.0, 0.0), Vector2(-16.0, 14.0)]
	)
	draw_colored_polygon(hull_points, Color(0.32, 0.86, 1.0))
	draw_polyline(
		PackedVector2Array(
			[
				Vector2(24.0, 0.0),
				Vector2(-16.0, -14.0),
				Vector2(-9.0, 0.0),
				Vector2(-16.0, 14.0),
				Vector2(24.0, 0.0),
			]
		),
		Color(0.85, 0.98, 1.0),
		2.0
	)
	draw_circle(Vector2(-13.0, -8.0), 3.5, Color(1.0, 0.65, 0.2))
	draw_circle(Vector2(-13.0, 8.0), 3.5, Color(1.0, 0.65, 0.2))
