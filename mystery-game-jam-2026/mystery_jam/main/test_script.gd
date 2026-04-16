extends Node2D

func _ready() -> void:
	print("Hello, friend")


func _on_button_pressed() -> void:
	SceneManager.load_scene("res://main/test_scene.tscn")
