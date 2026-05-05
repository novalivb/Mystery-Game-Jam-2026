extends Interactable
@onready var playback : AnimationPlayer = $AnimationPlayer
@onready var openSFX : AudioStreamPlayer3D = $GateOpenSFX
@onready var action_timer : TimedCircularProgressBar = HUD.interactionBar
@onready var open := false
@export var locked := true
@export var speed_open : float = 1
@export var need_key : bool
@export var key_id : String
func _ready() -> void:
	if need_key:
		prompt_message = "key needed"
	else:
		if locked:
			prompt_message = "locked"
		else:
			prompt_message = "open?"
func _physics_process(delta: float) -> void:
	if need_key == true and Inven.inventory.has(key_id) == false:
		prompt_message = "key needed"
	else:
		if locked:
			if Inven.inventory.has(key_id):
				prompt_message = "unlock?"
			elif Inven.inventory.has("Lockpick"):
				prompt_message = "pick lock? "
func interact():
	if locked:
		if need_key:
			if Inven.inventory.has(key_id):
				_opened()
			else:
				prompt_message = "key needed"
		else:
			if Inven.inventory.has("Lockpick"):
				unlock()
			else:	
				prompt_message = "if only you had some way to pick it.."
	else:
		_opened()


func unlock():
	if not action_timer: return
	connect_signals()
	action_timer.show()
	action_timer.activate()

func _opened():
	openSFX.play(0.3)
	action_timer.hide()
	locked = false
	open = true
	playback.play("door_open", 0 , speed_open)
	HUD.interactionBar.deactivate()

func connect_signals():
	if action_timer.filled.is_connected(_opened): 
		return
	action_timer.filled.connect(_opened, CONNECT_ONE_SHOT)
	action_timer.drained.connect(_disconnect, CONNECT_ONE_SHOT)
	
func _disconnect():
	action_timer.filled.disconnect(_opened)
