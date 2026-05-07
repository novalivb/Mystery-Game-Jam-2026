extends RayCast3D
var interact_cool = false
@onready var prompt = %Prompt
func _physics_process(_delta) -> void:
	prompt.text = ""
	if is_colliding():
		var collider = get_collider()
		var type = find_root(collider)
		if type is Interactable:
			prompt.text = type.prompt_message
			if Input.is_action_just_pressed("interact"):
				if type.is_in_group("door"):
					type.open_door()
			if Input.is_action_pressed("interact") and !interact_cool:
				if type.is_in_group("Dig"):
					type.repair()
					interact_cool = true
					%shot_cooldown.start(.5)
					print("repair")
func interact_cooldown():
	interact_cool = false
	
func find_root(node):
	while node != null:
		if node.is_in_group("door"):
			return node
		node = node.get_parent()
	return null
