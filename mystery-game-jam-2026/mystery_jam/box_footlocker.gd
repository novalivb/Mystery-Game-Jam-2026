extends Interactable
@onready var playback : AnimationPlayer = $AnimationPlayer
@onready var open := false
@export var locked : bool = true
@export var speed_open : float

func _process(delta):
	if locked == false and open == false:
		prompt_message = "Open box"
	if locked == false and open == true:
		prompt_message = "Close box"
func interact():
	if locked == true:
		open = !open
		if open:
			playback.play("box_open", 0 , speed_open)
		locked = !locked
		prompt_message = ""
		return
	if open == true:
			playback.play("box_open", 0, -speed_open, true)
			open = !open
			return
