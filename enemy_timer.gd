extends Node3D

@export var enemy_scene: PackedScene
@export var spawn_range_x: int

@onready var timer = $Timer

func _ready():
	timer.wait_time = 2.0
	timer.timeout.connect(spawn_enemy)
	timer.start()

func spawn_enemy():
	var enemy = enemy_scene.instantiate()
	get_parent().add_child(enemy)
	
	var random_x = randf_range(-spawn_range_x, spawn_range_x)
	enemy.global_position = Vector3(random_x, global_position.y, global_position.z)
	
	print("PRZECIWNIK ZESPAWNOWANY!")
	print("Nazwa: ", enemy.name)
	print("Pozycja: ", enemy.global_position)
