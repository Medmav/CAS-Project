extends CharacterBody2D
class_name EnemyController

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
var seesPlayer : bool = false
@export var bulletSpeed : int


func _physics_process(delta: float) -> void:
	if detectionArea.has_overlapping_bodies():
		detectedBodies = detectionArea.get_overlapping_bodies()
		for item in detectedBodies:
			if item is PlayerController:
				playerLocation = to_local(item.global_position)
				playerDirection = playerLocation.normalized()
				checkVision()
				if readyToShoot && seesPlayer:
					shoot(playerDirection, bulletSpeed)
					shooting = true
					print("shooting")
	shooting = false
	if shootTimer.is_stopped() && not readyToShoot:
		shootTimer.start()
	print(seesPlayer)
	queue_redraw()
func _on_shoot_timer_timeout() -> void:
	readyToShoot = true
	
func _draw():
	draw_circle(Vector2(0,0), 300, Color.AQUA, false)
	draw_line(Vector2(0,0), playerLocation, Color.YELLOW, 3)
	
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
			if seenObject == PlayerController:
				seesPlayer = true
			else:
				#var visionRay2 : RayCast2D
				#var visionRay3 : RayCast2D
				#var visionRay4 : RayCast2D
				#var visionRay5 : RayCast2D
				seesPlayer = false
