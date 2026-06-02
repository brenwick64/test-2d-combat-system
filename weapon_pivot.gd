extends Node2D

@onready var weapon_holder: Node2D = $WeaponHolder

func _process(_delta: float) -> void:
	look_at(get_global_mouse_position())
	
	var facing_left: bool = abs(rotation_degrees) > 90.0
	#weapon_holder.scale.y = -1.0 if facing_left else 1.0
	
	queue_redraw()

func _draw() -> void:
	# aim direction line
	draw_line(Vector2.ZERO, Vector2(40, 0), Color.GREEN, 2.0)
	
	# arc showing the swing range (-45 to +45 degrees)
	draw_arc(Vector2.ZERO, 30.0, deg_to_rad(-45), deg_to_rad(45), 32, Color.YELLOW, 1.0)
	
	# dot at origin so you can see the pivot point
	draw_circle(Vector2.ZERO, 3.0, Color.RED)
	
	# small tick at the end of the aim line
	draw_circle(Vector2(40, 0), 2.0, Color.GREEN)
