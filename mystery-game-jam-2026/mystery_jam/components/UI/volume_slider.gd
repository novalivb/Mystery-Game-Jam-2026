class_name VolumeSlider extends HSlider
## Slider that sets the volume of a given audio bus by name


@export var busName : String

var busIndex : int

func _ready() -> void:
	busIndex = AudioServer.get_bus_index(busName)
	value_changed.connect(_on_value_changed)
	value = AudioServer.get_bus_volume_linear(busIndex)


func _on_value_changed(value_):
	AudioServer.set_bus_volume_linear(busIndex, value_)


func _on_mouse_entered() -> void:
	grab_focus()


func _on_mouse_exited() -> void:
	release_focus()
