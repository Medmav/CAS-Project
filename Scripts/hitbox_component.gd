extends Node2D
class_name HitboxComponent

@export var health_component : HealthComponent
@export var isFriendly : bool

func damage(attack: Attack):
	if health_component:
		health_component.damage(attack)
