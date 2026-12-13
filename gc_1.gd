extends Area2D

var min_bounds = Vector2(-70, -400)
var max_bounds = Vector2(800, 400)

signal gambleready

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D):
	if body is CharacterBody2D:
		gambleready.emit()
		move_to_random_spot()

func move_to_random_spot() -> void:
	position = Vector2(
		randf_range(min_bounds.x, max_bounds.x),
		randf_range(min_bounds.y, max_bounds.y)
	)
