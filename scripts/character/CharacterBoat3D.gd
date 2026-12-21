## Holds the player stationary while the boat owns the movement.
class_name CharacterBoat3D extends CharacterExtensionBase3D

func enter(_old_state: StateHandler) -> void:
	character.override_movement = true
	character.velocity = Vector3.ZERO

func exit(_new_state: StateHandler) -> void:
	character.override_movement = false
