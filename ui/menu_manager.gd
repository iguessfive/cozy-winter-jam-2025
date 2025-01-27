extends Control

@onready var pause_menu: Control = %PauseMenu
@onready var option_menu: Control = %OptionMenu

func _ready() -> void:
	pause_menu.option_button.pressed.connect(_on_pause_menu_option_button_pressed)
	option_menu.return_button.pressed.connect(_on_option_menu_return_button_pressed)
	
	pause_menu.resume_button.pressed.connect(_on_pause_menu_resume_button_pressed)
	
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_tree().paused = true
		visible = true
	
func _on_pause_menu_option_button_pressed():
	pause_menu.visible = false
	option_menu.visible = true
	
func _on_option_menu_return_button_pressed():
	pause_menu.visible = true
	option_menu.visible = false

func _on_pause_menu_resume_button_pressed() -> void:
	get_tree().paused = false
	visible = false
