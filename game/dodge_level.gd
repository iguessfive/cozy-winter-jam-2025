extends Node2D

@onready var npc: CharacterBody2D = %NPC

func _ready() -> void:
	npc.dialogue.visible = false
