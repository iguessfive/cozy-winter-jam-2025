extends StaticBody2D

@export var damage: int = 1 # remove health point from player
@export var damage_delay: float = 0.5

@export_category("SFX")
@export var sfx_hit: AudioStream
@export var sfx_cast: AudioStream
@export var sfx_warn: AudioStream

var damage_delay_timer: Timer = init_timer(damage_delay)

@onready var ice_shard_animation: AnimatedSprite2D = %IceShardAnimation
@onready var hit_box: Area2D = %HitBox

func _ready() -> void:
	ice_shard_animation.play("cast")
	hit_box.body_entered.connect(
		_handle_hit
	)

func init_timer(duration: float, one_shot: bool = true, autostart: bool = true) -> Timer:
	var timer = Timer.new()
	timer.wait_time = duration
	timer.one_shot = one_shot
	timer.autostart = autostart
	return timer

func _handle_hit(body):
	if body is Player:
		var reset_position: Vector2 = Vector2(randf_range(-25, 25), randf_range(0, 600))
		body.global_position = reset_position
		destroy()

func destroy() -> void:
	ice_shard_animation.play("hit")
	ice_shard_animation.animation_finished.connect(
		func() -> void:
			queue_free()
	)
