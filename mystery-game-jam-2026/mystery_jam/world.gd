extends Node3D
@onready var camera = $"Camera Rig"
var speed = .25
var viewport_resolution
var jumpc = 0
var level = "res://dungeon map/dunegon_map.tres"
func _ready() -> void:
	$GridMap

func _process(delta: float) -> void:
	var forward = camera.transform.basis.z.normalized() * speed
	if Input.is_action_pressed("back"):
		camera.transform.origin += forward
	if Input.is_action_pressed("forward"):
		camera.transform.origin += -forward
	if Input.is_action_pressed("left"):
		camera.transform.origin += forward.cross(Vector3.UP) / 1.5
	if Input.is_action_pressed("right"):
		camera.transform.origin += -forward.cross(Vector3.UP) / 1.5
	if Input.is_action_pressed("Lrotate"):
		camera.rotation_degrees.y += 1
	if Input.is_action_pressed("Rrotate"):
		camera.rotation_degrees.y -= 1
	
func _input(event) -> void:
	if Input.is_action_just_pressed("zoom in"):
		if $"Camera Rig/Camera3D".size > 5:	
			$"Camera Rig/Camera3D".size -= 1
	if Input.is_action_just_pressed("zoom out"):
		if $"Camera Rig/Camera3D".size < 50:	
			$"Camera Rig/Camera3D".size += 1
			
func adjust_viewport():
	viewport_resolution.x = camera.size + 200
	viewport_resolution.y = camera.size + 200
	get_tree().get_root().set_size(Vector2(viewport_resolution.x, viewport_resolution.y))
	
