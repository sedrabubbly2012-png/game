extends CharacterBody2D

# Variables
@export var speed: float = 200.0  # Movement speed
var direction: int = 0

func _physics_process(_delta: float) -> void:
	direction = 0
	
	# Check input
	if Input.is_action_pressed("move_right"):  # Right arrow or D
		direction += 1
	if Input.is_action_pressed("move_left"):   # Left arrow or A
		direction -= 1
	
	# Apply movement
	velocity.x = direction * speed
	velocity.y += 1  # No gravity if you just want side-to-side
	
	# Move the crab
	move_and_slide()
