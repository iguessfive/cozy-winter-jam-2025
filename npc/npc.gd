extends CharacterBody2D

var level_dialogue: Dictionary = {
	"level 1": "Welcome traveller, I'm sure you know what to do. DODGE THEE ICE!",
	"level 2": "Well done. But that was only the first level. Can you handle the heat now, or cold?",
	"level 3": "Woah, so you can dodge. Then let's stop playing around. This is MAX difficulty.",
	"end": "You must be the chosen one, spoken about in Legends. You are the one who we have been waiting for. All bow to the dodge master!"
}

@onready var dialogue: Dialogue = %Dialogue

func _ready() -> void:
	if SharedData.current_level == 1:
		dialogue.npc_dialogue_box.text = level_dialogue["level 1"]
	elif SharedData.current_level == 2:
		dialogue.npc_dialogue_box.text = level_dialogue["level 2"]
	elif SharedData.current_level == 3:
		dialogue.npc_dialogue_box.text = level_dialogue["level 3"]
	elif SharedData.current_level == 4:
		dialogue.npc_dialogue_box.text = level_dialogue["end"]
		dialogue.start_button.text = "End Game"
		dialogue.start_button.disabled = true
		get_tree().create_timer(dialogue.dialogue_duration).timeout.connect(func():
			dialogue.start_button.disabled = false
			)
			
	dialogue.start_button.mouse_entered.connect(func():
		if !dialogue.start_button.disabled:
			dialogue.audio_stream_player.play()
		)
