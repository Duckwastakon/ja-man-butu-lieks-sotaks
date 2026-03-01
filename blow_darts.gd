extends CharacterBody2D

var Sight = 200
var CanShoot = true

const BlowDart = preload("res://dart.tscn")

@export var Left = false
func _ready() -> void:
	if(Left):
		$RayCast2D.target_position = Vector2(-200, 0)
		$Mute.flip_h = true

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	move_and_slide()
	
	if($RayCast2D.is_colliding() && CanShoot):
		CanShoot = false
		$Mute.frame = 1
		$AudioStreamPlayer2D.play()
		var NewDart = BlowDart.instantiate()
		add_child(NewDart)
		
		if(Left):
			NewDart.Speed = -400
			NewDart.global_position = global_position - Vector2(32, 0)
		else:
			NewDart.Speed = 400
			NewDart.global_position = global_position + Vector2(32, 0)
		await get_tree().create_timer(5).timeout
		$Mute.frame = 0
		CanShoot = true
