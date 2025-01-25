class_name SafeZone extends Area2D

func _process(_delta: float) -> void:
	if has_overlapping_areas():
		var area_list = get_overlapping_areas()
		for area in area_list:
			if area.owner is IceBall:
				var body: IceBall = area.owner
				body.iceball_animation.play("hit")
				body.set_physics_process(false)
				body.queue_free()
