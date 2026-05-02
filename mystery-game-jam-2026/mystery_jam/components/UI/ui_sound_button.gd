extends Button

func _ready() -> void:
	pressed.connect(AudioManager.on_ui_button_accepted)
