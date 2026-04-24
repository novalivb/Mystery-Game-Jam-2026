extends CanvasLayer

@export var sceneCollection : Array[StringName]

@onready var circleTimer : TimedCircularProgressBar = %CircleTimer
@onready var sceneCollectionSpinbox : SpinBox = %SceneCollectionSpinbox



func _ready() -> void:
	if circleTimer:
		circleTimer.activate()
	
	if sceneCollectionSpinbox:
		sceneCollectionSpinbox.max_value = sceneCollection.size() - 1


func _on_circle_timer_drained() -> void:
	circleTimer.activate_and_reset()


func _on_exported_scene_button_pressed() -> void:
	if sceneCollection and sceneCollectionSpinbox:
		if sceneCollectionSpinbox.value >= sceneCollection.size(): return
		
		SceneManager.load_scene(sceneCollection[sceneCollectionSpinbox.value])
