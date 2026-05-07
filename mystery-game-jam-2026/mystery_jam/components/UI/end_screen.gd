extends Control

@export_multiline() var headlineText : String
@export_multiline() var bodyTextA : String
@export_multiline() var bodyTextB : String

@onready var body = %Body
@onready var timer = $WaitTime

@onready var rawScore : float:
	set(value):
		rawScore = value
		scoreDollars = value * 100000

var scoreDollars : float

var waitTimeEnded : bool = false

func _ready() -> void:
	refresh()

func refresh():
	rawScore = ScoreTracker.score
	waitTimeEnded = false
	bodyTextB = "According to a whistleblower, someone has made $%d by training an ai to escape for them. However, there is very little evidence to support this claim." % scoreDollars
	body.text = bodyTextA + "\n\n\n" + bodyTextB
	start_timer()

func start_timer():
	timer.start()

func _on_wait_time_timeout() -> void:
	waitTimeEnded = true

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		if waitTimeEnded:
			Global.return_to_start_menu()
