extends CanvasLayer

@export var music : AudioStream
@export var sceneCollection : Array[StringName]

@onready var circleTimer : TimedCircularProgressBar = %CircleTimer
@onready var sceneCollectionSpinbox : SpinBox = %SceneCollectionSpinbox

var timerTime : float

func _ready() -> void:
	AudioManager.kill_music()
	if music:
		AudioManager.fadeInBGTrack(music)
	
	if circleTimer:
		timerTime = circleTimer.timeToFill
		circleTimer.activate()
	
	if sceneCollectionSpinbox:
		sceneCollectionSpinbox.max_value = sceneCollection.size() - 1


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
