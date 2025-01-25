extends Control

@onready var animated_sprite: AnimatedSprite2D = %AnimatedSprite
@onready var start_button: Button = %StartButton

func _ready() -> void:
	animated_sprite.play("default")
	get_tree().change_scene_to_file("res://game/dodge_level.tscn")
