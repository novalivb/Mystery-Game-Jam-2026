extends Level

@export_multiline("how to move") var howToMove : Array[String]
@export_multiline("how to interact") var howToInteract : Array[String]
@export_multiline("about safe areas") var aboutSafeAreas : Array[String]

func _ready() -> void:
	super._ready()
	
	if not howToMove.is_empty():
		pause_for_dialog(howToMove)

func pause_for_dialog(messages_ : Array[String] = [""]):
	HUD.pop_up_messages(messages_)
	HUD.textPopup.exited.connect(dialog_ended, CONNECT_ONE_SHOT)
	player.process_mode = Node.PROCESS_MODE_DISABLED
	

func dialog_ended():
	player.process_mode = Node.PROCESS_MODE_ALWAYS

func _on_interact_tutorial_trigger_body_entered(body: Node3D) -> void:
	if body is Player:
		pause_for_dialog(howToInteract)


func _on_safe_area_tutorial_trigger_body_entered(body: Node3D) -> void:
	if body is Player:
		pause_for_dialog(aboutSafeAreas)
