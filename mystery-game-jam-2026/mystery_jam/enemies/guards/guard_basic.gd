class_name Guard extends CharacterBody3D

signal detectedTarget(guard: Guard, target)
signal lostTarget(guard: Guard)

@export var debug : bool = false

@onready var model : Node3D = $GuardModel
@onready var emoteMarker : Marker3D = $EmoteMarker
@onready var emoteDespawnTimer : Timer = $EmoteDespawnTimer

var target : Node3D

func _physics_process(delta: float) -> void:
	if target: # lerp y rotation towards target
		lerp_point_at(target.global_transform.origin, delta)

func lerp_point_at(targetPosition, delta):
	var direction = global_transform.origin.direction_to(targetPosition)
	rotation.y = lerp_angle(rotation.y, atan2(direction.x, direction.z) + PI, 5 * delta)


## Set the target, stop the timer, and emote if needed
func _on_detection_area_body_entered(body: Node3D) -> void:
	if body.is_in_group("hunted_by_guards"):
		emoteDespawnTimer.stop()
		detectedTarget.emit(self, body)
		if emoteMarker.get_children().size() == 0:
			Emote.spawn_emote("question_appear", emoteMarker, -1, Color(randf_range(0, 1), randf_range(0, 1), randf_range(0, 1), 1.0))
		target = body

## Free the target, and the emotes
func _on_detection_area_body_exited(body: Node3D) -> void:
	if body.is_in_group("hunted_by_guards"):
		lostTarget.emit(self)
		emoteDespawnTimer.start()
		target = null

func kill_emotes():
	for child in emoteMarker.get_children():
		if child:
			child.queue_free()

func _on_emote_despawn_timer_timeout() -> void:
	kill_emotes()
