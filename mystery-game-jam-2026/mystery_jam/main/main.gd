extends Node


func _ready() -> void:
	if get_children().is_empty():
		
		SceneManager.load_scene("res://main/test_scene.tscn")
