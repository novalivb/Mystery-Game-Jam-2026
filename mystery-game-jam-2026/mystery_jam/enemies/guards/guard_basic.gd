class_name Guard extends CharacterBody3D

signal detectedTarget(guard: Guard, target)
signal lostTarget(guard: Guard)

@export var debug : bool = false

@onready var model : Node3D = $GuardModel
@onready var emoteMarker : Marker3D = $EmoteMarker

var target : Node3D

func _physics_process(delta: float) -> void:
	if target:
		point_towards(target.global_position)

func point_towards(global_location : Vector3):
	var ignoreY = Vector3(global_location.x, global_position.y, global_location.z)
	look_at(ignoreY)
	
	

func _on_detection_area_body_entered(body: Node3D) -> void:
	if body.is_in_group("hunted_by_guards"):
		detectedTarget.emit(self, body)
		Emote.spawn_emote("exclaimation_appear", emoteMarker)
		target = body

func _on_detection_area_body_exited(body: Node3D) -> void:
	if body.is_in_group("hunted_by_guards"):
		lostTarget.emit(self)
		target = null
