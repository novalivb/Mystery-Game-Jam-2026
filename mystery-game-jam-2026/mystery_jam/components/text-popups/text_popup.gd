class_name TextPopup extends PanelContainer

signal entered
signal exited

signal messageShowCompleted
signal messageAnimationStarted

@export_multiline() var messageText : String = "Default Message"
@export_multiline("Default Messages") var messages : Array[String] = []

@onready var enterExit : AnimationPlayer = $EnterExit
@onready var message : Label = %Message

var messageShown : bool = false :
	set(value):
		messageShown = value
		if value == true:
			messageShowCompleted.emit()
var tween : Tween

var currentMessage : int = 0

func _ready() -> void:
	if visible: hide()
	if message: message.text = ""
	
	

func _process(_delta: float) -> void:
	if visible and Input.is_action_just_pressed("interact"):
		if messageShown == true:
			advance_dialogue()
			messageShown = false
		elif modulate.a == 1:
			if tween:
				tween.kill()
			show_message_at_once(messages[currentMessage])

## show this text box and then its text
func enter_and_animate():
	enter()
	await entered
	show_message_animated(messages[currentMessage])

## animate entry and signal completion	
func enter():
	currentMessage = 0
	enterExit.play("bounce in")
	show()
	await enterExit.animation_finished
	entered.emit()

## advance messages, or exit if on the last
func advance_dialogue():
	currentMessage += 1
	if currentMessage >= messages.size():
		currentMessage = 0
		exit()
	else:
		show_message_animated(messages[currentMessage])

## animate exit and signal completion
func exit():
	enterExit.play("bounce out")
	await enterExit.animation_finished
	message.text = ""
	hide()
	exited.emit()
	

## show full message text with no animation
func show_message_at_once(text_ : String):
	if text_ and message:
		message.visible_characters = -1
		message.text = text_
		set("messageShown", true)

## show message text over time at a set char/sec rate
func show_message_animated(text_ : String):
	if text_ and message:
		await get_tree().create_timer(0.2).timeout
		message.visible_characters = 0
		message.text = text_
		
		tween_message_text()

## tween message visible characters property, linearly, at a set char/sec rate
func tween_message_text():
	if tween: tween.kill()
	
	var textLength = message.text.length()
	tween = create_tween().set_trans(Tween.TRANS_LINEAR)
	
	tween.tween_property(message, "visible_characters", textLength, 0.07 * textLength )
	messageAnimationStarted.emit()
	tween.tween_callback(set.bind("messageShown", true))
	
	
