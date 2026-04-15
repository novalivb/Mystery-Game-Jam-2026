extends Interactable
@onready var playback : AnimationPlayer = $AnimationPlayer
@onready var open := false
@export var locked : bool = true
@export var speed_open : float

func open_door():
	if locked == true:
		playback.play("gate_open", 0 , speed_open)
		open = !open
		locked = !locked
		return
