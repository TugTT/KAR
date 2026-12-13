extends Node2D
var alien_scene : PackedScene = preload("res://KAR/Scene/alien.tscn")

func _on_finish_area_2d_body_enter(body: Node2D) -> void:
	print(body)

func _on_alien_timer_timeout() -> void:
	var alien = alien_scene.instantiate() as Area2D
	$Objects.add_child(alien)
	var pos_marker = $AlienStartPositions.get_children().pick_random() as Marker2D
	alien.position = pos_marker.position
	alien.connect("body_entered", go_to_title)

func go_to_title(body):
	
	
