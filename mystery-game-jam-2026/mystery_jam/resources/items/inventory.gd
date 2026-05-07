extends Node
var inventory : Dictionary = {}

var Item_List: Dictionary = {
	"Brass Key" : "res://resources/items/B_Key.tres", 
	"Brass Key2" : "res://resources/items/B_Key2.tres",
	"files" : "res://resources/items/Files.tres",
	"Lockpick" : "res://resources/items/Lockpick.tres",
	"Note_1" : "res://resources/items/Note_1.tres",
}
func add_item(item):
	var ITEM = load(item)
	inventory[ITEM.name] = ITEM.id
	print(inventory)
func remove_item(item):
	inventory.erase(item)
