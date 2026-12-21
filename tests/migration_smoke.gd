extends SceneTree
## Entry point: godot --headless --path . --script res://tests/migration_smoke.gd

var failures := 0
var checks := 0

func _initialize() -> void:
	call_deferred("_run")

func check(condition: bool, label: String) -> void:
	checks += 1
	if condition:
		print("PASS: ", label)
	else:
		failures += 1
		printerr("FAIL: ", label)

func _run() -> void:
	var result := change_scene_to_file("res://world.tscn")
	check(result == OK, "world scene loads")
	if result != OK:
		quit(1)
		return
	await process_frame
	await physics_frame
	await physics_frame
	var world := current_scene
	var player = root.get_node("PlayerManager").node
	check(is_instance_valid(player), "Nodot player manager registers Konna")
	if not is_instance_valid(player):
		quit(1)
		return
	var inventory = player.get_node("CollectableInventory")
	check(root.get_node("CollectableManager").collectables.size() == 25, "all 25 new Collectable resources registered")
	check(player.sm.state == &"CharacterIdle3D", "Nodot idle state is active")
	check(player.current_camera == player.camera and player.camera.get_script().resource_path.ends_with("ThirdPersonCamera.gd"), "new third-person camera is active")
	check(player.camera.springarm != null and is_instance_valid(player.camera.springarm), "new spring arm created")
	check(player.get_node("FishingInteraction3D").character == player, "fishing raycast has correct player parent")
	var movement_start: Vector3 = player.global_position
	Input.action_press("up")
	for i in range(15):
		await physics_frame
	check(player.direction2d != Vector2.ZERO, "keyboard input drives latest Nodot movement")
	check(Vector2(player.global_position.x, player.global_position.z).distance_to(Vector2(movement_start.x, movement_start.z)) > 0.001, "player moves through the actual physics world")
	Input.action_release("up")
	await physics_frame
	await physics_frame
	check(inventory.add("Wood", 40), "latest inventory accepts materials")
	check(inventory.get_collectable_count("Wood") == 40, "inventory quantity is correct")
	var hud := player.get_node("HUD/Inventory/ResourcesInventory/Wood/CountLabel") as Label
	check(hud.text == "40", "HUD refreshes with collectable_updated signal")

	var shop := world.get_node("KonnasHouse/workshop/Shop")
	shop.open()
	check(shop.visible and not player.input_enabled, "workshop opens and disables player input")
	shop.perform_trade() # Wooden pickaxe costs 15 wood.
	check(inventory.get_collectable_count("Wooden Pickaxe") == 1, "workshop awards wooden pickaxe")
	check(inventory.get_collectable_count("Wood") == 25, "workshop consumes materials")
	shop.close()
	await physics_frame
	await process_frame
	check(player.input_enabled and not shop.visible, "workshop restores movement")
	check(hud.text == "25", "HUD refreshes after removing wood")

	var fishnet = player.get_node("FishNet")
	var empty: Array[int] = []
	check(not fishnet.action(empty), "empty fishing area cannot hang")
	var invalid: Array[int] = [99]
	check(not fishnet.action(invalid), "invalid fish ID is safely ignored")
	var valid: Array[int] = [0]
	check(fishnet.action(valid), "valid fishing catch")
	check(inventory.get_collectable_count("Betta") == 1, "fish reward reaches inventory")
	var area := Node.new()
	root.add_child(area)
	# Exercise the migrated global signal with the real fishing state.
	root.get_node("GlobalSignal").emit("active_fishing_area", area)
	check(player.get_node("CharacterFish3D").fishing_area == area, "latest global signal enters fishing area")
	root.get_node("GlobalSignal").emit("active_fishing_area", null)
	check(player.get_node("CharacterFish3D").fishing_area == null, "latest global signal clears fishing area")
	area.queue_free()

	var block := world.get_node("Quarry/stone2")
	var stone_before: int = inventory.get_collectable_count("Stone")
	block.interact()
	check(inventory.get_collectable_count("Stone") == stone_before + 1, "wooden pickaxe mines rock and awards stone")

	var boat := world.get_node("SpeedBoat")
	boat.drive_mode()
	await physics_frame
	check(player.sm.state == &"CharacterBoat3D" and player.override_movement, "boat enters modern Nodot state and owns movement")
	check(not player.input_enabled and not player.visible, "boat hides player and disables walking")
	boat.park_mode()
	await physics_frame
	check(player.sm.state == &"CharacterIdle3D" and not player.override_movement, "boat exits to idle state")
	check(player.current_camera == player.camera and player.input_enabled and player.visible, "boat restores player and camera")
	var shore_position: Vector3 = player.global_position
	player.global_position = Vector3(0, -1.0, 0)
	player.velocity = Vector3.ZERO
	for i in range(5):
		await physics_frame
	var swim = player.get_node("CharacterSwim3D")
	check(swim.is_submerged and player.sm.state == &"CharacterSwim3D", "real water area transitions player to Nodot swim state")
	player.global_position = shore_position
	player.velocity = Vector3.ZERO
	for i in range(5):
		await physics_frame
	check(not swim.is_submerged and player.sm.state == &"CharacterIdle3D", "leaving water restores idle locomotion")
	print("KONNA_MIGRATION_SMOKE assertions=", checks, " failures=", failures)
	# Tear down the world before exiting to let audio, physics, and deferred frees drain.
	for audio in world.find_children("*", "AudioStreamPlayer", true, false):
		audio.stop()
	for audio in world.find_children("*", "AudioStreamPlayer3D", true, false):
		audio.stop()
	await process_frame
	unload_current_scene()
	await process_frame
	await physics_frame
	quit(1 if failures else 0)
