extends Level

@export_multiline() var guardsDialog : Array[String]

func _on_guards_dialog_trigger_body_entered(body: Node3D) -> void:
	if body is Player:
		pause_for_dialog(guardsDialog)
