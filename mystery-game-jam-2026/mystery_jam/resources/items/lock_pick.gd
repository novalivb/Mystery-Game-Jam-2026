extends Interactable

func interact():
	Inven.add_item(Inven.Item_List["Lockpick"])
	$".".queue_free()
