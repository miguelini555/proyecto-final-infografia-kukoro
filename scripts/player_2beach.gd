extends CharacterBody2D

const ACCELERATION = 500
const FRICTION = 500
const MAX_SPEED = 100

var input_vector = Vector2.ZERO

func _ready():
	pass

func _physics_process(delta: float) -> void:
	handle_movement(delta)

func handle_movement(delta):
	input_vector = Vector2.ZERO
	
	if Input.is_action_pressed("player2_right"):
		input_vector.x += 1
	if Input.is_action_pressed("player2_left"):
		input_vector.x -= 1
	if Input.is_action_pressed("player2_down"):
		input_vector.y += 1
	if Input.is_action_pressed("player2_up"):
		input_vector.y -= 1
	
	input_vector = input_vector.normalized()
	
	if input_vector != Vector2.ZERO:
		velocity = velocity.move_toward(input_vector * MAX_SPEED, ACCELERATION * delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, FRICTION * delta)
	move_and_slide()
