extends GuardBehavior
## Turn-Around Guard behavior. Add this as a child to a guard and connect the guard to this behavior.
## Add a top-level Path3D as a child, then add points to it, or connect to one in the world.
## The guard will cycle through all points in the path, looking towards them, but will prioritize looking
## At targets in its detection shape.

@export var points : Path3D
@export var timerTime : float = 5:
	set(value):
		timerTime = value
		if not is_inside_tree():
			await ready
		timer.wait_time = value # update scene's timer when value changed

@onready var timer : Timer = $Timer

var index = 0
var currentDirection : Vector3

func _ready() -> void:
	if not points: return
	if not points.curve.point_count == 0:
		set_currentDirection(0)
		timer.start()
	#if not markers.is_empty():
		#current_marker = markers[0]
	

func _physics_process(delta: float) -> void:
	if not guard or not currentDirection: return
	if guard.target:
		timer.paused = true
		return
		
	timer.paused = false
	guard.lerp_point_at(currentDirection, delta)

## Set direction to next point, looping to first point
func _on_timer_timeout() -> void:
	if points.curve.point_count == 0 or guard == null: return
	
	increment_index()
	set_currentDirection(index)
	

## Increment index, looping
func increment_index():
	index += 1
	if index >= points.curve.point_count:
		index = 0


## Set guard's look-direction to a specific point's global position along the curve
func set_currentDirection(curveIndex : int):
	currentDirection = points.to_global(points.curve.get_point_position(curveIndex))
