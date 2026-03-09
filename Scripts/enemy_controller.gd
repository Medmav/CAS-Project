extends CharacterBody2D
class_name EnemyController
var isFriendly = false

var bullet = preload("res://Scenes/proto_projectile.tscn")
@export var shootTimer : Timer
@export var detectionArea : Area2D
@export var hitbox : HitboxComponent
@export var visionRay : RayCast2D
var playerDirection : Vector2
var playerLocation : Vector2
var detectedBodies : Array[Node2D]
var seenObject : Node2D
var shooting : bool = false
var readyToShoot : bool = false
var seesTarget : bool = false
var characterInfo : CharacterInfo
@export var bulletSpeed : int

func _physics_process(delta: float) -> void:
	if detectionArea.has_overlapping_bodies():
		detectedBodies = detectionArea.get_overlapping_bodies()
		for item in detectedBodies:
			if item is PlayerController:
				playerLocation = to_local(item.global_position)
				playerDirection = playerLocation.normalized()
				checkVision()
				if readyToShoot && seesTarget:
					shoot(playerDirection, bulletSpeed)
					shooting = true
					print("shooting")
	shooting = false
	if shootTimer.is_stopped() && not readyToShoot:
		shootTimer.start()
	#print("SeesPlayer: ", seesPlayer)
	queue_redraw()
func _on_shoot_timer_timeout() -> void:
	readyToShoot = true
	
func _draw():
	draw_circle(Vector2(0,0), 300, Color.AQUA, false)
	draw_line(Vector2(0,0), playerLocation, Color.YELLOW, 3)
	if seesTarget:
		draw_line(Vector2(0,0), to_local(visionRay.get_collision_point()), Color.DARK_RED, 3)
	else:
		draw_line(Vector2(0,0), to_local(visionRay.get_collision_point()), Color.AQUA, 3)
	
func shoot(direction : Vector2, speed : int):
	var currentBullet = bullet.instantiate()
	add_child(currentBullet)
	currentBullet.direction = direction
	currentBullet.speed = speed
	shooting = true
	readyToShoot = false
	shootTimer.start()
	
func checkVision():
	if visionRay:
		visionRay.target_position = playerLocation
		if visionRay.is_colliding():
			seenObject = visionRay.get_collider()
			if seenObject != null && seenObject is CollisionObject2D && "isFriendly" in seenObject:
				if seenObject.isFriendly == true:
					seesTarget = true
			else: #spawn extra rays to "search" for the target when it loses LOS
				#var visionRay2 : RayCast2D
				#var visionRay3 : RayCast2D
				#var visionRay4 : RayCast2D
				#var visionRay5 : RayCast2D
				seesTarget = false
