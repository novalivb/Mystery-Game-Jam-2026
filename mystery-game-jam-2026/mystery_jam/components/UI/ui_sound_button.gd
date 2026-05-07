extends Button

func _ready() -> void:
	pressed.connect(AudioManager.on_ui_button_accepted)
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)

func _on_mouse_entered():
	grab_focus()

func _on_mouse_exited():
	release_focus()
