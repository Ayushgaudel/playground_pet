extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var area: Area2D = $Area2D

var speed = 400
var direction = Vector2(1, 0)
var is_dragging = false
var drag_offset = Vector2()
var idle_timer = 0.0
var is_idle = false

var screen_size = Vector2()
var window_size = Vector2(200, 200)
	
func _physics_process(delta: float) -> void:
	if is_idle:
		idle_timer -= delta
		if idle_timer <= 0:
			is_idle= false
			speed = 200
			animated_sprite_2d.play("right_side")
		return

	var window_position = Vector2(DisplayServer.window_get_position())
	window_position += direction * speed * delta

	
	window_position.x = clamp(window_position.x, 0, screen_size.x - window_size.x)
	window_position.y = clamp(window_position.y, 0, screen_size.y - window_size.y)
	DisplayServer.window_set_position(Vector2i(window_position))
	
	if window_position.x <=0 or window_position.x >= screen_size.x - window_size.x:
		direction.x *= -1
		animated_sprite_2d.flip_h = !animated_sprite_2d.flip_h
		maybe_idle()
	if window_position.y <=0 or window_position.y >= screen_size.y - window_size.y:
		direction.y *= -1
		maybe_idle()
		
		
func _ready():
	screen_size = Vector2(DisplayServer.screen_get_size())
	animated_sprite_2d.play("right_side")
	area.input_event.onnect(_on_area_input)
	
func maybe_idle():
	if randf() < 0.3:
		is_idle = true
		idle_timer = randf_range(1.0, 3.0)
		var r = randi() % 3
		if r == 0:
			animated_sprite_2d.play("idle")
			speed = 0
			


func _on_area_input(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			is_dragging = true
			var mouse_pos = Vector2(DisplayServer.mouse_get_position())
			var win_pos = Vector2(DisplayServer.window_get_position())
			drag_offset = mouse_pos - win_pos
		else:
			is_dragging = false
				
	
