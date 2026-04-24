extends Interactable
@onready var playback : AnimationPlayer = $AnimationPlayer
@onready var action_timer = $"../../HUD/TimedInteractionProgressBar"
@onready var open := false
@export var locked : bool = true
@export var speed_open : float

func interact():
	if locked:
		unlock()
func unlock():
	if not action_timer: return
	action_timer.show()
	action_timer.activate()
	await action_timer.filled
	action_timer.hide()
	locked = !locked
	open = !open
	playback.play("gate_open", 0 , speed_open)
	
