extends Node2D

@export var weapon_scenes: Array[PackedScene]
var current_weapon: Node2D

func equip_weapon(index: int) -> void:
	if current_weapon:
		current_weapon.queue_free()
	current_weapon = weapon_scenes[index].instantiate()
	$AimPivot/WeaponHolder.add_child(current_weapon)
