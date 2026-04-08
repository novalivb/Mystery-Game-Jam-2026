## a silly bolt mostly for testing purposes
class_name MagicBolt extends Area2D

@export var timer : Timer
@export var speed : float
@export var direction : Vector2

func _ready() -> void:
	if timer:
		timer.start()
	
func _physics_process(delta: float) -> void:
	position = position.lerp(position + speed * direction, 1 * delta)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("has_health"):
		body.get_node("Components/HealthComponent").take_damage(5)
	die()


func die():
	queue_free()


func _on_timer_timeout() -> void:
	die()
