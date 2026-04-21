extends Interactable
@onready var playback : AnimationPlayer = $AnimationPlayer
@onready var open := false
@export var locked : bool = true
@export var speed_open : float

func interact():
	if locked == true:
		open = !open
		if open:
			playback.play("gate_open", 0 , speed_open)
		locked = !locked
		return
