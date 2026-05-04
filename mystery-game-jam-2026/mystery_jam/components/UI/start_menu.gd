extends CanvasLayer

@export var music : AudioStream
@export var startLevelPath : StringName
@export var sceneCollection : Array[StringName]

@onready var circleTimer : TimedCircularProgressBar = %CircleTimer
@onready var sceneCollectionSpinbox : SpinBox = %SceneCollectionSpinbox
@onready var debugLevelSelect : HBoxContainer = %DebugLevelSelect
@onready var mainMenu = %MainMenu
@onready var settingsMenu = %SettingsMenu

var timerTime : float
var currentMenu : Menu

func _ready() -> void:
	if mainMenu:
		mainMenu.get_child(0).grab_focus()
		currentMenu = mainMenu
	
	Global.reset_singletons()
	
	if music:
		AudioManager.fadeInBGTrack(music)
	
	if circleTimer:
		timerTime = circleTimer.timeToFill
		circleTimer.activate()
	

	if debugLevelSelect:
		if not OS.is_debug_build():
			debugLevelSelect.hide()
		elif sceneCollectionSpinbox:
			sceneCollectionSpinbox.max_value = sceneCollection.size() - 1

# check for controller inputs, in case no button is focused
func _input(event: InputEvent) -> void:
	var focusOwner = get_viewport().gui_get_focus_owner()
	if focusOwner == null:
		for direction in ["ui_up", "ui_down", "ui_left", "ui_right"]:
			if event.is_action_pressed(direction):
				get_viewport().set_input_as_handled()
				focus()
				break

func focus():
	currentMenu.defaultFocus.grab_focus()

func return_to_main_menu():
	if settingsMenu:
		settingsMenu.hide()
	
	if mainMenu:
		mainMenu.show()
		mainMenu.get_child(0).grab_focus()
		currentMenu = mainMenu
	

func show_settings_menu():
	if mainMenu:
		mainMenu.hide()
		
	if settingsMenu:
		settingsMenu.show()
		settingsMenu.get_child(0).get_child(1).grab_focus()
		currentMenu = settingsMenu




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


func _on_start_button_pressed() -> void:
	ScoreTracker.reset()
	
	# load start level
	if startLevelPath:
		SceneManager.load_scene(startLevelPath)
