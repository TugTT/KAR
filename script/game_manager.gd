extends Node
@onready var score: Control = $"."




func add_score():
	game_state.score += 100


func _process(delta: float) -> void:
	pass
