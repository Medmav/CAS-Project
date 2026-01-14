extends AnimationPlayer

@export var enemyController : EnemyController
@export var sprite : Sprite2D

func _process(delta: float) -> void:
	if enemyController.shooting: 
		pass
