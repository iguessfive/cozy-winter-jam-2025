extends Control

@onready var resume_button: Button = %ResumeButton
@onready var option_button: Button = %OptionButton
@onready var restart_button: Button = %RestartButton
@onready var exit_button: Button = %ExitButton

func _ready() -> void:
	exit_button.pressed.connect(func():
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		)

func _on_restart_button_pressed() -> void:
	SharedData.current_level = 1
	get_tree().paused = false
	get_tree().change_scene_to_file("res://game/rest_level.tscn")
