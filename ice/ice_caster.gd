class_name IceballCaster extends Node2D

@export var ice_spell: PackedScene
@export var spawn_time := 0.5
@export var max_ice_spell := 5

var current_number_ice_spell: int = 0

@onready var timer: Timer = %Timer

func _ready() -> void:
	timer.wait_time = spawn_time
	timer.timeout.connect(_on_timer_timeout)
	child_exiting_tree.connect(func(_node):
		current_number_ice_spell -= 1
		)

func _on_timer_timeout():
	if current_number_ice_spell < max_ice_spell:
		var ice_spell_instance = ice_spell.instantiate()
		add_child(ice_spell_instance)
		var random_x_position = randf_range(-50, 50)
		var random_y_position = randf_range(-300, 350)
		var cast_position = Vector2(random_x_position, random_y_position)
		ice_spell_instance.position = cast_position
		current_number_ice_spell += 1
