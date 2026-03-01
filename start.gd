extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Display.FadeOut()


func _on_play_button_down() -> void:
	$Main/Play.disabled = true
	Display.FadeInOnly()
	
	await get_tree().create_timer(1).timeout
	Global.Lost = false
	Global.Stats = Global.StartingStats
	Global.Cash = 100
	Global.BossPrice = 25
	Global.RerollPrice = 10
	Global.Day = 1
	Global.One = "Oh yes my good employee"
	Global.Two = "Go EARN ME " + str(Global.BossPrice) + "$, Dont EVEN DARE TO FAIl ME"
	Global.Three = "NOW GO MINE"
	get_tree().change_scene_to_file("res://boss_man.tscn")


func _on_controlls_button_down() -> void:
	$AnimationPlayer.play("A")


func _on_back_button_down() -> void:
	$AnimationPlayer.play("B")


func _on_tutorial_button_down() -> void:
	Display.FadeInOnly()
	
	await get_tree().create_timer(1).timeout
	
	get_tree().change_scene_to_file("res://tutorial.tscn")
