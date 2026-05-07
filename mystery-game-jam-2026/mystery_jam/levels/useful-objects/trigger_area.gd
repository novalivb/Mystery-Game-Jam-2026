class_name TriggerArea extends Area3D
## simple Area3D which disables itself after being entered

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if body is Player:
		set_deferred("monitoring", false)
