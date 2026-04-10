class_name Rock extends StaticBody2D

@export var debug : bool = false
@export var healthComp : HealthComponent
@export var deathSound : AudioStreamPlayer2D
@export var animPlayer : AnimationPlayer

var dead : bool = false ## if rock is dead or not

## damaged
func _on_health_component_hp_lost(amt: int) -> void:
	if debug: print("Rock took %d damage" %amt)

## killed
func _on_health_component_hp_drained(amt: int) -> void:
	if debug: print("Rock destroyed by a %d damage blow" %amt)
	die()

## healed
func _on_health_component_hp_gained(amt: int) -> void:
	if debug: print("Rock healed by %d points" %amt)

## fully healed
func _on_health_component_hp_filled(amt: int) -> void:
	if debug: print("Rock healed to full by %d points" %amt)

## resisted damage
func _on_health_component_resisted() -> void:
	if debug: print("Rock resisted damage")


## play death animation, sound, and then kill node
func die() -> void:
	if dead: return
	dead = true
	set_collision_layer_value(2, false)
	set_collision_layer_value(3, false)
	deathSound.play()
	animPlayer.play("die")
	await animPlayer.animation_finished
	queue_free()
