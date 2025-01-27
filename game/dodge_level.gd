extends Node2D

var level_2_ice_spawn_limit := 10
var level_3_ice_spawn_wait_time := 0.3
var level_3_ice_spawn_limit := 20

@onready var ice_shards: Node = %IceShards
@onready var iceballs: Node = %Iceballs
@onready var npc: CharacterBody2D = %NPC
@onready var audio_stream_player: AudioStreamPlayer = %AudioStreamPlayer

func _ready() -> void:
	npc.dialogue.visible = false
	audio_stream_player.play(SharedData.battle_music_offset)
	tree_exiting.connect(func():
		SharedData.battle_music_offset = audio_stream_player.get_playback_position()
		)
	
	if SharedData.current_level == 2:
		for ice_caster: IceCaster in ice_shards.get_children():
			ice_caster.max_ice_spell = level_2_ice_spawn_limit
		for ice_caster: IceCaster in iceballs.get_children():
			ice_caster.max_ice_spell = level_2_ice_spawn_limit
	elif SharedData.current_level == 3:
		for ice_caster: IceCaster in ice_shards.get_children():
			ice_caster.max_ice_spell = level_2_ice_spawn_limit
			ice_caster.spawn_time = level_3_ice_spawn_wait_time
		for ice_caster: IceCaster in iceballs.get_children():
			ice_caster.max_ice_spell = level_3_ice_spawn_limit
