extends CanvasLayer

signal scene_loaded(path: StringName)

var path: StringName
var progressValue: float = 0.0

@export var progressBar : ProgressBar
@export var barFillSpeed : int = 20
@export var barFinishSpeed : int = 150

# hide loading screen at start
func _ready() -> void:
	hide()

func load(pathToLoad : StringName):
	# set path and initiate load
	path = pathToLoad
	ResourceLoader.load_threaded_request(path)

# loading screen uses ThreadedResourceLoader, a
# Singleton process that takes multiple frames
func _process(delta: float) -> void:
	if not path: return
	
	# resource loader pushes progress values to the front
	# of a supplied array
	var progress := []
	var status := ResourceLoader.load_threaded_get_status(path, progress)
	
	# if loading is in progress, slowly animate the bar filling
	if status == ResourceLoader.ThreadLoadStatus.THREAD_LOAD_IN_PROGRESS:
		progressValue = progress[0] * 100 # convert to percentage
		progressBar.value = move_toward(progressBar.value, progressValue, delta * barFillSpeed)
		
	# if loading is complete, speed up the progress bar,
	# then wait for it to finish filling, then signal
	if status == ResourceLoader.ThreadLoadStatus.THREAD_LOAD_LOADED:
		progressBar.value = move_toward(progressBar.value, 100.0, delta * barFinishSpeed)
		
		
		if progressBar.value >= 99.0:
			scene_loaded.emit(path)
			progressBar.value = 0
		
		
		
		
