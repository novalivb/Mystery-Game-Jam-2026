extends Level

@export_multiline() var playerSpawnDialog : Array[String]
@export_multiline() var openGateDialog : Array[String]
@export_multiline() var lockedDoorDialog : Array[String]
@export_multiline() var keyCollectDialog : Array[String]


func _ready() -> void:
	super._ready()
	
	if playerSpawnDialog:
		pause_for_dialog(playerSpawnDialog)


func _on_trigger_area_body_entered(body: Node3D) -> void:
	if body is Player:
		pause_for_dialog(openGateDialog)


func _on_door_dialog_trigger_body_entered(body: Node3D) -> void:
	if body is Player:
		pause_for_dialog(lockedDoorDialog)


func _on_box_item_collected() -> void:
	pause_for_dialog(keyCollectDialog)
