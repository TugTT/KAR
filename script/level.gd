extends Node2D

var alien_scene: PackedScene = preload("res://KAR/Scene/alien.tscn")
var score: int = 0
func _on_finish_area_2d_body_entered(body: Node2D) -> void:
	print(body)

func _on_alien_timer_timeout() -> void:
	var markers := $AlienStartPositions.get_children()
	if markers.is_empty():
		return
		
	var alien := alien_scene.instantiate() as Area2D
	var pos_marker := markers.pick_random() as Marker2D
	
	$Objects.add_child(alien)
	alien.global_position = pos_marker.global_position
	alien.body_entered.connect(go_to_title)

func go_to_title(body: Node2D) -> void:
	print(body)
