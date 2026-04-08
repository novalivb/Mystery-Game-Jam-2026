extends Node2D

func _ready() -> void:
	print("Hello, friend")


func _on_button_pressed() -> void:
	SceneManager.load_scene("res://zones/scenes/2d_test_zone.tscn")
