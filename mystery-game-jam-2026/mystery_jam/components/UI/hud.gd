extends CanvasLayer

@onready var interactionBar : TimedCircularProgressBar = %InteractionBar
@onready var textPopup : TextPopup = $TextPopup


func _ready() -> void:
	interactionBar.hide()
	
func hide_all():
	interactionBar.hide()
	textPopup.hide()

func _on_interaction_bar_drained() -> void:
	interactionBar.hide()

func pop_up_messages(messages_ : Array[String]):
	textPopup.messages = messages_
	textPopup.enter_and_animate()
