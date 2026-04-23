class_name TimedCircularProgressBar extends TextureProgressBar

signal filled
signal drained

@export var timeToFill : float = 4
@export var reverse : bool = false


var active : bool = false


func _ready() -> void:
	max_value = timeToFill
	reset()

func _physics_process(delta: float) -> void:
	if not active: return
	
	if not reverse:
		value += delta
		if value == max_value:
			filled.emit()
			print("filled")
			active = false
	else:
		value -= delta
		if value == min_value:
			drained.emit()
			print("drained")
			active = false
			reverse_direction()
			hide()

func activate():
	active = true
	#reset()

func reset():
	if reverse:
		value = max_value
	else:
		value = min_value

func reverse_direction():
	reverse = not reverse

func set_fill_time(time: float):
	timeToFill = time
	max_value = time 
