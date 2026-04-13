class_name Character2DBase extends CharacterBody2D

@export_category("Debug")
@export var debug : bool = false
@export var debugShapeCast : ShapeCast2D

@export_category("components")
@export var movementComp : MovementComponent
@export var tileSelectRay : RayCast2D

@export_category("other")
@export var spriteAnimations : AnimationPlayer



var lastInputDir := Vector2.RIGHT
var handSlot

const MAGIC_BOLT = preload("res://weapons/magic_bolt/magic_bolt.tscn")

func _ready() -> void:
	pass

# TODO load saved player data from JSON files or at least a dictionary within a singleton,
# This way, it doesn't have to be attached to the player character scene.
# This is for what to do with the data, not for the storage of the data.
func load_player_data():
	pass




func _input(event: InputEvent) -> void:
	if event.is_action_pressed("debug_deal_1_damage_to_all"):
		damage_all_nearby(1)
	elif event.is_action_pressed("debug_deal_2_damage_to_all"):
		damage_all_nearby(2)
	elif event.is_action_pressed("shoot_bolt"):
		var bolt : MagicBolt = MAGIC_BOLT.instantiate()
		bolt.set_direction(lastInputDir.normalized())
		#bolt.position.y -= 5
		add_child(bolt)

func _physics_process(delta: float) -> void:
	# retrieve input directions
	var inputDir : Vector2 = Input.get_vector("walk_left", "walk_right", "walk_up", "walk_down").normalized()
	if not inputDir == Vector2.ZERO:
		lastInputDir = inputDir
	
	# play appropriate animation
	match inputDir:
		Vector2.UP:
			spriteAnimations.play("walk_up")
		Vector2.DOWN:
			spriteAnimations.play("walk_down")
		Vector2.ZERO:
			spriteAnimations.pause()
		_:
			if inputDir.x > 0:
				spriteAnimations.play("walk_right")
			elif inputDir.x < 0:
				spriteAnimations.play("walk_left")

				
	
	# call upon movement component to move player
	if movementComp:
		movementComp.move_actor(inputDir, delta)
	
	



func damage_all_nearby(amt : int):
	if debugShapeCast and debug:
			var collider
			for i in debugShapeCast.get_collision_count():
				collider = debugShapeCast.get_collider(i)
				if collider.is_in_group("has_health"):
					collider.get_node("Components/HealthComponent").take_damage(amt)
