extends CharacterBody2D

var level_dialogue: Dictionary = {
	"level 1": "Welcome player, I sure you know what to do. DODGE THEE ICE!",
	"level 2": "Well done, player. Well, that was the first level. Can you handle the heat now, or cold.",
	"level 3": "Woah, so you can dodge. Then let's stop playing around. This is MAX difficult.",
}

@onready var dialogue: Control = %Dialogue
