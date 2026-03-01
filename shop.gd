extends Node2D

func _ready() -> void:
	Display.FadeOut()
	$BossAsked.text = "Money
	needed
	$" + str(Global.BossPrice)
	$DayMarker.text = "Day: " + str(Global.Day)
func _on_area_2d_area_entered(area: Area2D) -> void:
	Display.FadeInOnly()
	await get_tree().create_timer(1).timeout
	get_tree().change_scene_to_file("res://main_game.tscn")
