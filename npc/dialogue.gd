class_name Dialogue extends Control

@export var dialogue_duration := 4

@onready var animated_sprite: AnimatedSprite2D = %AnimatedSprite
@onready var start_button: Button = %StartButton
@onready var npc_dialogue_box: RichTextLabel = %NPCDialogueBox
@onready var audio_stream_player: AudioStreamPlayer = %AudioStreamPlayer

func _ready() -> void:
	animated_sprite.play("default")
	start_button.pressed.connect(_on_start_button_pressed)
	npc_dialogue_box.visible_ratio = 0
	start_button.disabled = true
	play_dialogue()

func _on_start_button_pressed():
	if SharedData.current_level < 4:
		get_tree().change_scene_to_file("res://game/dodge_level.tscn")
	else: 
		get_tree().change_scene_to_file("res://ui/end_menu.tscn") # end game 

func play_dialogue():
	var tween = create_tween()
	tween.tween_property(npc_dialogue_box, "visible_ratio", 1.0, dialogue_duration)
	tween.finished.connect(func():
		start_button.disabled = false
		)
