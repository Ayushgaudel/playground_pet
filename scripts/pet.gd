extends Node2D


var speed = 400
var direction = Vector2(1, 0)



var screen_size = Vector2()
var window_size = Vector2(200, 200)
	
func _physics_process(delta: float) -> void:
	var window_position = Vector2(DisplayServer.window_get_position())
	window_position += direction * speed * delta

	DisplayServer.window_set_position(Vector2(window_position))
	

func _ready():
	screen_size = Vector2(DisplayServer.screen_get_size())
	
