class_name Character3DBase extends CharacterBody3D

func _ready():
	pass

func _physics_process(delta: float) -> void:
	velocity = Vector3.FORWARD * 5
	velocity += get_gravity()
	
	
	move_and_slide()
