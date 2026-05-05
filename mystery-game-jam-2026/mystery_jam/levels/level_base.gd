class_name Level extends Node3D

@export var levelMusic : AudioStream
@export var musicVolLinear : float  = 0.5

@onready var mainCamera : TrackingCamera = $TrackingCamera
@onready var player : Player = $Player
@onready var playerSpawnPoint : Marker3D = $SpawnPoint
@onready var enemies : Node3D = $Enemies

var currentScenario = 0

func _ready() -> void:
	ScoreTracker.start_timer()
	HUD.interactionBar.deactivate()
	Inven.inventory.clear()
	if levelMusic:
		if not AudioManager.bgMusic.stream == levelMusic:
			AudioManager.bgMusic.stop()
			AudioManager.bgMusicBaseVolDB = linear_to_db(musicVolLinear)
			AudioManager.fadeInBGTrack(levelMusic)
		
	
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
		mainCamera.target = player
	
	# scan enemies node for guards and connect their player captured signal
	if enemies:
		for child in enemies.get_children():
			if child is Guard:
				child.targetTimeout.connect(_on_guard_target_timeout)

## disables player processing and score penalty timer to display dialog
func pause_for_dialog(messages_ : Array[String] = [""]):
	ScoreTracker.timeFrozen = true
	HUD.pop_up_messages(messages_)
	HUD.textPopup.exited.connect(dialog_ended, CONNECT_ONE_SHOT)
	player.process_mode = Node.PROCESS_MODE_DISABLED
	
## returns player processing and score penalty timer
func dialog_ended():
	player.process_mode = Node.PROCESS_MODE_ALWAYS
	ScoreTracker.timeFrozen = false


## triggered whenever a guard captures a player
func _on_guard_target_timeout(_target):
	player.process_mode = Node.PROCESS_MODE_DISABLED
	AudioManager.kill_music()
	await get_tree().create_timer(2).timeout
	SceneManager.load_scene(self.scene_file_path)


## Add 1 to scenario count, and then call the scenario
func advance_scenario():
	currentScenario += 1
	currentScenario = clamp(currentScenario, 0, 3)
	Callable(self, "setup_scenario_%d" %currentScenario).call()

func setup_scenario_1():
	pass

func setup_scenario_2():
	pass

func setup_scenario_3():
	pass
