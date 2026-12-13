extends Node
var score: float = 0
var game_started: bool = false
func _process(delta):
	if game_started:
		score += 100 * delta
