class_name Player extends CharacterBody2D

var pixel_per_delta_second := 3.0
var max_speed := 0.0: get = get_max_speed
var is_moving : bool = false
var is_audio_active: bool = false

var _delta: float

@onready var player_animation: AnimatedSprite2D = %PlayerAnimation
@onready var audio_stream_player: AudioStreamPlayer = %AudioStreamPlayer


func _physics_process(delta: float) -> void:
	_delta = delta
	var x_direction := Input.get_axis("move_left", "move_right")
	var y_direction := Input.get_axis("move_up", "move_down")
	var direction := Vector2(x_direction, y_direction)
	velocity = direction.normalized() * max_speed
	
	if direction.length() > 0:
		player_animation.play("run")
	else: 
		player_animation.play("idle")
		audio_stream_player.playing = true


	SharedData.player_position = global_position
	
	move_and_slide()

func get_max_speed():
	return pixel_per_delta_second / _delta
