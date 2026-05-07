class_name Guard extends CharacterBody3D

signal detectedTarget(target)
signal lostTarget
signal targetTimeout(target)

@export var debug : bool = false
@export var alertSound : AudioStreamPlayer3D
@export var catchSound : AudioStreamPlayer3D
@export var visionTimeout : bool = false


@onready var model : Node3D = $GuardModel
@onready var emoteMarker : Marker3D = $EmoteMarker
@onready var emoteDespawnTimer : Timer = $EmoteDespawnTimer
@onready var refocusTimer : Timer = $RefocusTimer
@onready var sightCheck : RayCast3D = $DetectionArea/SightCheck

var active := true

var target : Node3D
var canSeeTarget : bool = false
var timeDetected : float = 0
#var timeOutOfSight : float = 0
var targetCaught : bool = false

var guardAwarenessPenalty : float = 0 ## applied to MAX TIME DETECTED while the interaction bar is active or the player is too close

const AWARENESS_DISTANCE_THRESHOLD : float = 3
const MAX_TIME_DETECTED : float = 5

func _physics_process(delta: float) -> void:
	if target and active:
		if target_in_awareness_range() or HUD.interactionBar.active:
			guardAwarenessPenalty = 3
		else: guardAwarenessPenalty = 0
		
		
		
		set_target_spotted(check_target_sight())
		
		if canSeeTarget and not targetCaught:
			timeDetected += delta
			if timeDetected >= MAX_TIME_DETECTED - guardAwarenessPenalty:
				catch_target()
			lerp_point_at(target.global_transform.origin, delta)
		
		if not canSeeTarget:
			timeDetected = 0
			if not visionTimeout:
				emoteDespawnTimer.stop()
				kill_emotes()
		
		

func target_in_awareness_range():
	return target.global_position.distance_squared_to(global_position) < pow(AWARENESS_DISTANCE_THRESHOLD, 2)

func check_target_sight():
	sightCheck.target_position = sightCheck.to_local(target.global_transform.origin + Vector3(0, 1, 0))
	if sightCheck.is_colliding():
		return sightCheck.get_collider() == target
	return false


## Lerp y rotation towards target position
func lerp_point_at(targetPosition, delta):
	var direction = global_transform.origin.direction_to(targetPosition)
	rotation.y = lerp_angle(rotation.y, atan2(direction.x, direction.z) + PI, 5 * delta)


## Set the target, stop the timer, and emote if needed
func _on_detection_area_body_entered(body: Node3D) -> void:
	if body.is_in_group("hunted_by_guards"):
		target = body

## Free the target, and the emotes
func _on_detection_area_body_exited(body: Node3D) -> void:
	if body.is_in_group("hunted_by_guards"):
		timeDetected = 0
		emoteDespawnTimer.start()

func _on_refocus_timer_timeout() -> void:
	pass # Replace with function body.
	
func spot_target():
	emoteDespawnTimer.start()
	detectedTarget.emit(target)
	if emoteMarker.get_children().size() == 0:
		alertSound.play()
		Emote.spawn_emote(
			"question_appear",
			emoteMarker,
			-1,
			Color(randf_range(0, 1), randf_range(0, 1), randf_range(0, 1), 1.0))

func lose_target():
	emoteDespawnTimer.stop()
	lostTarget.emit()
	set_target_spotted(false)
	target = null
	
func catch_target():
	active = false
	targetCaught = true
	kill_emotes()
	await emoteMarker.get_child(0).tree_exited
	catchSound.play()
	AudioManager.kill_music()
	Emote.spawn_emote(
		"exclaimation",
		emoteMarker,
		-1,
		Color(1.0, 0.0, 0.0, 1.0)
	)
	
	targetTimeout.emit(target)
	

func kill_emotes():
	for child in emoteMarker.get_children():
		if child:
			Emote.exit_queue.erase(child)
			child.queue_free()

func _on_emote_despawn_timer_timeout() -> void:
	kill_emotes()
	lose_target()


func set_target_spotted(to : bool):
	canSeeTarget = to
	if canSeeTarget:
		spot_target()
