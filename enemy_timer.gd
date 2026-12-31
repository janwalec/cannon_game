extends Node3D

@export var enemy_scenes: Array[PackedScene]
@export var spawn_range_x: int
@export var min_spawn_distance: float = 3.0

@onready var timer = $Timer

var last_spawn_positions: Array[Vector3] = []

func _ready():
	timer.wait_time = 2.0
	timer.timeout.connect(spawn_enemy)
	timer.start()


func spawn_enemy():
	var enemy_scene = enemy_scenes.pick_random()
	var enemy = enemy_scene.instantiate()

	get_parent().add_child(enemy)

	var random_x = get_random_spawn_x()

	enemy.global_position = Vector3(
		random_x,
		global_position.y,
		global_position.z
	)

	# Zapisujemy pozycję
	last_spawn_positions.append(enemy.global_position)

	# Przechowujemy tylko dwie ostatnie pozycje
	if last_spawn_positions.size() > 2:
		last_spawn_positions.pop_front()

	print("PRZECIWNIK ZESPAWNOWANY!")
	print("Nazwa: ", enemy.name)


func get_random_spawn_x() -> float:
	var random_x: float
	var valid_position = false
	var attempts = 0

	while not valid_position and attempts < 100:
		random_x = randf_range(-spawn_range_x, spawn_range_x)
		valid_position = true

		for pos in last_spawn_positions:
			if abs(random_x - pos.x) < min_spawn_distance:
				valid_position = false
				break

		attempts += 1

	return random_x
