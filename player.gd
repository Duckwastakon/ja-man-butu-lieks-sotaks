extends CharacterBody2D


const JumpPower = -300

var Dead = false

const Acceleration = 20
const Deceleration = 25

@onready var CooldownBG = $CooldownBG
@onready var Cooldown = $Cooldown
@onready var PlayerSprite = $SpriteSheet

@onready var FallTimer = $FallGrace
@onready var JumpDelay = $JumpGrace
@onready var JumpTimer = $JumpTime
@onready var RunningParticles = $Running

@onready var Animator = $Animations

const JumpPart = preload("res://jump_part.tscn")

var CanJump = false
var WantsJump = false
var Jumping = false

func _ready() -> void:
	if(get_tree().current_scene.name == "Shop"):
		$Camera2D.limit_right = 640
		$Camera2D.limit_bottom = 360
		$Camera2D.zoom = Vector2(1, 1)
		$AudioStreamPlayer2D.stream = load("res://Blocks/shopmusic.wav")
		$AudioStreamPlayer2D.play()
	
	elif(get_tree().current_scene.name == "Tutorial"):
		$Camera2D.limit_right = 1920
		$Camera2D.limit_bottom = 360
		$Camera2D.zoom = Vector2(1, 1)
		$AudioStreamPlayer2D.stream = load("res://Blocks/shopmusic.wav")
		$AudioStreamPlayer2D.play()
	else:
		$Camera2D.limit_right = 2560
		$Camera2D.limit_bottom = 1420

func _physics_process(delta: float) -> void:
	if Dead or !Global.Started:
		return
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		SwingShovel()
	
	$Camera2D.offset = lerp($Camera2D.offset, Vector2.ZERO, delta)
	#var MousePos = get_global_mouse_position()
	#Shovel.look_at(MousePos)
	
	if not is_on_floor():
		Animator.stop()
		Animator.play("Jump")
		if(!Jumping):
			velocity += get_gravity() * delta * 2
			
		FallTimer.start()
		if(FallTimer.paused):
			FallTimer.start()
	else:
		CanJump = true
	
	if Input.is_action_just_pressed("Jump"):
		WantsJump = true
		JumpDelay.stop()
		JumpDelay.start()
	
	if(Input.is_action_just_released("Jump") && velocity.y < 0):
		Jumping = false
	
	if WantsJump && CanJump:
		var NewJumpParticles = JumpPart.instantiate()
		get_parent().add_child(NewJumpParticles)
		NewJumpParticles.global_position = RunningParticles.global_position
		NewJumpParticles.emitting = true
		velocity.y = JumpPower
		Jumping = true
		WantsJump = false
		CanJump = false
		$JumpSFX.play()
		JumpTimer.stop()
		JumpTimer.start()

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		if(direction == 1):
			PlayerSprite.flip_h = false
		else:
			PlayerSprite.flip_h = true
		if(is_on_floor()):
			Animator.play("Running")
		
		$Running2.play()
		RunningParticles.emitting = true
		RunningParticles.direction = Vector2(-direction, 0)
		if(direction == -1 and direction < velocity.x):
			velocity.x = velocity.x/2
		
		if(direction == 1 and direction > velocity.x):
			velocity.x = velocity.x/2
		velocity.x += direction * Acceleration
		if(abs(velocity.x) >= Global.Stats["Speed"]):
			velocity.x = Global.Stats["Speed"]*direction
	else:
		$Running2.stop()
		if(is_on_floor()):
			Animator.play("Idle")
		RunningParticles.emitting = false
		if(abs(velocity.x) <= Global.Stats["Speed"]/10):
			velocity.x = 0
		else:
			velocity.x -= velocity.x / abs(velocity.x) * Deceleration
	
	PlayerSprite.rotation_degrees = velocity.x/Global.Stats["Speed"] * 20
	
	move_and_slide()


func _on_fall_grace_timeout() -> void:
	if(!is_on_floor()):
		CanJump = false


func _on_jump_grace_timeout() -> void:
	WantsJump = false

@onready var Shovel = $Shovel
@onready var ShovelPng = $Shovel/Axe
var CanSwing = true

func SwingShovel() -> void:
	if(!CanSwing):
		return
	
	$Shovel/CollisionShape2D.scale = Vector2(Global.Stats["AttackRange"], 1)
	$Shovel/CollisionShape2D.position = Vector2(20 * Global.Stats["AttackRange"], 1)
	$Shovel/Axe.scale = Vector2(1, 1.5 * Global.Stats["AttackRange"])
	$Shovel/Axe.position = Vector2(20 * Global.Stats["AttackRange"], 1)
	$Shovel/Shake/CollisionShape2D2.scale = Vector2(Global.Stats["AttackRange"], 1)
	$Shovel/Shake/CollisionShape2D2.position = Vector2(20 * Global.Stats["AttackRange"], 1)
	
	CanSwing = false
	var MousePos = get_global_mouse_position()
	ShovelPng.visible = true
	Shovel.monitorable = true
	$Shovel/Shake.monitoring = true
	
	Shovel.look_at(MousePos)
	Shovel.rotation += deg_to_rad(Global.Stats["Rot"])
	#await get_tree().create_timer(0.15).timeout
	
	var tween = create_tween()
	
	tween.tween_property(Shovel, "rotation", Shovel.rotation - deg_to_rad(2*Global.Stats["Rot"]), Global.Stats["ShovelDelay"])
	
	tween.play()
	await get_tree().create_timer(Global.Stats["ShovelDelay"]).timeout
	$Shovel/Shake.monitoring = false
	ShovelPng.visible = false
	Shovel.monitorable = false
	Global.Stats["Rot"] = -Global.Stats["Rot"]
	if(ShovelPng.flip_h):
		ShovelPng.flip_h = false
	else:
		ShovelPng.flip_h = true
	CanSwing = true
	#CooldownBG.visible = true
	#Cooldown.visible = true
	#Cooldown.scale = Vector2(1, 1)
	
	#tween.tween_property(Cooldown, "scale", Vector2(0, 1), Global.Stats["ShovelDelay"])
	
	#tween.play()
	#await get_tree().create_timer(Global.Stats["ShovelDelay"]).timeout
	#CooldownBG.visible = false
	#Cooldown.visible = false
	
	#CanSwing = true
var rng = RandomNumberGenerator.new()

func ScreenShake() -> void:
	$Camera2D.offset += Vector2(rng.randf_range(-2, 2), rng.randf_range(-2, 2))

func _on_jump_time_timeout() -> void:
	Jumping = false


func _on_damage_detector_area_entered(area: Area2D) -> void:
	$DamageDetector.set_deferred("monitoring", false)
	Dead = true
	Display.FadeIn()


func _on_shake_area_entered(area: Area2D) -> void:
	for x in 5:
		#await get_tree().create_timer(0.05).timeout
		ScreenShake()
