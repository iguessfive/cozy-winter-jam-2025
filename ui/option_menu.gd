extends Control

@onready var music_h_slider: HSlider = %MusicHSlider
@onready var sfx_h_slider: HSlider = %SFXHSlider
@onready var return_button: Button = %ReturnButton

func _ready() -> void:
	music_h_slider.value = SharedData.music_volume
	sfx_h_slider.value = SharedData.sfx_volume
		
	music_h_slider.value_changed.connect(_on_music_h_slider_value_changed)
	sfx_h_slider.value_changed.connect(_on_sfx_h_slider_value_changed)
	
func _on_music_h_slider_value_changed(value: float):
	var volume_db := linear_to_db(value)
	var music_bus := AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_db(music_bus, volume_db)
	
	SharedData.music_volume = value
	
func _on_sfx_h_slider_value_changed(value: float):
	var volume_db := linear_to_db(value)
	var sfx_bus := AudioServer.get_bus_index("SFX")
	AudioServer.set_bus_volume_db(sfx_bus, volume_db)
	
	SharedData.sfx_volume = value
