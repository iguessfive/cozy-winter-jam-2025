extends Control

@onready var start_button: Button = %StartButton
@onready var audio_stream_player: AudioStreamPlayer = %AudioStreamPlayer

func _ready() -> void:
	start_button.pressed.connect(_on_start_button_pressed)
	audio_stream_player.play(9.0)
	
func _on_start_button_pressed():
	get_tree().change_scene_to_file("res://game/rest_level.tscn")
	
	
