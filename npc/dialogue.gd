extends Control

@onready var animated_sprite: AnimatedSprite2D = %AnimatedSprite
@onready var start_button: Button = %StartButton

func _ready() -> void:
	animated_sprite.play("default")
	start_button.pressed.connect(_on_start_button_pressed)

func _on_start_button_pressed():
	get_tree().change_scene_to_file("res://game/dodge_level.tscn")
