extends CanvasLayer

@onready var interactionBar : TimedCircularProgressBar = %InteractionBar


func _ready() -> void:
	interactionBar.hide()


func _on_interaction_bar_drained() -> void:
	interactionBar.hide()
