extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5

@onready var body = $body2/body


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		
		var tempVector = to_global(Vector3(velocity.x, body.position.y, velocity.z))
		body.look_at(tempVector)
		
		#if direction.x == 1:
			#$body2/body.rotation_degrees.y = 0
		#if direction.x == -1:
			#$body2/body.rotation_degrees.y = 180
		#if direction.z == -1:
			#$body2/body.rotation_degrees.y = 90
		#if direction.z == 1:
			#$body2/body.rotation_degrees.y = -90 
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		
						
	move_and_slide()
