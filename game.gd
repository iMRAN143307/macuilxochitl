extends Node2D
var sec_timer = 60
@onready var score_label: Label = $CanvasLayer/Label
var score: int = 0

const lines: Array[String] = ["Hey there sleepy head!",
  "Yes this is a dream...",
 "huh?",
 "what do you mean who am i ?",
 "well",
 "I am Macuilxochitl. The god of gambling!",
 "i am here to tell you one thing my friend",
 "you might have lost the Pirate Token BUT!",
 "what if instead of grinding fortnite chests you grind REAL MONEY?!",
 "Over 99% of gamblers stop before they make it RAAIIINNN!",
 "BUT NOT YOU! YOU ARE STRONG! YOU HAVE THAT IRON IN YOU!",
 "GO MAKE ME PROUD! BE PART OF THE 1%",
 "LET'S GO GAAMBLINGGGG"]

func freeze_game(duration: float) -> void:
	if get_tree().paused:
		return
	get_tree().paused = true
	await get_tree().create_timer(duration).timeout
	get_tree().paused = false

func _ready() -> void:
	for item in lines:
		score_label.text = item
		await freeze_game(1)

func _process(_delta: float) -> void:
	score_label.text = "Score: " + str(Global.score) + "            Status: " + str(Global.status)
