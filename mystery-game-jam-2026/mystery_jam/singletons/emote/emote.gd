extends Node3D

@export var emoteLibrary : Dictionary[String, SpriteFrames]

@onready var sprites : Node3D = $Sprites


func spawn_emote(emoteName : String, referenceNode : Node3D):
	if not emoteLibrary.has(emoteName): return
	
	var new_emote = AnimatedSprite3D.new()
	new_emote.sprite_frames = emoteLibrary[emoteName]
	new_emote.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	new_emote.connect("animation_finished", _on_sprite_animation_finished, 16) # flag 16 adds source node to signal
	referenceNode.add_child(new_emote)
	new_emote.global_position = referenceNode.global_position
	new_emote.render_priority = 10
	new_emote.play()
	
	

func _on_sprite_animation_finished(source_node : Node):
	source_node.queue_free()
