class_name TrackingCamera extends Camera3D
## Tracks the target at all times

@export var target : Node3D

func _ready() -> void:
	pass # Replace with function body.

func _process(_delta: float) -> void:
	if target:
		look_at(target.global_position)
