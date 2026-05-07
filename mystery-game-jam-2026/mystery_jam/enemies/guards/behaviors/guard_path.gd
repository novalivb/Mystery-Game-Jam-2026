class_name GuardPath extends Path3D

signal crossedOrigin
signal crossedStop(waitTime : float)

@export var stops : Array[Vector2] ## [Path Progress value, Time to wait]
@export var crossDistanceMax : float = 0.5
@export var loop : bool = true : ## Set loop value of pathFollow child
	set(value):
		loop = value
		if not pathFollow:
			await ready
		pathFollow.loop = value

@onready var pathFollow: PathFollow3D = $PathFollow3D
@onready var remoteTransform : RemoteTransform3D = $PathFollow3D/RemoteTransform3D

var stopIndex : int = 0
var nextStop : Vector2
var previousProgress : float = 0

func _ready() -> void:
	if not stops.is_empty():
		nextStop = stops[stopIndex]

func _physics_process(_delta: float) -> void:
	if stops.is_empty() or not pathFollow: return
	
	
	
	if nextStop == Vector2(curve.get_baked_length(), 0): # if stop is origin
		if pathFollow.progress < crossDistanceMax and pathFollow.progress > pathFollow.progress - crossDistanceMax:
			crossedOrigin.emit()
			nextStop = stops[stopIndex]
		
	#elif abs(pathFollow.progress - nextStop.x) < crossDistanceMax: # if crossed stop, send a wait time
			#crossedStop.emit(nextStop.y)
			#increment_stop_index()
	
	elif not pathFollow.progress == previousProgress:
		if previousProgress < nextStop.x and pathFollow.progress > nextStop.x:
			crossedStop.emit(nextStop.y)
			increment_stop_index()
		
		previousProgress = pathFollow.progress
	
	
func increment_stop_index():
	stopIndex += 1
	if stopIndex >= stops.size():
		stopIndex = 0
		nextStop = Vector2(curve.get_baked_length(), 0)
	else:
		nextStop = stops[stopIndex]
