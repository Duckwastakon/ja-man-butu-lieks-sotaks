extends CharacterBody2D


var Speed = 10;


func _physics_process(delta: float) -> void:
	velocity.x = Speed
	move_and_slide()
	if velocity.x == 0:
		Speed = 0
		$ColorRect.visible = false
		$CollisionShape2D2.disabled = true
		await get_tree().create_timer(0.15).timeout
		queue_free()
		
