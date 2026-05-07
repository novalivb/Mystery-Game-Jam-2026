extends Area3D

signal enemy_distance_changed(distance : float)

var enemies : Array[Guard] = []
var distanceToNearestEnemy : float = -1 :
	set(value):
		distanceToNearestEnemy = value
		enemy_distance_changed.emit(value)
		

func _physics_process(_delta: float) -> void:
	if enemies.is_empty():
		distanceToNearestEnemy = -1
		return
	else:
		distanceToNearestEnemy = get_guard_distance()
	
## For each nearby guard, take the distance to the first one, and replace it with any closer ones
func get_guard_distance():
	var tempDistance = distanceToNearestEnemy
	for i in enemies.size():
		var guardDistance = enemies[i].global_transform.origin.distance_to(global_transform.origin)
		if i == 0:
			tempDistance = guardDistance
			continue
	
		if tempDistance > guardDistance:
			tempDistance = guardDistance
				
	return tempDistance
	


func _on_body_entered(body: Node3D) -> void:
	if body is Guard:
		enemies.append(body)

func _on_body_exited(body: Node3D) -> void:
	if enemies.has(body):
		enemies.erase(body)
		
