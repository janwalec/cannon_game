extends CharacterBody3D

@export var speed = 5.0

func _physics_process(delta):
	velocity = Vector3(0, 0, speed)
	move_and_slide()

	for i in range(get_slide_collision_count()):
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()

		print("Zderzenie z: ", collider.name)

		if collider.is_in_group("enemy_hitbox"):
			queue_free()
			return
