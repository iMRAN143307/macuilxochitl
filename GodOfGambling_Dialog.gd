extends Sprite2D

const lines: Array[String] = ["Hey there sleepy head!",
  "Yes this is a dream...",
 "huh?",
 "what do you mean who am i ?",
 "well",
 "I am Macuilxochitl. The god of gambling!",
 "i am here to tell you one thing my friend",
 "you might have lost the Pirate Token BUT!",
 "what if instead of grinding fortnite chests you grind REAL MONEY?!",
 "Did you know that over 99% of gamblers stop before they make it RAAIIINNN?",
 "BUT NOT YOU! YOU ARE STRONG! YOU HAVE THAT IRON IN YOU!",
 "GO MAKE ME PROUD! BE PART OF THE 1%",
 "LET'S GO GAAMBLINGGGG"]

func _ready() -> void: 
	call_deferred("_start_intro_dialog")
	

func _start_intro_dialog() -> void:
	DialogManager.start_dialog(global_position, lines)
	
