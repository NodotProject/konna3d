extends Node3D
## Fish IDs retain their original ordering for the fishing areas.
const FISH_NAMES: Array[String] = [
	"Betta", "Blue Tang", "Butterfly Fish", "Cardinal Fish", "Coral Grouper",
	"Flatfish", "Flower Horn", "Goldfish", "Hump head", "Koi", "Moorish Idol",
	"Red Snapper", "Yellow Tang",
]
const FISH_RARITY: Array[int] = [80, 80, 80, 80, 70, 70, 70, 60, 60, 50, 50, 40, 30]
@export var character: NodotCharacter3D
@export var inventory: CollectableInventory
@export var animation_speed: float = 10.0

var rng := RandomNumberGenerator.new()
var fish_animating := -1
var catch_generation := 0

func _ready() -> void:
	reset_all()

func _physics_process(delta: float) -> void:
	if fish_animating >= 0:
		get_child(fish_animating).position.y += animation_speed * delta

func reset_all() -> void:
	fish_animating = -1
	for child in get_children():
		if child is Node3D:
			child.position = Vector3(0, 0.6, 0)
			child.visible = false

func action(allowed_fish: Array[int]) -> bool:
	# Weighted selection is equivalent to rejection sampling, without a potential infinite loop.
	var valid_ids: Array[int] = []
	var total_weight := 0
	for fish_id in allowed_fish:
		if fish_id >= 0 and fish_id < FISH_NAMES.size() and fish_id < get_child_count():
			valid_ids.append(fish_id)
			total_weight += FISH_RARITY[fish_id]
	if total_weight == 0:
		return false
	var choice := rng.randi_range(1, total_weight)
	var caught_id := -1
	for fish_id in valid_ids:
		choice -= FISH_RARITY[fish_id]
		if choice <= 0:
			caught_id = fish_id
			break
	if caught_id < 0 or not inventory.add(FISH_NAMES[caught_id], 1):
		return false
	catch_generation += 1
	var generation := catch_generation
	reset_all()
	get_child(caught_id).visible = true
	fish_animating = caught_id
	get_tree().create_timer(2.0).timeout.connect(func():
		if generation == catch_generation:
			reset_all()
	)
	return true
