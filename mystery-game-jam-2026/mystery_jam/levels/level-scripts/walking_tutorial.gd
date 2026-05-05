extends Level

@export_multiline() var playerSpawnDialog : Array[String]

func _ready() -> void:
	super._ready()
	
	if playerSpawnDialog:
		pause_for_dialog(playerSpawnDialog)
