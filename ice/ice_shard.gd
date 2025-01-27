extends StaticBody2D



@onready var ice_shard_animation: AnimatedSprite2D = %IceShardAnimation
@onready var hit_box: Area2D = %HitBox

func _ready() -> void:
	ice_shard_animation.play("cast")
	hit_box.body_entered.connect(
		_handle_hit
	)
	
func _handle_hit(body):
	if body is Player:
		ice_shard_animation.play("hit")
		var reset_position: Vector2 = Vector2(randf_range(-25, 25), randf_range(0, 600))
		body.global_position = reset_position
		await ice_shard_animation.animation_finished
		queue_free()
