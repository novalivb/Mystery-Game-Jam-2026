class_name TimedCircularProgressBar extends TextureProgressBar

signal filled
signal drained

@export var timeToFill : float = 2
@export var reverse : bool = false


var active : bool = false


func _ready() -> void:
	reset()

func _physics_process(delta: float) -> void:
	if not active: return
	
	if not reverse:
		value += delta / timeToFill
		if value == 1:
			filled.emit()
			print("filled")
			active = false
	else:
		value -= delta / timeToFill
		if value == 0:
			drained.emit()
			print("drained")
			active = false

func activate():
	active = true
	reset()

func reset():
	if reverse:
		value = max_value
	else:
		value = min_value

func reverse_direction():
	reverse = not reverse

func set_fill_time(time: float):
	timeToFill = time
