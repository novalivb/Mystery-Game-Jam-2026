extends Node

signal finishedLoading

var latest_scene

func _ready() -> void:
	LoadingScreen.process_mode = Node.PROCESS_MODE_DISABLED
	LoadingScreen.scene_loaded.connect(_on_loading_screen_loaded)


# enable load processing
func load_scene(path: StringName) -> void:
	ScoreTracker.inLoading = true
	LoadingScreen.process_mode = Node.PROCESS_MODE_ALWAYS
	LoadingScreen.show()
	LoadingScreen.load(path)

# add loaded scene to tree
func _on_loading_screen_loaded(path: StringName):
	var scene = ResourceLoader.load_threaded_get(path)
	if not scene: return
	
	var main = get_tree().root.get_node("Main")
	
	# free nodes from previous scene while not deleting the singletons
	var curScene
	if main:
		curScene = main
	else:
		curScene = get_tree().current_scene
	
	for child in curScene.get_children():
		child.queue_free()
	
	# instantiate new scene and add to tree
	latest_scene = scene.instantiate()
	curScene.add_child(latest_scene)
	
	# hide and disable loading screen again
	LoadingScreen.hide()
	LoadingScreen.process_mode = Node.PROCESS_MODE_DISABLED
	
	ScoreTracker.inLoading = false
	
	finishedLoading.emit()
