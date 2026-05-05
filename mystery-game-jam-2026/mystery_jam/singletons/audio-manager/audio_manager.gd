extends Node

@export var bgMusic : AudioStreamPlayer
@export var enemyNearbyMusic : AudioStreamPlayer
@export var uiAcceptSound : AudioStreamPlayer

var bgMusicBaseVolDB : float = -20



var bgMusicVol : float = 0 :
	set(value):
		bgMusicVol = value
		bgMusic.volume_db = value

var volTween : Tween


func playBGTrack(track : AudioStream):
	bgMusic.stream = track
	bgMusic.play()


func fadeInBGTrack(track : AudioStream, endVolumeDB : float = bgMusicBaseVolDB):
	bgMusicVol = -80
	playBGTrack(track)
	tween_volume_on(endVolumeDB)


func tween_volume_on(endVolumeDB : float = 0):
	if volTween: volTween.kill()
	
	volTween = create_tween().set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
	volTween.tween_property(self, "bgMusicVol", endVolumeDB, 2)
	
func kill_music():
	bgMusic.stop()
	enemyNearbyMusic.stop()


func set_music_bus_volume(dB : float):
	var musicBusIndex = AudioServer.get_bus_index("Music")
	AudioServer.set_bus_volume_db(musicBusIndex, dB)

func set_enemy_nearby_volume(linear: float):
	enemyNearbyMusic.volume_linear = linear

func on_ui_button_accepted():
	uiAcceptSound.play()


func _on_bg_music_finished() -> void:
	bgMusic.play()
