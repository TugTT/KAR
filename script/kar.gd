extends CharacterBody2D
@export var Lwidth :float=86
@export var Speed :float =10
var CLane :int =1
func _ready():
	position.x=240+(CLane-1)*Lwidth
func _process(delta):
	if Input.is_action_just_pressed("ui_left"):
		CLane = max(0,CLane -1)
	if Input.is_action_just_pressed("ui_right"):
		CLane = max(2,CLane +1)
	var x = 240 + (CLane - 1) * Lwidth
	position.x = move_toward(
		position.x,
		x,
		speed * 300 * delta
	)
	
