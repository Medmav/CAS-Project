extends CharacterBody2D
class_name BulletController

@export var collisionShape : CollisionShape2D
@export var hitbox : HitboxComponent
@export var explosionRadius := 10
var exploding : bool = false
var flying : bool = true
var collidingAreas : Array[Area2D]
var collidingBodies : Array[Node2D]
var attack : Attack
var direction : Vector2
var speed : int
@export var damage : int
@export var knockback : int

func _physics_process(delta: float) -> void:
	if hitbox:
		if hitbox.has_overlapping_bodies():
			collidingBodies = hitbox.get_overlapping_bodies()
			for item in collidingBodies:
				if get_parent() != null:
					if item != get_parent():
						explode()
	velocity = speed * direction
	move_and_slide()
		
func explode():
	collisionShape.shape.radius = explosionRadius
	exploding = true
	flying = false
	collidingAreas = hitbox.get_overlapping_areas()
	for item in collidingAreas:
		attack = Attack.new()
		attack.damage = damage
		if item == HitboxComponent:
			item.damage(attack)
	queue_free()
	
