extends CharacterBody2D


const SPEED = 100.0

var dir = 1

var health = 3

@onready var Rat = $Pele

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	velocity.x += dir * SPEED/10
	if(abs(velocity.x) > SPEED):
		velocity.x = SPEED * dir
	move_and_slide()
	if(dir == 1):
		Rat.flip_h = true
	else:
		Rat.flip_h = false
	
	if velocity.x == 0:
		dir = -dir

func _on_take_dmg_area_entered(area: Area2D) -> void:
	if(area.global_position.x > global_position.x):
		velocity.x = -2000
	else:
		velocity.x = 2000
	
	velocity.y = -100
	
	health -= Global.Stats["ShovelStrength"]
	
	if(health <= 0):
		queue_free()
	Rat.modulate = Color.RED
	await get_tree().create_timer(0.15).timeout
	Rat.modulate = Color.WHITE
