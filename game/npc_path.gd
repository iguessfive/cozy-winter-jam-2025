extends Node2D

@export var npc: CharacterBody2D

@onready var start_positon: Marker2D = %StartPositon
@onready var end_position: Marker2D = %EndPosition

func _ready() -> void:
	npc.global_position = start_positon.global_position

func _physics_process(delta: float) -> void:
	var direction := npc.global_position.direction_to(end_position.global_position)
	var distance := npc.global_position.distance_to(end_position.global_position)
	npc.position += distance / 500.0 * direction
	
