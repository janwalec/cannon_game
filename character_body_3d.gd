
extends CharacterBody3D

@export var speed_character = 10.0

@onready var camera = $Camera3D

func _ready():
	camera.make_current()
	

func _physics_process(delta):
	var direction = Vector2.ZERO

	direction.x = Input.get_axis("ui_left", "ui_right")
	direction.y = Input.get_axis("ui_up", "ui_down")

	velocity.x = direction.x * speed_character
	velocity.z = direction.y * speed_character

	move_and_slide()
