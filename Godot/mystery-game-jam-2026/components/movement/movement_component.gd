class_name MovementComponent extends Node

@export var actor : Character2DBase
@export var speed : int = 48
@export var acc : int = 128
@export var dec : int = 256
@export var checkJitter : bool = true

var previousDir := Vector2.ZERO

func move_actor(dir : Vector2, delta: float):
	if not actor: return
		
	if dir:
		dir = dir.normalized()
		actor.velocity = actor.velocity.move_toward(dir * speed, acc * delta)
	else:
		actor.velocity = actor.velocity.move_toward(Vector2.ZERO, dec * delta)
	
	if checkJitter: jitter_check(dir)
	
	actor.move_and_slide()

# Only round the player's position when they begin a new movement direction.
# This aligns their position with the grid to avoid SOME jitter
# Camera jitter can be completely removed by rendering the game in a subviewport,
# which has a shader acting upon it for smooth, subpixel level camera panning
func jitter_check(dir: Vector2):
	if not previousDir == dir:
		previousDir = dir
		if not dir == Vector2.ZERO:
			actor.position.x = round(actor.position.x)
			actor.position.y = round(actor.position.y)
