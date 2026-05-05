extends Node
var inventory : Dictionary = {}

var Item_List: Dictionary = {
	"Brass Key" : "res://resources/items/Key.tres", 
	"files" : "res://resources/items/Files.tres",
	"Lockpick" : "res://resources/items/Lockpick.tres",
}
func add_item(item):
	var ITEM = load(item)
	inventory[ITEM.name] = ITEM.id
	print(inventory)
func remove_item(item):
	inventory.erase(item)
