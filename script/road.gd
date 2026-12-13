extends Parallax2D

@export var road_speed: float = 250.0

func _ready():
	autoscroll = Vector2(0, road_speed)
