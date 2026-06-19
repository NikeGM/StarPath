extends Node2D

const PLAYER_SHIP_SCRIPT = preload("res://scripts/player/player_ship.gd")
const PROTOTYPE_TARGET_SCRIPT = preload("res://scripts/targets/prototype_target.gd")
const TARGET_GROUP := "prototype_targets"

var _selected_target: PROTOTYPE_TARGET_SCRIPT = null
var _last_status_text := ""
var _last_event_status := ""
var _resource_counts := {
	"Ferrite": 0,
	"Prismite": 0,
	"Neurocores": 0,
}

@onready var _player_ship: PLAYER_SHIP_SCRIPT = $PlayerShip
@onready var _status_label: Label = $UI/StatusLabel
@onready var _resource_label: Label = $UI/ResourceLabel


func _ready() -> void:
	_player_ship.attack_landed.connect(_on_player_ship_attack_landed)
	_player_ship.target_destroyed.connect(_on_player_ship_target_destroyed)
	_refresh_resources()
	_refresh_status()


func _process(_delta: float) -> void:
	_refresh_status()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mouse_event := event as InputEventMouseButton
		if mouse_event.button_index == MOUSE_BUTTON_LEFT and mouse_event.pressed:
			_handle_screen_press(mouse_event.position)
	elif event is InputEventScreenTouch:
		var touch_event := event as InputEventScreenTouch
		if touch_event.pressed:
			_handle_screen_press(touch_event.position)


func _handle_screen_press(screen_position: Vector2) -> void:
	var world_position := _screen_to_world(screen_position)
	var target := _find_target_at(world_position)

	if target != null:
		_select_target(target)
	else:
		_move_to_empty_space(world_position)

	get_viewport().set_input_as_handled()


func _screen_to_world(screen_position: Vector2) -> Vector2:
	return get_viewport().get_canvas_transform().affine_inverse() * screen_position


func _find_target_at(world_position: Vector2) -> PROTOTYPE_TARGET_SCRIPT:
	var nearest_target: PROTOTYPE_TARGET_SCRIPT = null
	var nearest_distance := INF

	for node in get_tree().get_nodes_in_group(TARGET_GROUP):
		var target := node as PROTOTYPE_TARGET_SCRIPT
		if target == null or not target.contains_world_point(world_position):
			continue

		var distance := target.global_position.distance_to(world_position)
		if distance < nearest_distance:
			nearest_distance = distance
			nearest_target = target

	return nearest_target


func _select_target(target: PROTOTYPE_TARGET_SCRIPT) -> void:
	if target.is_destroyed():
		return

	_last_event_status = ""
	if _selected_target != target:
		_clear_selected_target_visual()
		_selected_target = target
		_selected_target.set_selected(true)

	_player_ship.move_into_attack_range(target)
	_refresh_status()


func _move_to_empty_space(world_position: Vector2) -> void:
	_last_event_status = ""
	_clear_selected_target_visual()
	_selected_target = null
	_player_ship.move_to(world_position)
	_refresh_status()


func _clear_selected_target_visual() -> void:
	if _selected_target != null and is_instance_valid(_selected_target):
		_selected_target.set_selected(false)


func _refresh_status() -> void:
	if _status_label == null:
		return

	var status_text := "Tap empty space to move, tap a target to approach."
	if _selected_target != null and is_instance_valid(_selected_target):
		if _selected_target.is_destroyed():
			status_text = _last_event_status
		elif _player_ship.is_attacking():
			status_text = (
				"%s selected: attacking %.0f%%"
				% [
					_selected_target.target_name,
					_selected_target.get_health_ratio() * 100.0,
				]
			)
		elif _player_ship.is_target_in_range():
			status_text = "%s selected: in range" % _selected_target.target_name
		elif _player_ship.is_moving():
			status_text = "%s selected: approaching" % _selected_target.target_name
		else:
			status_text = "%s selected" % _selected_target.target_name
	elif _player_ship.is_moving():
		status_text = "Moving to tapped point"
	elif not _last_event_status.is_empty():
		status_text = _last_event_status

	_set_status(status_text)


func _set_status(status_text: String) -> void:
	if status_text == _last_status_text:
		return

	_status_label.text = status_text
	_last_status_text = status_text


func _refresh_resources() -> void:
	if _resource_label == null:
		return

	_resource_label.text = (
		"Ferrite: %d | Prismite: %d | Neurocores: %d"
		% [
			_resource_counts["Ferrite"],
			_resource_counts["Prismite"],
			_resource_counts["Neurocores"],
		]
	)


func _on_player_ship_attack_landed(_target: PROTOTYPE_TARGET_SCRIPT, _damage: float) -> void:
	_refresh_status()


func _on_player_ship_target_destroyed(
	target: PROTOTYPE_TARGET_SCRIPT, resource_name: String, amount: int
) -> void:
	if not _resource_counts.has(resource_name):
		_resource_counts[resource_name] = 0

	_resource_counts[resource_name] += amount
	_last_event_status = ("%s destroyed: +%d %s" % [target.target_name, amount, resource_name])

	if _selected_target == target:
		_clear_selected_target_visual()
		_selected_target = null

	_refresh_resources()
	_refresh_status()
