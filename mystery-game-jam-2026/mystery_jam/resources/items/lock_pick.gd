extends Interactable

signal collected

func interact():
	Inven.add_item(Inven.Item_List["Lockpick"])
	collected.emit()
	$".".queue_free()
