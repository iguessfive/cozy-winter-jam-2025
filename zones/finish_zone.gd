class_name FinishZone extends Area2D

func _process(_delta: float) -> void:
	if has_overlapping_bodies():
		var body_list = get_overlapping_bodies()
		for body in body_list:
			if body is Player:
				SharedData.current_level += 1
				get_tree().change_scene_to_file("res://game/rest_level.tscn")
