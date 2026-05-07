extends GuardBehavior

@export var path : GuardPath
@export var travelSpeed : float = 2

@onready var timer : Timer = $Timer

var guardTargetting : bool = false
var paused : bool = true


# if there is a guard and a path and the guard is not targetting, the guard should be taken by a PathFollow3D
# until it reaches the next stop, if any. Then the next stop should be targetted. Each stop sets a timer for
# and waits for the timer to finish before moving again. The path follow may need connected and disconnected
# when the guard targets something? idk


# make a GuardPath class which extends Path3D, has references to children PathFollow and RemoteTransform, such
# that the beehavior can recognize the node, set and manipulate the remote transform. The remote transform
# update rotation setting can be turned off via guard signal, connected by the behavior to the guard path,
# allowing the guard to look at the player

func _ready() -> void:
	if not guard or not path: return
	
	path.crossedOrigin.connect(_on_guard_path_crossed_origin)
	path.crossedStop.connect(_on_guard_path_crossed_stop)
	
	guard.detectedTarget.connect(_on_guard_detected_target)
	guard.lostTarget.connect(_on_guard_lost_target)
	guard.visionTimeout = true
	
	if not path.remoteTransform:
		await path.ready
	
	path.remoteTransform.remote_path = guard.get_path()
	timer.start(0)

func _physics_process(delta: float) -> void: 
	if not guard or not path or paused: return
	
	path.pathFollow.progress += travelSpeed * delta




func _on_guard_detected_target(_target : Node3D):
	if path:
		path.remoteTransform.update_rotation = false
		timer.paused = true
	paused = true
	
func _on_guard_lost_target():
	if path:
		path.remoteTransform.update_rotation = true # inject tween or lerp back to forward before this
		timer.paused = false
	if timer.is_stopped(): # if not still waiting for a stop timer, continue
		paused = false

func _on_timer_timeout() -> void:
	paused = false

func _on_guard_path_crossed_stop(waitTime : float):
	paused = true
	timer.start(waitTime)

func _on_guard_path_crossed_origin():
	pass
