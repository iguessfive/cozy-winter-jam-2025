extends CharacterBody2D

@export var model: Node3D
@export var sprite: Sprite2D

func _ready() -> void:
	if not model:
		model = $SubViewport/DodgerModel

	if not sprite:
		sprite = $Sprite2D

@warning_ignore("unused_parameter")
func _physics_process(delta: float) -> void:
	var x_direction := Input.get_axis("move_left", "move_right")
	var y_direction := Input.get_axis("move_up", "move_down")
	var direction = Vector2(x_direction, y_direction).normalized()

	if direction != Vector2.ZERO:
		model.play_walk_animation()
	else:
		model.animation.pause()

	match direction:
		Vector2.LEFT:
			model.show_going_left()
		Vector2.RIGHT:
			model.show_going_right()
		Vector2.UP:
			model.show_going_up()
		Vector2.DOWN:
			model.show_going_down()
	

	velocity = direction * 300
	move_and_slide()
