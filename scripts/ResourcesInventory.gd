extends VBoxContainer

@export var items: Array[String] = ["Wood", "Stone", "Iron", "Crystal"]

const REQUIRED_ITEM := preload("res://scenes/shops/required_item.tscn")
var inventory: CollectableInventory

func _ready() -> void:
	inventory = Nodot.get_first_child_of_type(PlayerManager.node, CollectableInventory)
	if inventory == null:
		push_warning("Resources HUD could not find the player's inventory")
		return
	for item in items:
		var row := REQUIRED_ITEM.instantiate()
		row.name = item
		add_child(row)
	inventory.collectable_updated.connect(inventory_updated)
	inventory_updated(-1, "", 0)

func inventory_updated(_index: int, _collectable_id: String, _quantity: int) -> void:
	for item in items:
		var info := CollectableManager.get_info(item)
		if info:
			get_node(item).setup(info.icon, str(inventory.get_collectable_count(item)))
