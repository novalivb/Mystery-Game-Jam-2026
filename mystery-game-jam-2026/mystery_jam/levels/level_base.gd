class_name Level extends Node3D

@onready var mainCamera : TrackingCamera = $TrackingCamera
@onready var player : Player = $Player
@onready var playerSpawnPoint : Marker3D = $SpawnPoint

func _ready() -> void:
	if not player:
		var playerScenePath = ResourceUID.uid_to_path("uid://dubs0v7h0efme")
		var playerScene = load(playerScenePath)
		var node
		if playerScene:
			node = playerScene.instantiate()
		if node is Player:
			player = node
			add_child(player)
			mainCamera.target = player
		else:
			printerr("Invalid Player Scene ID")
			return
			
	if playerSpawnPoint:
		player.global_transform = playerSpawnPoint.global_transform

	
