extends Node

@export var bgMusic : AudioStreamPlayer
@export var enemyNearbyMusic : AudioStreamPlayer

func _ready() -> void:
	musicVol = -80
	tween_volume_on()

var musicVol : float = 0 :
	set(value):
		musicVol = value
		set_music_bus_volume(value)

var volTween : Tween

func tween_volume_on():
	if volTween: volTween.kill()
	
	volTween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
	volTween.tween_property(self, "musicVol", 0, 2)
	

func set_music_bus_volume(dB : float):
	var musicBusIndex = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_db(musicBusIndex, dB)

func set_enemy_nearby_volume(linear: float):
	enemyNearbyMusic.volume_linear = linear
