class_name AnimationComponent
extends Node

@export var animation_player: AnimationPlayer

var last_direction_name: String = "down"

func _get_movement_direction_name(movement_vector: Vector2) -> String:
	if movement_vector == Vector2.ZERO:
		return "idle"
	else:
		return "move"

func _get_aiming_direction_name(aiming_vector: Vector2) -> String:
	if aiming_vector.x > 0:
		return "right"
	elif aiming_vector.x < 0:
		return "left"
	elif aiming_vector.y > 0:
		return "down"
	elif aiming_vector.y < 0:
		return "up"
	else:
		return "up"

func handle_animation(movement_vector: Vector2, aiming_vector: Vector2) -> void:
	var movement_state: String = _get_movement_direction_name(movement_vector)
	var movement_direction: String = _get_aiming_direction_name(aiming_vector)
	animation_player.play(movement_state + "_" + movement_direction)
