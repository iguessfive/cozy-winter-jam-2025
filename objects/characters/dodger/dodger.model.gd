extends Node3D

@export var animation: AnimationPlayer

@onready var camera_pivot: Node3D = $CameraPivot


func _ready() -> void:
	if not animation:
		animation = $"3DPrototypeRig".get_node("AnimationPlayer")


func show_going_left() -> void:
	camera_pivot.rotation = Vector3(0, deg_to_rad(90), 0)


func show_going_right() -> void:
	camera_pivot.rotation = Vector3(0, deg_to_rad(-90), 0)


func show_going_up() -> void:
	camera_pivot.rotation = Vector3(0, deg_to_rad(180), 0)


func show_going_down() -> void:
	camera_pivot.rotation = Vector3.ZERO


func show_going_up_left() -> void:
	camera_pivot.rotation = Vector3(0, deg_to_rad(135), 0)


func show_going_up_right() -> void:
	camera_pivot.rotation = Vector3(0, deg_to_rad(-135), 0)


func show_going_down_left() -> void:
	camera_pivot.rotation = Vector3(0, deg_to_rad(45), 0)


func show_going_down_right() -> void:
	camera_pivot.rotation = Vector3(0, deg_to_rad(-45), 0)


func play_walk_animation() -> void:
	animation.play("Walking_A")