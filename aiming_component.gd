class_name AimingComponent
extends Node

func _get_aim_direction(node2d: Node2D, _delta: float) -> Vector2:
	var mouse_pos: Vector2 = node2d.get_global_mouse_position()
	var direction: Vector2 = (mouse_pos - node2d.global_position).normalized()
	return direction
