extends Interactable
@onready var playback : AnimationPlayer = $AnimationPlayer
@onready var open := false
@export var locked : bool = false
@export var speed_open : float

func _process(_delta):
	if locked == false and open == false or locked == true:
		prompt_message = "open"
	if locked == false and open == true:
		prompt_message = "close"
func interact():
	if locked == false:
		if open == false:
			playback.play("box_open", 0 , speed_open)
			open = true
			return
		if open == true:
			playback.play("box_open", 0, -speed_open, true)
			open = false
			return
	if locked == true:
			locked = false
			playback.play("box_open",0 , 1)
			open = true
			Inven.add_item("res://resources/items/Key.tres")
			return
