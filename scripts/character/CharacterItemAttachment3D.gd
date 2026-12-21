class_name CharacterItemAttachment3D extends Node3D

@export var inventory: CollectableInventory
@export var items: Array[String] = []
@export var time_visible: float = 0.0

var timer: Timer

func _ready() -> void:
	timer = Timer.new()
	timer.one_shot = true
	add_child(timer)
	timer.timeout.connect(hide)
	inventory.collectable_updated.connect(inventory_updated)
	inventory_updated(-1, "", 0)

func inventory_updated(_index: int, _collectable_id: String, _quantity: int) -> void:
	for item in items:
		var model := get_node_or_null(item) as Node3D
		if model:
			model.visible = false
	for item in items:
		var model := get_node_or_null(item) as Node3D
		if model and inventory.get_collectable_count(item) > 0:
			model.visible = true
			break

func activate() -> void:
	visible = true
	if time_visible > 0:
		timer.start(time_visible)
