class_name Player extends CharacterBody3D

#interation list
var i_list : Array
const SPEED = 2.0 ## default speed value
var sprint_speed_mult : float = 1 ## multiplied with speed value, boosted when sprinting
const JUMP_VELOCITY = 4.5 ## default jump velocity value
var camera : Camera3D
var isInSafeArea : bool = false

@onready var body = %body
@onready var prompt = %Prompt
@onready var listener = $AudioListener3D
@onready var action_timer = HUD.interactionBar

func _ready():
	AudioManager.enemyNearbyMusic.play()
	if listener:
		listener.make_current()
	
	
	Global.register_player(self)
	print(Global.player)
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		Inven.add_item("res://resources/items/Key.tres")
	# Handle sprint. 
	if Input.is_action_pressed("sprint") and is_on_floor():
		sprint_speed_mult = 1.5
	if Input.is_action_just_released("sprint"):
		sprint_speed_mult = 1


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "forward", "back")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	# Add camera's y rotation to direction to feel more natural
	if camera:
		direction = direction.rotated(Vector3.UP, camera.global_rotation.y)
		pass
	
	if direction:
		velocity.x = direction.x * SPEED * sprint_speed_mult
		velocity.z = direction.z * SPEED * sprint_speed_mult
		
		var tempVector = to_global(Vector3(velocity.x, body.position.y, velocity.z))
		body.look_at(tempVector)
		
		#if direction.x == 1:
			#$body2/body.rotation_degrees.y = 0
		#if direction.x == -1:
			#$body2/body.rotation_degrees.y = 180
		#if direction.z == -1:
			#$body2/body.rotation_degrees.y = 90
		#if direction.z == 1:
			#$body2/body.rotation_degrees.y = -90 
		
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		
	move_and_slide()
	prompt.text = ""
	if i_list.size() > 0:
		for i in i_list:
				if !i.is_in_group("interactable"):
					i = find_root(i)
				if i != null:
					if i.is_in_group("interactable"):
						prompt.text = i.prompt_message
						#if i.held:
						if Input.is_action_just_pressed("interact"):
							i.interact()
							action_timer.reverse = false
						if Input.is_action_just_released("interact"):
							action_timer.reverse = true
						#if !i.held:
							#if Input.is_action_just_pressed("interact"):
								#i.interact()
func find_root(node):
	while node != null:
		if node.is_in_group("interactable"):
			return node
		node = node.get_parent()
	return null
func in_range(item):
	i_list.push_front(item)
	print(i_list)
	if i_list.size() > 1:
		i_list.sort_custom(sort_distance)
func outta_range(item):
	i_list.erase(item)
	if i_list.size() < 1:
		i_list.sort_custom(sort_distance)
	print(i_list)
func sort_distance(a, b):
	var c = a.global_position - global_position
	var d = b.global_position - global_position
	if c < d:
		return true
	return false

func enter_safe_area():
	isInSafeArea = true

func exit_safe_area():
	isInSafeArea = false


func _on_enemy_tracker_enemy_distance_changed(distance: float) -> void:
	if distance == -1:
		AudioManager.set_enemy_nearby_volume(0)
		AudioManager.bgMusicVol = AudioManager.bgMusicBaseVolDB
		return
		
	var volume = clampf(1 - (distance / 10), 0, 1)
	
	AudioManager.set_enemy_nearby_volume(volume)
	
	var inverseVolumeDB =  linear_to_db(1 - volume) 
	AudioManager.bgMusicVol = inverseVolumeDB + AudioManager.bgMusicBaseVolDB
