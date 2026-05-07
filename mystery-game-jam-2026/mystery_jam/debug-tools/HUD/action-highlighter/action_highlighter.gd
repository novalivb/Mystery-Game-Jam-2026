class_name ActionHighlighter extends PanelContainer

@export var action : StringName
@export var symbol : String

@onready var label = $MarginContainer/Label

func _ready() -> void:
	if not symbol: return
	
	label.text = symbol

func _physics_process(_delta: float) -> void:
	if not action: return
	if not InputMap.has_action(action): return
	if Input.is_action_pressed(action):
		modulate = Color(2.454, 2.454, 2.454, 1)

	else:
		modulate = Color(0.537, 0.537, 0.537, 0.498)
