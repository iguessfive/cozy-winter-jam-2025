class_name IceBall extends CharacterBody2D

var speed:float = 180.0
var pixel_distance := 3.0
var damage:int = 1 

@onready var iceball_animation: AnimatedSprite2D = $IceballAnimation
@onready var hit_box: Area2D = %HitBox


func _ready() -> void:
	iceball_animation.flip_h = true
	set_physics_process(false)
	iceball_animation.play("cast")
	iceball_animation.animation_finished.connect(shoot_iceball)
	hit_box.body_entered.connect(
		_handle_hit
	)
	hit_box.area_entered.connect(func(area):
		if area is SafeZone:
			iceball_animation.play("hit")
			await iceball_animation.animation_finished
			queue_free()
	)
	
func _physics_process(delta: float) -> void:
	velocity = Vector2.LEFT * pixel_distance / delta
	move_and_slide()

func shoot_iceball():
		iceball_animation.flip_h = true
		set_physics_process(true)
		iceball_animation.play("shoot")
		iceball_animation.disconnect("animation_finished", shoot_iceball)
		
func _handle_hit(body):
	if body is Player:
		var reset_position: Vector2 = Vector2(randf_range(-25, 25), randf_range(0, 600))
		body.global_position = reset_position
		iceball_animation.play("hit")
		set_physics_process(false)
		await iceball_animation.animation_finished
		queue_free()
