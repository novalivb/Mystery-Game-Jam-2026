extends Node

signal lost_score(newScore)

@export var debug : bool = false
@export var levelGraceTimer : Timer

# A is reduced by B every C seconds if the timer is expired
const STARTING_SCORE : float = 1000 # A
const TIME_TO_LOSE_SCORE : float = 5 # B
const SCORE_LOST_PER_IMPULSE : float = 1 # C

## freezes delta buildup and grace period timer
var timeFrozen : bool = false:
	set(value):
		timeFrozen = value
		levelGraceTimer.paused = value

var inLoading : bool = false ## set by scene manager when loading a scene
var graceTimerExpired : bool = false ## set when the grace timer times out
var deltaBuildup : float = 0 ## accumulates delta time

## starts at STARTING_SCORE and is reduced with tardiness
var score : float = 0:
	set(value):
		if not score == value:
			score = value
			if debug:
				print("Score: %d" %score)

## debugging value
var timeRemainingInt : int = 0:
	set(value):
		if not timeRemainingInt == value:
			timeRemainingInt = value
			if debug:
				print("Grace Time Remaining: %d" %timeRemainingInt)
var deltaBuildupInt : int = 0:
	set(value):
		if not deltaBuildupInt == value:
			deltaBuildupInt = value
			if debug:
				print("Delta Buildup: %d" %deltaBuildupInt)

func _ready() -> void:
	score = STARTING_SCORE
	timeFrozen = false
	levelGraceTimer.stop()
	graceTimerExpired = false
	deltaBuildup = 0

func _physics_process(delta: float) -> void:
	if graceTimerExpired and not timeFrozen and not inLoading:
		buildup_delta(delta)
	
	timeRemainingInt = int(levelGraceTimer.time_left)
	
	
func reset():
	_ready()

## Freezes time counting for the duration of the timer
func start_timer():
	graceTimerExpired = false
	levelGraceTimer.start()

## Adds delta to buildup. If it crosses a threshold, it is reduced by the threshold
func buildup_delta(delta):
	deltaBuildup += delta
	if deltaBuildup >= TIME_TO_LOSE_SCORE:
		deltaBuildup -= TIME_TO_LOSE_SCORE
		lose_score()
	
	deltaBuildupInt = int(deltaBuildup)

## reduces score up to zero
func lose_score():
	score = clamp(score - SCORE_LOST_PER_IMPULSE, 0, STARTING_SCORE)
	lost_score.emit(score)
	
	
	

func _on_level_grace_time_timeout() -> void:
	graceTimerExpired = true
	levelGraceTimer.stop()
	lose_score()
