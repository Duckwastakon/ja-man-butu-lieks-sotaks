extends Node2D

var rng = RandomNumberGenerator.new()

var Item1
var Item2
var Item3

var CurrentItem = 0
var CurrentId = 0

@onready var NameLabel = $Name
@onready var DescriptionLabel = $Power
@onready var PriceLabel = $Price

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Display.UpdateCash(0);
	var RandomNum = rng.randi_range(0, 15)
	Item1 = RandomNum
	RandomNum = rng.randi_range(0, 15)
	Item2 = RandomNum
	RandomNum = rng.randi_range(0, 15)
	Item3 = RandomNum
	
	PlaceItems()

func PlaceItems() -> void:
	$Pedestal1.monitoring = true
	$Pedestal2.monitoring = true
	$Pedestal3.monitoring = true
	
	$Pedestal1/Sprite1.visible = true
	$Pedestal2/Sprite2.visible = true
	$Pedestal3/Sprite3.visible = true
	
	$Pedestal1/Sprite1.texture = load(Global.Items[Item1]["Art"])
	$Pedestal2/Sprite2.texture = load(Global.Items[Item2]["Art"])
	$Pedestal3/Sprite3.texture = load(Global.Items[Item3]["Art"])

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(Input.is_action_just_pressed("Buy") && CurrentItem != 0 && CurrentItem != -1):
		var Needed = Global.Items[CurrentId]["Price"]
		var Pedestal = get_child(CurrentItem-1)
		if(Global.Cash >= Needed):
			$AudioStreamPlayer2D.play()
			Global.Cash -= Needed
			Display.UpdateCash(-Needed)
			Global.Stats[Global.Items[CurrentId]["Stat"]] += Global.Items[CurrentId]["Amount"]
			Pedestal.monitoring = false
			if(Global.Stats["ShovelDelay"] <= 0.1):
				Global.Stats["ShovelDelay"] = 0.1
			
			Pedestal.get_child(1).visible = false
	if(Input.is_action_just_pressed("Buy") && CurrentItem == -1):
		if(Global.Cash >= Global.RerollPrice):
			$Lever/AnimationPlayer.play("Flip")
			Global.Cash -= Global.RerollPrice
			DescriptionLabel.text = "$" + str(Global.RerollPrice)
			
			Display.UpdateCash(-Global.RerollPrice)
			Global.RerollPrice *= 2
			var RandomNum = rng.randi_range(0, 15)
			Item1 = RandomNum
			RandomNum = rng.randi_range(0, 15)
			Item2 = RandomNum
			RandomNum = rng.randi_range(0, 15)
			Item3 = RandomNum
			
			PlaceItems()


func _on_pedestal_1_area_entered(area: Area2D) -> void:
	CurrentId = Item1
	CurrentItem = 1
	
	NameLabel.visible = true
	DescriptionLabel.visible = true
	PriceLabel.visible = true
	PriceLabel.text = "$" + str(Global.Items[CurrentId]["Price"])
	NameLabel.text = Global.Items[CurrentId]["Name"]
	DescriptionLabel.text = Global.Items[CurrentId]["Description"]

func _on_pedestal_1_area_exited(area: Area2D) -> void:
	CurrentItem = 0
	
	PriceLabel.visible = false
	NameLabel.visible = false
	DescriptionLabel.visible = false


func _on_pedestal_2_area_entered(area: Area2D) -> void:
	CurrentId = Item2
	CurrentItem = 2
	
	NameLabel.visible = true
	DescriptionLabel.visible = true
	
	PriceLabel.visible = true
	PriceLabel.text = "$" + str(Global.Items[CurrentId]["Price"])
	NameLabel.text = Global.Items[CurrentId]["Name"]
	DescriptionLabel.text = Global.Items[CurrentId]["Description"]


func _on_pedestal_2_area_exited(area: Area2D) -> void:
	CurrentItem = 0
	
	PriceLabel.visible = false
	NameLabel.visible = false
	DescriptionLabel.visible = false


func _on_pedestal_3_area_entered(area: Area2D) -> void:
	CurrentId = Item3
	CurrentItem = 3
	
	NameLabel.visible = true
	DescriptionLabel.visible = true
	
	PriceLabel.visible = true
	PriceLabel.text = "$" + str(Global.Items[CurrentId]["Price"])
	NameLabel.text = Global.Items[CurrentId]["Name"]
	DescriptionLabel.text = Global.Items[CurrentId]["Description"]


func _on_pedestal_3_area_exited(area: Area2D) -> void:
	CurrentItem = 0
	
	PriceLabel.visible = false
	NameLabel.visible = false
	DescriptionLabel.visible = false


func _on_lever_area_entered(area: Area2D) -> void:
	CurrentItem = -1
	
	NameLabel.visible = true
	DescriptionLabel.visible = true
	
	NameLabel.text = "Reroll items"
	DescriptionLabel.text = "$" + str(Global.RerollPrice)


func _on_lever_area_exited(area: Area2D) -> void:
	CurrentItem = 0
	
	NameLabel.visible = false
	DescriptionLabel.visible = false
