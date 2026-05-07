extends Node3D

@export var emoteLibrary : Dictionary[String, SpriteFrames]

@onready var sprites : Node3D = $Sprites

var exit_queue : Dictionary[Node, float] = {}

## Spawn an animated sprite with spriteframes from the emoteLibrary at the global position of the reference node.
## The sprite will stay in the tree until despawnDelay seconds pass, or never, if despawnDelay is -1.
## It will then have to be freed by something else.
## You can also pass a modulate to apply to the sprite.
func spawn_emote(emoteName : String, referenceNode : Node3D, despawnDelay : float = 0.0, initialModulate : Color = Color(1.0, 1.0, 1.0, 1.0)):
	if not emoteLibrary.has(emoteName): return
	
	var new_emote = AnimatedSprite3D.new()
	referenceNode.add_child(new_emote)
	new_emote.sprite_frames = emoteLibrary[emoteName]
	new_emote.modulate = initialModulate
	new_emote.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	new_emote.global_position = referenceNode.global_position
	new_emote.render_priority = 10
	
	new_emote.connect("animation_finished", _on_sprite_animation_finished, 16) # flag 16 adds source node to signal
	new_emote.play()
	
	exit_queue.set(new_emote, despawnDelay)
	
	
## Free the sprite after its delay time, if any, or skip freeing if time is -1
func _on_sprite_animation_finished(source_node : Node):
	if not exit_queue[source_node] == -1:
		if exit_queue[source_node] > 0:
			await get_tree().create_timer(exit_queue[source_node]).timeout
		if source_node:
			source_node.queue_free()
			
	exit_queue.erase(source_node)
	
