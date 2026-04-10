## a silly bolt mostly for testing purposes
class_name MagicBolt extends Area2D

@export var timer : Timer
@export var speed : float = 100
@export var direction : Vector2
@export var animationPlayer : AnimationPlayer

@export var damage : int = 5


func set_direction(direction_ : Vector2):
	direction = direction_
	

func _ready() -> void:
	if timer:
		timer.start()
	
		animationPlayer.play("initial")
	await animationPlayer.animation_finished
	animationPlayer.play("loop")
	
func _physics_process(delta: float) -> void:
	var velocity: Vector2 = Vector2.ZERO
	if direction:
		velocity = direction * speed
	rotation = velocity.angle() + deg_to_rad(90)
	position = position.lerp(position + velocity, 1 * delta)
	

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("has_health"):
		body.get_node("Components/HealthComponent").take_damage(damage)
	die()


func die():
	queue_free()


func _on_timer_timeout() -> void:
	die()
