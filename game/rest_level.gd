extends Node2D

@onready var player: Player = %Player
@onready var audio_stream_player: AudioStreamPlayer = %AudioStreamPlayer

func _ready() -> void:
	audio_stream_player.play(SharedData.main_song_offset)
