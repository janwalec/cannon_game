class_name Enemy
extends CharacterBody3D

var speed
var max_health
var health

@export var wave_amplitude: float = 0.4
@export var wave_frequency: float = 2.0

var time_passed: float = 0.0

func _ready():
	health = max_health

func _physics_process(delta):
	time_passed += delta

	velocity.x = sin(time_passed * wave_frequency) * wave_amplitude
	velocity.z = speed

	move_and_slide()

	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()

		print("Zderzenie z: ", collider.name)

		if collider.is_in_group("enemy_hitbox"):
			queue_free()
			return
