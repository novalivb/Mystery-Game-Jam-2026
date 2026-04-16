extends Node


func _ready() -> void:
	if get_children().is_empty():
		
		SceneManager.load_scene("res://test_scene.tscn")
