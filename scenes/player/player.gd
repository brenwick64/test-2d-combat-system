class_name Player
extends CharacterBody2D

@onready var input_component: InputComponent = $InputComponent
@onready var movement_component: Node = $MovementComponent
@onready var aiming_component: AimingComponent = $AimingComponent
@onready var animation_component: Node = $AnimationComponent

var speed: float = 100.0

func _physics_process(_delta: float) -> void:
	# invoke component handlers
	var movement_direction: Vector2 = input_component.get_move_vector()
	movement_component.handle_movement(movement_direction, speed)
	
	var aiming_direction: Vector2 = aiming_component._get_aim_direction(self, _delta)
	animation_component.handle_animation(movement_direction, aiming_direction)
	
	# calculate movement (includes delta)
	move_and_slide()
	
	# snap for rendering 2D pixel art
	global_position = global_position.round()
	
