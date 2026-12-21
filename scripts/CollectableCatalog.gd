extends Node
## Registers the game's data once, before the world and inventory HUD are instantiated.
const ITEMS: Array[Collectable] = [
	preload("res://resources/collectables/wood.tres"),
	preload("res://resources/collectables/stone.tres"),
	preload("res://resources/collectables/iron.tres"),
	preload("res://resources/collectables/crystal.tres"),
	preload("res://resources/collectables/coins.tres"),
	preload("res://resources/collectables/wooden_fishing_rod.tres"),
	preload("res://resources/collectables/iron_fishing_rod.tres"),
	preload("res://resources/collectables/flame_fishing_rod.tres"),
	preload("res://resources/collectables/axe.tres"),
	preload("res://resources/collectables/wooden_pickaxe.tres"),
	preload("res://resources/collectables/iron_pickaxe.tres"),
	preload("res://resources/collectables/crystal_pickaxe.tres"),
	preload("res://resources/collectables/betta.tres"),
	preload("res://resources/collectables/blue_tang.tres"),
	preload("res://resources/collectables/butterfly_fish.tres"),
	preload("res://resources/collectables/cardinal_fish.tres"),
	preload("res://resources/collectables/coral_grouper.tres"),
	preload("res://resources/collectables/flatfish.tres"),
	preload("res://resources/collectables/flower_horn.tres"),
	preload("res://resources/collectables/goldfish.tres"),
	preload("res://resources/collectables/hump_head.tres"),
	preload("res://resources/collectables/koi.tres"),
	preload("res://resources/collectables/moorish_idol.tres"),
	preload("res://resources/collectables/red_snapper.tres"),
	preload("res://resources/collectables/yellow_tang.tres"),
]

func _enter_tree() -> void:
	for item: Collectable in ITEMS:
		CollectableManager.add(item)
