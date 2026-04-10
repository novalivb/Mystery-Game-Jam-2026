extends RayCast2D
const dist := 16
var dir := Vector2.RIGHT * dist 

func _physics_process(delta: float) -> void:
	dir = Input.get_vector("walk_left", "walk_right", "walk_up", "walk_down").normalized()
	target_position = dir * dist
	print(target_position)
