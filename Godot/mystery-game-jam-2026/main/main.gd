extends Node

@export_category("debug")
@export var debugScene : PackedScene
@export var skipTitle : bool = true

@export_category("Else")


func _ready() -> void:
	if not skipTitle or (not OS.is_debug_build()):
		SceneManager.load_scene("res://test_scene.tscn")
	else:
		SceneManager.load_scene(debugScene.resource_path)
