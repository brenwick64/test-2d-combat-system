class_name InputComponent
extends Node

signal primary_pressed
signal secondary_pressed

@export var up_action: String = "move_up"
@export var down_action: String = "move_down"
@export var left_action: String = "move_left"
@export var right_action: String = "move_right"

func get_move_vector() -> Vector2:
	var x: float = Input.get_action_strength(right_action) - Input.get_action_strength(left_action)
	var y: float = Input.get_action_strength(down_action) - Input.get_action_strength(up_action)
	return Vector2(x, y)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("primary"):
		primary_pressed.emit()
	elif event.is_action_pressed("secondary"):
		secondary_pressed.emit()
