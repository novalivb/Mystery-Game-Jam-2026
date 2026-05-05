extends Node

var player

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("quit_game"):
		get_tree().quit()
	if event.is_action_pressed("quit_to_start_menu"):
		return_to_start_menu()
		
	if OS.is_debug_build():
		if event.is_action_pressed("reload_current_scene"):
			get_tree().reload_current_scene()

## Loads the Start Menu
func return_to_start_menu():
	SceneManager.load_scene("uid://be3i01pp7qa16")

func register_player(player_):
	player = player_
	
	
func reset_singletons():
	HUD.hide_all()
	AudioManager.kill_music()
	ScoreTracker.reset()
	Inven.inventory.clear()
	
	
	
