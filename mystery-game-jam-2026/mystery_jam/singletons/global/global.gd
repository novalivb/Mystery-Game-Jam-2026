extends Node

var player

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("quit_game"):
		get_tree().quit()
	if event.is_action_pressed("reload_current_scene"):
		get_tree().reload_current_scene()

func register_player(player_):
	player = player_
	
func return_to_start_menu():
	SceneManager.load_scene("uid://c78sjn87knnwu")
	HUD.interactionBar.deactivate()
	
	
	
	
	
