extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Display.FadeOut()
	await get_tree().create_timer(1).timeout
	SayText()

var Changing = false
func _physics_process(delta: float) -> void:
	if(Input.is_action_just_pressed("Buy") && !Changing):
		Changing = true
		$AudioStreamPlayer2D.stop()
		Global.Cash -= Global.BossPrice/2
		Display.UpdateCash(-Global.BossPrice/2)
		Display.FadeInOnly()
		await get_tree().create_timer(1).timeout
		if(Global.Lost):
			get_tree().change_scene_to_file("res://start.tscn")
			return
		get_tree().change_scene_to_file("res://shop.tscn")

func SayText():
	var String1 = Global.One
	var String2 = Global.Two
	var String3 = Global.Three
	$AudioStreamPlayer2D.play()
	$Label.text = ""
	for x in String1.length():
		$Label.text = $Label.text + String1.substr(x, 1)
		if(Changing): return
		await get_tree().create_timer(0.05).timeout
	if(Changing): return
	$AudioStreamPlayer2D.stop()
	await get_tree().create_timer(2).timeout
	$AudioStreamPlayer2D.play(1)
	$Label.text = ""
	for x in String2.length():
		$Label.text = $Label.text + String2.substr(x,  1)
		await get_tree().create_timer(0.05).timeout
	$AudioStreamPlayer2D.stop()
	await get_tree().create_timer(2).timeout
	if(Changing): return
	Changing = true
	Global.Cash -= Global.BossPrice/2
	Display.UpdateCash(-Global.BossPrice/2)
	$AudioStreamPlayer2D.play(2)
	$Label.text = ""
	for x in String3.length():
		$Label.text = $Label.text + String3.substr(x, 1)
		await get_tree().create_timer(0.05).timeout
	await get_tree().create_timer(2).timeout
	Display.FadeInOnly()
	await get_tree().create_timer(1).timeout
	if(Global.Lost):
		get_tree().change_scene_to_file("res://start.tscn")
		return
	get_tree().change_scene_to_file("res://shop.tscn")
