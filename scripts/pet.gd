extends Node2D
@onready var advice: Label = $advice
@onready var fox: AudioStreamPlayer2D = $fox
@onready var dust: AnimatedSprite2D = $dust
@onready var dust_1: AnimatedSprite2D = $dust1
@onready var walking: AudioStreamPlayer2D = $walking
@onready var sleep: AudioStreamPlayer2D = $sleeping

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var area: Area2D = $Area2D
@onready var bark: AudioStreamPlayer2D = $bark
var chase = false
var speed = 400
var direction = Vector2(1, 0)
var is_dragging = false
var drag_offset = Vector2()
var idle_timer = 0.0
var is_idle = false
var sleep_time = 0.0
var sleeping = false
var screen_size = Vector2()
var window_size = Vector2(500, 500)
## above are all variables


## this is main func
func _physics_process(delta: float) -> void:
	
	if chase:
		DisplayServer.window_set_position(DisplayServer.mouse_get_position() - Vector2i(100, 100))
	if sleep_time > 10:
		if animated_sprite_2d.animation != "sit":
			animated_sprite_2d.play("sit")
			sleep.play()
	if animated_sprite_2d.animation != "sit":
		$sleeping.stop()
	elif not $sleeping.playing:
		$sleeping.play()

		return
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
	if is_dragging:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
			DisplayServer.window_set_position(Vector2i(Vector2(DisplayServer.mouse_get_position()) - drag_offset))
		else:
			is_dragging = false
			animated_sprite_2d.play("sit" if sleeping else "right_side")
		return
		
func _ready():
	screen_size = Vector2(DisplayServer.screen_get_size())
	animated_sprite_2d.play("right_side")
	area.input_event.connect(_on_area_input)
	pet_advice()
func maybe_idle():
	if randf() < 0.3:
		is_idle = true
		idle_timer = randf_range(1.0, 3.0)
		var animations = [ "sit"]
		var chosen = animations.pick_random()
		animated_sprite_2d.play(chosen)
		if chosen == "sit" or chosen == "right_sit":
			$bark.play()
			
## this is for action, command of mouse buttons
func _on_area_input(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		sleeping = not sleeping
		chase = false
		is_dragging = false
		sleep_time = 0.0
		is_idle = false
		speed = 0
		if sleeping:
			animated_sprite_2d.play("sit")
		else:
			animated_sprite_2d.play("right_side")
		return
	if event is InputEventMouseButton and event.double_click:
		chase = not chase
	if event is InputEventMouseButton:
		sleep_time = 0.0
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			is_dragging = true
			is_idle = false
			speed = 250
			animated_sprite_2d.play("right_side")
			animated_sprite_2d.play("jump")
			var mouse_pos = Vector2(DisplayServer.mouse_get_position())
			var win_pos = Vector2(DisplayServer.window_get_position())
			drag_offset = mouse_pos - win_pos
		else:
			is_dragging = false
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
		is_dragging = true
		speed = 400
		sleeping = false
		is_idle= false
		
		chase = false
		drag_offset = Vector2(DisplayServer.mouse_get_position() - DisplayServer.window_get_position())
		animated_sprite_2d.play("jump")
		fox.play()
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.pressed:
		is_idle = true
		idle_timer = 1.0
		animated_sprite_2d.play("jump")
## this func is for giving advice 
func pet_advice():
	while true:
		$advice.text = ["Drink water!", "Go study!", "Sit up straight!", "Work hard!", "Remember your dreams!", "Know your value", "Don't wait for perfect movement!", "Procastination kills"].pick_random()
		$advice.show()
		dust.play()
		await get_tree().create_timer(10).timeout
		$advice.hide()
		await get_tree().create_timer(20).timeout

## this is for walk animation, when pet walks it leaves dusts
func _process(delta):
	var walk = animated_sprite_2d.animation == "right_side"
	$dust1.visible = walk
	if not walk:
		$walking.stop()
	elif not $walking.playing:
		$walking.play()
	if walk:
		
		$dust1.play("dust_animation_2")
		$dust1.modulate.a -= delta * 4
		if $dust1.modulate.a <= 0:
			$dust1.modulate.a = 1.0
	
		
