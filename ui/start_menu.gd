extends Control

@onready var start_button: Button = %StartButton
@onready var audio_stream_player: AudioStreamPlayer = %AudioStreamPlayer

@onready var option_button: Button = %OptionButton
@onready var option_menu: Control = %OptionMenu
@onready var ui_start_button_sound: AudioStreamPlayer = $UIStartButtonSound

func _ready() -> void:
	start_button.pressed.connect(_on_start_button_pressed)
	audio_stream_player.play(SharedData.main_song_offset)
	option_button.pressed.connect(_on_option_button_pressed)
	option_menu.return_button.pressed.connect(_on_option_menu_return_button_pressed)
	start_button.mouse_entered.connect(func():
		ui_start_button_sound.playing = true
		)
	
func _on_start_button_pressed():
	SharedData.main_song_offset = audio_stream_player.get_playback_position()
	get_tree().change_scene_to_file("res://game/rest_level.tscn")
	
func _on_option_button_pressed():
	option_menu.visible = true
	
func _on_option_menu_return_button_pressed():
	option_menu.visible = false
