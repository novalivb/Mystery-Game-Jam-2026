extends CollisionObject3D
class_name Interactable
@export var prompt_message = ""
@export var held : bool
signal _item(item)
func Interact(body):
	print("interacted with" + body.name)
