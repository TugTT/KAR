extends Control

func _ready() -> void:
	$"Game over".text = str(Global.score)
