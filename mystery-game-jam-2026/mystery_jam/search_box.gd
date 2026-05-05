extends Interactable

@onready var open := false
@export var locked : bool = false
@export var item : String
@export var searchable : bool = true
@onready var amin_player = $"../../Locker/AnimationPlayer"
func _ready():
	prompt_message = "search"
func interact():
	amin_player.play("locker_open")
	if searchable:
		if locked == false:
			open = true
			if item == "":
				prompt_message = "empty"
			else: 
				if Inven.inventory.has(item) == false:
					Inven.add_item(Inven.Item_List[item])
					prompt_message = "empty"
					searchable == false
					return
		if locked == true:
				locked = false
				open = true
				Inven.add_item(Inven.Item_List[item])
				return
