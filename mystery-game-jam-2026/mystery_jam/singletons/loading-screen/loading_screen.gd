extends CanvasLayer

signal scene_loaded(path: StringName)

var path: StringName
var progressValue: float = 0.0

@export var progressBar : ProgressBar
@export var barFillSpeed : int = 20
@export var barFinishSpeed : int = 150

@export var indicator : TimedCircularProgressBar

# hide loading screen at start
func _ready() -> void:
	#if indicator:
		#if indicator is TimedCircularProgressBar:
			#indicator.activate()
			#indicator.filled.connect(reverse_indicator)
			#indicator.drained.connect(reverse_indicator)
	hide()

#func reverse_indicator():
	#indicator.reverse_direction()
	#indicator.activate_and_reset()

func load(pathToLoad : StringName):
	# set path and initiate load
	path = pathToLoad
	ResourceLoader.load_threaded_request(path)

# loading screen uses ThreadedResourceLoader, a
# Singleton process that takes multiple frames
func _process(delta: float) -> void:
	if not path: return
	
	# indicate
	
	
	# resource loader pushes progress values to the front
	# of a supplied array
	var progress := []
	var status := ResourceLoader.load_threaded_get_status(path, progress)
	
	# if loading is in progress, slowly animate the bar filling
	if status == ResourceLoader.ThreadLoadStatus.THREAD_LOAD_IN_PROGRESS:
		progressValue = progress[0] * 100 # convert to percentage
		indicator.value = move_toward(indicator.value, progressValue, delta * barFillSpeed)
		
	# if loading is complete, speed up the progress bar,
	# then wait for it to finish filling, then signal
	if status == ResourceLoader.ThreadLoadStatus.THREAD_LOAD_LOADED:
		indicator.value = move_toward(indicator.value, 100.0, delta * barFinishSpeed)
		
		
		if indicator.value >= 99.0:
			scene_loaded.emit(path)
			indicator.value = 0
		
		
