extends CharacterBody2D
class_name BulletController

@export var hitboxCollider : CollisionShape2D
@export var knockbackRay : RayCast2D
@export var hitbox : HitboxComponent
@export var explosionRadius := 10
@export var knockbackSteepness : float = 5
var exploding : bool = false
var flying : bool = true
var collidingAreas : Array[Area2D]
var collidingBodies : Array[Node2D]
var attack : Attack
var direction : Vector2
var speed : int
var parried : bool = false
var parrier
@export var postHitMult : float
@export var damage : int
@export var knockback : int

	
func _physics_process(delta: float) -> void:
	checkParried()
	if hitbox.has_overlapping_bodies() && exploding == false:
			collidingBodies = hitbox.get_overlapping_bodies()
			for item in collidingBodies:
				if get_parent() != null:
					if item != get_parent():
						explode()
	if exploding == false:
		velocity = direction * speed
	move_and_slide()
		
func explode():
	velocity *= postHitMult
	print("Bullet Exploding")
	hitboxCollider.shape.radius = explosionRadius
	exploding = true
	flying = false
	collidingAreas = hitbox.get_overlapping_areas()
	applyAttack()
				
func applyAttack():
	attack = Attack.new()
	attack.damage = damage
	attack.knockback_force = knockback
	for item in collidingAreas:
		if item == HitboxComponent:
			item.damage(attack)
		if item.get_parent() is CollisionObject2D && "velocity" in item.get_parent():
			#takes the distance between the center of the projectile and the center of the object
			var knockbackDistance = item.get_parent().global_position - global_position
			var knockbackDirection = knockbackDistance.normalized()
			var knockbackLength = knockbackDistance.length()
			var knockbackScalar = exp(-(knockbackSteepness * (knockbackLength / explosionRadius))) * attack.knockback_force
			var knockbackEffect = knockbackScalar * knockbackDirection
			#print("Knockback Scalar: ", knockbackScalar)
			#print("Knockback effect: ", knockbackEffect)
			#print("Knockback direction: ", knockbackDirection)
			item.get_parent().velocity += knockbackEffect
			#print("Item velocity: ", item.get_parent().velocity)
			#print("knocking back")
			
func parry():
	if not exploding:
		parried = true
		if "mouseDirection" in parrier:
			hitboxCollider.set_collision_mask_value(1, false)
			hitboxCollider.set_collision_mask_value(2, true)
			velocity = parrier.mouseDirection * speed
	
func checkParried():
		if hitbox && hitbox.has_overlapping_areas():
			collidingAreas = hitbox.get_overlapping_areas()
			for item in collidingAreas:
				if item is ParryController:
					parrier = item.get_parent()
					print("parried")
					parry()
