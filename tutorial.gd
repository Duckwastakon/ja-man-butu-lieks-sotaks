extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Display.FadeOut()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_area_2d_area_entered(area: Area2D) -> void:
	Display.FadeInOnly()
	$Timer.start()


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://start.tscn")
