extends Node2D

var alien_scene: PackedScene = preload("res://KAR/Scene/alien.tscn")
var zombie_scene: PackedScene = preload("res://KAR/Scene/zombie.tscn")
var score: int = 0

#func _on_finish_area_2d_body_entered(_body: Node2D) -> void:
#	get_tree().change_scene_to_file("res://KAR/Scene/End_screen.tscn")
#	func change_scene():
#		get_tree().change_scene_to_file("res://KAR/Scene/End_screen.tscn")
func change_scene():
	get_tree().change_scene_to_file("res://KAR/Scene/End_screen.tscn")
func _on_alien_timer_timeout() -> void:
	var alien_markers := $AlienStartPositions.get_children()
	
	if not alien_markers.is_empty():
		var alien := alien_scene.instantiate() as Area2D
		var pos_marker := alien_markers.pick_random() as Marker2D
		$Objects.add_child(alien)
		alien.global_position = pos_marker.global_position
		alien.body_entered.connect(go_to_title)
	
	
func go_to_title(body):
	call_deferred("change_scene")
	Global.score = score
	
func _on_score_timer_timeout() -> void:
	score += 1
	$CanvasLayer/Score.text = str(score)


func _on_zombie_timer_timeout() -> void:
	var zombie_markers := $ZombieStartPositions.get_children()
	if not zombie_markers.is_empty():
		var zombie := zombie_scene.instantiate() as Area2D
		var pos_marker := zombie_markers.pick_random() as Marker2D
		$Objects.add_child(zombie)
		zombie.global_position = pos_marker.global_position
		zombie.body_entered.connect(go_to_title)
