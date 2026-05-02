extends CanvasLayer

@export var music : AudioStream
@export var sceneCollection : Array[StringName]

@onready var circleTimer : TimedCircularProgressBar = %CircleTimer
@onready var sceneCollectionSpinbox : SpinBox = %SceneCollectionSpinbox
@onready var debugLevelSelect : HBoxContainer = %DebugLevelSelect
@onready var mainMenu = %MainMenu
@onready var settingsMenu = %Settings

var timerTime : float

func _ready() -> void:
	if mainMenu:
		mainMenu.get_child(0).grab_focus()
	
	AudioManager.kill_music()
	if music:
		AudioManager.fadeInBGTrack(music)
	
	if circleTimer:
		timerTime = circleTimer.timeToFill
		circleTimer.activate()
	
	if sceneCollectionSpinbox:
		sceneCollectionSpinbox.max_value = sceneCollection.size() - 1
	
	if debugLevelSelect:
		if not OS.is_debug_build():
			debugLevelSelect.hide()

func return_to_main_menu():
	if settingsMenu:
		settingsMenu.hide()
	
	if mainMenu:
		mainMenu.show()
	

func show_settings_menu():
	if mainMenu:
		mainMenu.hide()
		
	if settingsMenu:
		settingsMenu.show()




func _on_circle_timer_drained() -> void:
	circleTimer.set_fill_time(0.25)
	circleTimer.reverse_direction()
	circleTimer.activate_and_reset()

func _on_circle_timer_filled() -> void:
	circleTimer.set_fill_time(timerTime)
	circleTimer.reverse_direction()
	circleTimer.activate_and_reset()


func _on_exported_scene_button_pressed() -> void:
	if sceneCollection and sceneCollectionSpinbox:
		if sceneCollectionSpinbox.value >= sceneCollection.size(): return
		
		SceneManager.load_scene(sceneCollection[sceneCollectionSpinbox.value])
		
		AudioManager.bgMusic.stop()


func _on_quit_button_pressed() -> void:
	get_tree().quit()


func _on_settings_button_pressed() -> void:
	show_settings_menu()


func _on_settings_back_button_pressed() -> void:
	return_to_main_menu()
