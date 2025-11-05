## Sreach hazards in a line formation based on direction, max_reach and rate.
extends Node2D

@export_file var hazard: String # path to hard
@export var direction: Vector2 = Vector2.DOWN
@export var tile_reach: int = 10 # amount of tiles to reach
@export var tile_size: int = 64 # size of each tile in pixels
@export var init_hazard_count: int = 5 # amount to have on scene at start
@export var max_hazards: int = 10
@export var destroy_thereshold: int = 6 # amount of hazards to keep before removing oldest
@export var spawn_rate: float = 1.0 # hazard spawned per second
@export var destroy_rate: float = 1.0 # hazards removed per second

var spawn_timer := init_timer(spawn_rate)
var destroy_timer := init_timer(destroy_rate)
var spawned_hazards: Array = []
var spawned_points: Array = []

func _ready() -> void:
	if !hazard: # exit if no hazard path set
		push_error("Hazard path not set in LineSpawner")
		return

	for i in init_hazard_count:
		spawn_hazard()

	# dynamically adds or removes hazards as time passes
	add_child(spawn_timer)
	spawn_timer.timeout.connect(spawn_hazard)

	add_child(destroy_timer)
	destroy_timer.timeout.connect(remove_hazard.bind(destroy_thereshold))


func init_timer(rate: float) -> Timer:
	var timer = Timer.new()
	timer.wait_time = 1.0 / rate
	timer.one_shot = false
	timer.autostart = true
	return timer


func spawn_hazard() -> void:
	# don't spawn if at max
	if spawned_hazards.size() >= max_hazards:
		return

	# get random point along line
	var reach: Vector2 = randi_range(0, tile_reach) * direction * tile_size
	var spawn_position: Vector2 = reach # remove decimal˙ places?
	while (spawn_position in spawned_points):
		reach = randi_range(0, tile_reach) * direction * tile_size
		spawn_position = reach

	spawned_points.append(spawn_position)

	# spawn hazard at position
	var hazard_instance: StaticBody2D = load(hazard).instantiate()
	hazard_instance.position = spawn_position
	add_child(hazard_instance)
	spawned_hazards.append(hazard_instance)

	hazard_instance.tree_exited.connect(
		func() -> void:
			spawned_hazards.erase(hazard_instance)
			spawned_points.erase(spawn_position)
	)

func remove_hazard(limit: int) -> void:
	if spawned_hazards.size() > limit:
		var oldest_hazard: StaticBody2D = spawned_hazards.pop_front()
		spawned_points.pop_front()
		oldest_hazard.destroy()
