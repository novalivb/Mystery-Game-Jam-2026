class_name LevelButton extends MenuButton
signal selected

@export var levelsFolderPath : StringName

var popup = get_popup()

func _ready() -> void:
	pressed.connect(AudioManager.on_ui_accepted)
	popup.id_pressed.connect(_on_id_pressed)
	selected.connect(AudioManager.on_ui_accepted)

func _on_id_pressed(id: int) -> void:
	selected.emit()
	var i = popup.get_item_id(id)
	var levelPath : StringName = levelsFolderPath + "level_%d.tscn" %i #res://levels/selectable/level_0.tscn
	#var level = load(levelPath)
	#if level:
		#LoadingScreen.load(levelPath)
	SceneManager.load_scene(levelPath)
	AudioManager.bgMusic.stop()
	
