extends Level

@export_multiline() var playerSpawnDialog : Array[String]
@export_multiline() var collectedLockpickDialog : Array[String]
@export_multiline() var mobileGuardDialog : Array[String]
@export_multiline() var collectKeyDialog : Array[String]


func _ready() -> void:
	super._ready()
	
	if playerSpawnDialog:
		pause_for_dialog(playerSpawnDialog)

func _on_lock_pick_collected() -> void:
	if collectedLockpickDialog:
		pause_for_dialog(collectedLockpickDialog)

func _on_mobile_guards_dialog_trigger_body_entered(body: Node3D) -> void:
	if body is Player:
		if mobileGuardDialog:
			pause_for_dialog(mobileGuardDialog)


func _on_box_item_collected() -> void:
	if collectKeyDialog:
		pause_for_dialog(collectKeyDialog)
