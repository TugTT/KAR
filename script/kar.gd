extends CharacterBody2D
@onready var screen_size = get_viewport_rect().size
@export var movement_speed: float = 450.0
var character_direction: Vector2

func _physics_process(delta):
	character_direction.x = Input.get_axis("move_left", "move_rigth")
	character_direction.y = Input.get_axis("move_up", "move_down")
	character_direction = character_direction.normalized()


	if character_direction:
		velocity = character_direction * movement_speed
	else:
		velocity = velocity.move_toward(Vector2.ZERO,movement_speed * delta)
	move_and_slide()
	position.x = clamp(position.x, 0.0, screen_size.x)
	position.y = clamp(position.y, 0.0, screen_size.y)
