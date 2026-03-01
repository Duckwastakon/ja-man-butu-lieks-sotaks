extends CanvasLayer

@onready var TimerLabel = $Display/Timer
@onready var CashLabel = $Display/Cash
@onready var Anims = $Display/AnimationPlayer
@onready var BigCountdown = $Display/BigCountdown
const GainLoss = preload("res://cash_loss.tscn")

func _ready() -> void:
	Anims.play("FadeOut")

func StartTimer() -> void:
	BigCountdown.visible = true
	Global.Started = false
	for x in 3:
		BigCountdown.add_theme_font_size_override("font_size", 82)
		var tween = create_tween()
		tween.tween_property(BigCountdown, "theme_override_font_sizes/font_size", 72, 1)
		tween.play()
		BigCountdown.text = str(3-x)
		await get_tree().create_timer(1).timeout
	Global.Started = true
	Anims.play("TimerPositioning")
	BigCountdown.visible = false
	var TimeLeft = Global.Stats["FloorTime"]
	TimerLabel.visible = true
	while(TimeLeft > 0 && get_tree().current_scene.name == "MainGame"):
		TimeLeft -= 1
		var Mins = (TimeLeft - TimeLeft%60)/60
		var Secs = TimeLeft%60
		
		if(Secs < 10):
			TimerLabel.text = str(Mins) + ":0" + str(Secs)
		else:
			TimerLabel.text = str(Mins) + ":" + str(Secs)
		if(get_tree()):
			await get_tree().create_timer(1).timeout
	TimerLabel.visible = false
	
	if get_tree().current_scene.name == "MainGame":
		FadeIn()

func FadeIn():
	if(!Global.Started): return
	
	Global.Started = false
	Anims.play("FadeIn")
	await get_tree().create_timer(1).timeout
	Anims.play("Grab")
	await get_tree().create_timer(2).timeout
	Global.Day += 1
	Global.Started = true
	Global.EndRun()

func FadeInOnly():
	Anims.play("FadeIn")

func FadeOut():
	Anims.play("FadeOut")

func UpdateCash(Amount) -> void:
	CashLabel.text = "$" + str(Global.Cash)
	var NewInd = GainLoss.instantiate()
	add_child(NewInd)
	NewInd.global_position = CashLabel.global_position
	NewInd.text = str(Amount)
	if(Amount > 0):
		NewInd.modulate = Color.GREEN
	else:
		NewInd.modulate = Color.RED
	var tween = create_tween()
	
	tween.tween_property(NewInd, "position", NewInd.global_position + Vector2(0, 32), 1)
	
	tween.play()
	
	await get_tree().create_timer(1).timeout
	
	NewInd.queue_free()
