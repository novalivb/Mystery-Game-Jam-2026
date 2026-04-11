class_name Zone2DBase extends Node

@export var zoneName := "Zone"

@export var player : Character2DBase
@export var obstacleTileLayer : TileMapLayer
@export var tileSelectLayer : TileMapLayer

@onready var geo = $Geo
@onready var characters = $Characters

const PLAYER_SCENE := preload("res://characters/scenes/base_2d_character.tscn")

func _ready() -> void:
	# if there is no player character exported, or the Characters node, summon one
	if not player:
		if not characters.has_node("Player"):
			player = PLAYER_SCENE.instantiate()
			characters.add_child(player)
		else:
			player = characters.get_node("Player")
		
	# if an exported player character was in the wront place, move it
	if not player.get_parent().name == "Characters":
		player.reparent(characters)
	
	
	# connect to player's tile select ray
	player.tileSelectRay.target_changed.connect(_on_player_tile_selection_changed)
	player.tileSelectRay.set_target_direction()
	


func _on_player_tile_selection_changed(globalPosition : Vector2):
	var localPosition = obstacleTileLayer.to_local(globalPosition)
	var mapPosition = obstacleTileLayer.local_to_map(localPosition)
	var tileSourceID = obstacleTileLayer.get_cell_source_id(mapPosition)
	
	var debugArray := [tileSourceID]
	if not tileSourceID < 0:
		if obstacleTileLayer.tile_set.get_source(tileSourceID) is TileSetScenesCollectionSource:
			var tileID = obstacleTileLayer.get_cell_alternative_tile(mapPosition)
			debugArray.append(tileID)
		else:
			var atlasCoords = obstacleTileLayer.get_cell_atlas_coords(mapPosition)
			debugArray.append(atlasCoords)
	
	
	update_selected_tile(mapPosition)
	

func update_selected_tile(mapPosition_ : Vector2i):
	if tileSelectLayer:
		tileSelectLayer.clear()
		tileSelectLayer.set_cell(mapPosition_, 0, Vector2i(0,0))
