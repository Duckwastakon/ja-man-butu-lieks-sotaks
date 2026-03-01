extends Node2D

var Health = {
	"Amethyst": 25,
	"Gold": 5,
	"Diamond": 10,
	"Dirt": 2,
	"Iron": 3
}

var Value = {
	"Amethyst": 300,
	"Gold": 50,
	"Diamond": 100,
	"Dirt": 1,
	"Iron": 30
}

var Items = {
	0: {
		"Stat": "AChance",
		"Amount": 5,
		"Sign": "+",
		"Art": "res://ItemSprites/luck.png",
		"Name": "Lucky ore",
		"Description": "Gain a chance for amethyst to spawn",
		"Price": 200
	},
	1: {
		"Stat": "AttackRange",
		"Amount": 1,
		"Sign": "+",
		"Art": "res://ItemSprites/axe (1).png",
		"Name": "Bigger Axe",
		"Description": "Get a longer reaching axe",
		"Price": 300
	},
	2: {
		"Stat": "Speed",
		"Amount": 50,
		"Sign": "+",
		"Art": "res://ItemSprites/coffee.png",
		"Name": "Coffee",
		"Description": "Increased max movement speed",
		"Price": 100
	},
	3: {
		"Stat": "ShovelStrength",
		"Amount": 1,
		"Sign": "+",
		"Art": "res://ItemSprites/dumbbell.png",
		"Name": "Dumbell",
		"Description": "Increase damage dealt to ores",
		"Price": 150
	},
	4: {
		"Stat": "Speed",
		"Amount": 50,
		"Sign": "+",
		"Art": "res://ItemSprites/sodapop.png",
		"Name": "Energy Drink",
		"Description": "Signficantly increase max movement speed",
		"Price": 150
	},
	5: {
		"Stat": "ShovelDelay",
		"Amount": -0.3,
		"Sign": "+",
		"Art": "res://ItemSprites/kolba2.png",
		"Name": "Speed Potion",
		"Description": "Decrease shovel swinging cooldown",
		"Price": 250
	},
	6: {
		"Stat": "Multiplier",
		"Amount": 0.5,
		"Sign": "+",
		"Art": "res://ItemSprites/kolba.png",
		"Name": "Wealth Potion",
		"Description": "Gain a 0.5x multiplier on ore value",
		"Price": 400
	},
	7:{
		"Stat": "DChance",
		"Amount": 5,
		"Sign": "+",
		"Art": "res://ItemSprites/blakc_friday.png",
		"Name": "Black friday",
		"Description": "Significantly increase your chance
		to find diamonds",
		"Price": 250
	},
	8: {
		"Stat": "GChance",
		"Amount": 10,
		"Sign": "+",
		"Art": "res://ItemSprites/danger2.png",
		"Name": "Gold Danger",
		"Description": "Significantly increase your chance
		to find gold",
		"Price": 200
	},
	9: {
		"Stat": "Multiplier",
		"Amount": 10,
		"Sign": "+",
		"Art": "res://ItemSprites/tur.png",
		"Name": "Sign to heaven",
		"Description": "10x your income",
		"Price": 5000
	},
	10: {
		"Stat": "IChance",
		"Amount": 10,
		"Sign": "+",
		"Art": "res://A/ore_detector.png",
		"Name": "Iron detector",
		"Description": "an iron detector,
		makes iron more common",
		"Price": 125
	},
	11: {
		"Stat": "FloorTime",
		"Amount": 10,
		"Sign": "+",
		"Art": "res://A/lighting.png",
		"Name": "Zeuses blessing",
		"Description": "Get to be inside the
		dungeon for 10 more seconds",
		"Price": 400
	},
	12: {
		"Stat": "Rot",
		"Amount": 900,
		"Sign": "+",
		"Art": "res://A/windmill (2).png",
		"Name": "Holy blade",
		"Description": "Nothing may slip past",
		"Price": 10000
	},
	13: {
		"Stat": "AttackRange",
		"Amount": 10,
		"Sign": "+",
		"Art": "res://A/longer_handle_charm.png",
		"Name": "Loooong handle",
		"Description": "Reaches to the heavens",
		"Price": 10000
	},
	14: {
		"Stat": "ShovelStrength",
		"Amount": 3,
		"Sign": "+",
		"Art": "res://A/strength_charm.png",
		"Name": "Hercules Charm",
		"Description": "Strength to beat a big underworld dog",
		"Price": 750
	},
	15: {
		"Stat": "FloorTime",
		"Amount": 5,
		"Sign": "+",
		"Art": "res://A/mystery.png",
		"Name": "Mystery gift",
		"Description": "?",
		"Price": 100
	},
}

var Stats = { 
	"Multiplier": 1,
	"ShovelStrength": 1,
	"FloorTime": 20,
	"ShovelDelay": 0.35,
	"Speed": 250,
	"Rot": 45,
	"AChance": 0,
	"DChance": 1,
	"GChance": 3,
	"IChance": 10,
	"DirtChance": 86,
	"AttackRange": 1
}

var StartingStats = { 
	"Multiplier": 1,
	"ShovelStrength": 1,
	"FloorTime": 20,
	"ShovelDelay": 0.35,
	"Speed": 250,
	"Rot": 45,
	"AChance": 0,
	"DChance": 1,
	"GChance": 3,
	"IChance": 10,
	"DirtChance": 86,
	"AttackRange": 1
}

var Started = true
var Cash = 100
var Day = 1
var RerollPrice = 10

var BossPrice = 25

var One = ""
var Two = ""
var Three = ""

var Lost = false

func AddCash(Amount):
	Cash += Amount * Stats["Multiplier"]
	Display.UpdateCash(Amount)

func EndRun():
	if(Cash >= BossPrice):
		Global.One = "Well well good job"
		Global.Two = "ill be taking that money"
		Global.BossPrice *= 2
		Global.Three = "NOW GO GET ME "+ str(Global.BossPrice) + "$"
		get_tree().change_scene_to_file("res://boss_man.tscn")
	else:
		Global.Lost = true
		Global.One = "You failure"
		Global.Two = "YOU Couldnt get me a small amount of cash"
		Global.Three = "NEVER RETURN. YOUR FIRED"
		get_tree().change_scene_to_file("res://boss_man.tscn")
