extends CharacterBody2D

@export var speed: float = 300.0  # how fast the crab moves

func _physics_process(delta):
	var direction := 0

	if Input.is_action_pressed("move_left"):
		direction -= 1
	if Input.is_action_pressed("move_right"):
		direction += 1

	velocity.x = direction * speed
	velocity.y = 0  # we don’t need vertical movement
	move_and_slide()
