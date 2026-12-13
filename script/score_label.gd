extends Label
var score :int

func _on_score_timer_timeout() -> void:
	score += 1
	$Score/ScoreLabel.text = 'someting'
