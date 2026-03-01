extends StaticBody2D


var rng = RandomNumberGenerator.new()
var Health = 1
var MaxHealth
var Name

@onready var BlockPng = $Dirt1
@onready var OrePng = $Ore
@onready var BreakingPng = $Breaking

const BreakParticles = preload("res://block_breaking_particles.tscn")
const HitSfx = preload("res://hit_sfx.tscn")

func _ready() -> void:
	var RandomNumber1 = rng.randi_range(1, 3)
	BlockPng.texture = load("res://Blocks/Dirt" + str(RandomNumber1) + ".png")
	var AmethystLuck = Global.Stats["AChance"] + 5
	var DiamondLuck = Global.Stats["DChance"]
	var GoldLuck = Global.Stats["GChance"]
	var IronLuck = Global.Stats["IChance"]
	var DirtChance = Global.Stats["DirtChance"]
	
	var RandomNumber = rng.randi_range(1, AmethystLuck+DiamondLuck
	+GoldLuck+IronLuck+DirtChance)
	if RandomNumber<=5:
		queue_free()
	elif RandomNumber<=AmethystLuck:
		Name = "Amethyst"
		OrePng.texture = load("res://Blocks/Diamonds.png")
		OrePng.modulate = Color.PURPLE
		Health = Global.Health[Name]
	elif RandomNumber<=DiamondLuck+AmethystLuck:
		Name = "Diamond"
		OrePng.texture = load("res://Blocks/Diamonds.png")
		Health = Global.Health[Name]
	elif RandomNumber<=GoldLuck+DiamondLuck+AmethystLuck:
		Name = "Gold"
		OrePng.texture = load("res://Blocks/Diamonds.png")
		OrePng.modulate = Color.YELLOW
		Health = Global.Health[Name]
	elif RandomNumber<=IronLuck+GoldLuck+DiamondLuck+AmethystLuck:
		OrePng.texture = load("res://Blocks/Diamonds.png")
		OrePng.modulate = Color.SILVER
		Name = "Iron"
		Health = Global.Health[Name]
	else:
		Name = "Dirt"
		Health = Global.Health[Name]
	MaxHealth = Health


func _on_area_2d_area_entered(area: Area2D) -> void:
	Health -= Global.Stats["ShovelStrength"]
	var NewPart = BreakParticles.instantiate()
	get_parent().add_child(NewPart)
	NewPart.global_position = global_position
	NewPart.emitting = true
	var NewPart2 = HitSfx.instantiate()
	get_parent().add_child(NewPart2)
	NewPart2.global_position = global_position
	if(Health <= MaxHealth/4):
		BreakingPng.texture = load("res://Blocks/Four.png")
	elif (Health <= MaxHealth/3):
		BreakingPng.texture = load("res://Blocks/Three.png")
	elif (Health <= MaxHealth/2):
		BreakingPng.texture = load("res://Blocks/Two.png")
	elif(Health <= MaxHealth/1):
		BreakingPng.texture = load("res://Blocks/One.png")
	
	if(Health <= 0):
		Global.AddCash(Global.Value[Name])
		queue_free()
	
