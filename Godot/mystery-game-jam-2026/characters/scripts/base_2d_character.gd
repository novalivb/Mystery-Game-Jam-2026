class_name Character2DBase extends CharacterBody2D

@export var movementComp : MovementComponent

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	# retrieve input directions
	var inputDir : Vector2 = Input.get_vector("walk_left", "walk_right", "walk_up", "walk_down").normalized()

	# call upon movement component to move player
	if movementComp:
		movementComp.move_actor(inputDir, delta)
	
