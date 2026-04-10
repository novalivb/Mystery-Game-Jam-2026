class_name Zone2DBase extends Node

@export var zoneName := "Zone"

@export var player : Character2DBase

const PLAYER_SCENE := preload("res://characters/scenes/base_2d_character.tscn")

func _ready() -> void:
	# if there is no player character exported, summon one
	if not player:
		player = PLAYER_SCENE.instantiate()
		$Characters.add_child(player)
		
	# if an exported player character was in the wront place, move it
	elif not player.get_parent().name == "Characters":
		player.reparent($Characters)
