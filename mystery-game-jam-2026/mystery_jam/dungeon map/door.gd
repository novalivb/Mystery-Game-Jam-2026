extends Interactable
@onready var playback : AnimationPlayer = $AnimationPlayer
@onready var openSFX : AudioStreamPlayer3D = $GateOpenSFX
@onready var action_timer : TimedCircularProgressBar = HUD.interactionBar
@onready var open := false
@export var locked := true
@export var speed_open : float = 1

func _ready() -> void:
	pass

func interact():
	if locked:
		unlock()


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
	playback.play("gate_open", 0 , speed_open)
	

func connect_signals():
	if action_timer.filled.is_connected(_opened): return
	
	action_timer.filled.connect(_opened, CONNECT_ONE_SHOT)
	action_timer.drained.connect(_disconnect, CONNECT_ONE_SHOT)
	
func _disconnect():
	action_timer.filled.disconnect(_opened)
