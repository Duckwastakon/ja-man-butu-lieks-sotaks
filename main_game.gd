extends Node2D


var Rows = 4
var Columns = 4

var rng = RandomNumberGenerator.new()

func _ready() -> void:
	Display.FadeOut()
	var xStart = rng.randi_range(0, 3)
	
	for x in Rows:
		for y in Columns:
			var Scene
			if(x==xStart && y==0):
				Scene = load("res://Zone1/starting_room.tscn")
			else:
				var RandomNum = rng.randi_range(1, 25)
				Scene = load("res://Zone1/"+str(RandomNum)+".tscn")
			
			var NewScene = Scene.instantiate()
			NewScene.global_position = Vector2(640*(x), 352*(y))
			add_child(NewScene)
	
	Display.StartTimer()
