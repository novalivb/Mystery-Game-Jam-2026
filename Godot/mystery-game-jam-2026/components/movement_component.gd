class_name MovementComponent extends Node

@export var actor : Character2DBase
@export var speed : int = 2000
@export var acc : int = 200
@export var dec : int = 600

func move_actor(dir : Vector2, delta: float):
	if not actor: return
		
	if dir:
		actor.velocity = actor.velocity.move_toward(dir * speed * delta, acc * delta)
	else:
		actor.velocity = actor.velocity.move_toward(Vector2.ZERO, dec * delta)
		
	actor.move_and_slide()
		
