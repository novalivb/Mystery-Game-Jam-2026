class_name Level extends Node3D

@onready var mainCamera : TrackingCamera = $TrackingCamera
@onready var player : Player = $Player
@onready var playerSpawnPoint : Marker3D = $SpawnPoint
@onready var enemies : Node3D = $Enemies

func _ready() -> void:
	if not player:
		var playerScenePath = ResourceUID.uid_to_path("uid://dubs0v7h0efme")
		var playerScene = load(playerScenePath)
		var node
		if playerScene:
			node = playerScene.instantiate()
		if node is Player:
			player = node
			player.position = Vector3(0, -50, 0) # added because if a guard was looking at 0,0,0 it would target the player for one frame before the player moved to spawnpoint
			add_child(player)
			mainCamera.target = player
		else:
			printerr("Invalid Player Scene ID")
			return
			
	if playerSpawnPoint:
		player.global_transform = playerSpawnPoint.global_transform
	
	if mainCamera:
		player.camera = mainCamera
	
	# scan enemies node for guards and connect their player captured signal
	if enemies:
		for child in enemies.get_children():
			if child is Guard:
				child.targetTimeout.connect(_on_guard_target_timeout)

## triggered whenever a guard captures a player
func _on_guard_target_timeout(_target):
	await get_tree().create_timer(2).timeout
	get_tree().quit()
