class_name Character2DBase extends CharacterBody2D

@export_category("Debug")
@export var debug : bool = false
@export var debugShapeCast : ShapeCast2D

@export_category("Else")
@export var movementComp : MovementComponent

func _ready() -> void:
	pass


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("debug_deal_1_damage_to_all"):
		damage_all_nearby(1)
	elif event.is_action_pressed("debug_deal_2_damage_to_all"):
		damage_all_nearby(2)

func _physics_process(delta: float) -> void:
	# retrieve input directions
	var inputDir : Vector2 = Input.get_vector("walk_left", "walk_right", "walk_up", "walk_down").normalized()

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
