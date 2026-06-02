extends Node2D

@onready var sprite: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func attack():
	animation_player.play("slash_left")

func _physics_process(delta: float) -> void:
	rotation_degrees = round(rotation_degrees)
