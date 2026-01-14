extends Node2D

@export var bulletController : BulletController
@export var animationPlayer : AnimationPlayer
@export var sprite : Sprite2D

func _process(delta: float) -> void:
	if bulletController.exploding:
		animationPlayer.play("explode")
	if bulletController.velocity:
		look_at(bulletController.velocity)
