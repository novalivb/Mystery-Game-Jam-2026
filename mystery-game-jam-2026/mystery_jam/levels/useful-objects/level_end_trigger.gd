class_name LevelEndTrigger extends Area3D
## Level End Trigger does one thing and that is load a new level when entered by a player
## Add an LET node ot the scene, give it a collision shape of your choice, then fill in
## the export string with the file path or UID of the level it should take the player to.


@export var levelPathOrUID : StringName = ""

func _on_body_entered(body: Node3D) -> void:
	if body is Player:
		load_level()

func load_level():
	if not levelPathOrUID.is_empty():
		SceneManager.load_scene(levelPathOrUID)
