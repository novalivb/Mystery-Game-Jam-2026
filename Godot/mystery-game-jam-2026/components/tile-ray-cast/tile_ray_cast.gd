extends RayCast2D
const dist := 15
var dir := Vector2.RIGHT * dist
var previousDir := Vector2.ZERO

signal target_changed(globalPosition : Vector2)

@export var offset : Vector2i


func _physics_process(delta: float) -> void:
	dir = Input.get_vector("walk_left", "walk_right", "walk_up", "walk_down").normalized()
	
	if not previousDir == dir:
		previousDir = dir
	if not dir == Vector2.ZERO:
		set_target_direction(dir)

func set_target_direction(dir_ : Vector2 = Vector2.RIGHT):
	target_position = dir_ * dist
	target_changed.emit(global_position + target_position)
	
