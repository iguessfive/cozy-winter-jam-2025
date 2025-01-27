extends Control

@onready var rewind_button: Button = %RewindButton
@onready var audio_stream_player: AudioStreamPlayer = %AudioStreamPlayer

func _ready() -> void:
	rewind_button.pressed.connect(_on_rewind_button_pressed)
	audio_stream_player.play(SharedData.main_song_offset)
	
func _on_rewind_button_pressed():
	get_tree().change_scene_to_file("res://ui/start_menu.tscn")
	SharedData.current_level = 1
