
extends CharacterBody3D

@export var speed = 5.0

func _physics_process(delta):
	var direction = Vector2.ZERO

	direction.x = Input.get_axis("ui_left", "ui_right")
	direction.y = Input.get_axis("ui_up", "ui_down")

	velocity.x = direction.x * speed
	velocity.z = direction.y * speed

	move_and_slide()
