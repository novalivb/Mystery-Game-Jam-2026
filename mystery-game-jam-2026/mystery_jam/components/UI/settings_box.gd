extends Control

@export var masterSlider : VolumeSlider
@export var musicSlider : VolumeSlider
@export var sfxSlider : VolumeSlider

func _ready() -> void:
	update_audio_settings()

func update_audio_settings():
	var audioSettings : Dictionary = ConfigManager.load_audio_settings()
	
	for key in audioSettings:
		match key:
			"master_volume":
				masterSlider.value = audioSettings[key]
			"music_volume":
				musicSlider.value = audioSettings[key]
			"sfx_volume":
				sfxSlider.value = audioSettings[key]
	

func _on_master_volume_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		ConfigManager.save_audio_setting("master_volume", masterSlider.value)
	pass

func _on_music_volume_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		ConfigManager.save_audio_setting("music_volume", musicSlider.value)
	pass

func _on_sfx_volume_slider_drag_ended(value_changed: bool) -> void:
	if value_changed:
		ConfigManager.save_audio_setting("sfx_volume", sfxSlider.value)
	pass
