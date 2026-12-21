extends State

func enter() -> void:
	animator.play("fall")

func physics_update(_delta: float) -> void:
	if character.dir: character.velocity.x = move_toward(character.velocity.x, character.Speed * character.dir, character.AirAcceleration * _delta)
	else: character.velocity.x = move_toward(character.velocity.x, 0, character.AirFriction * _delta)
	if character.is_on_floor(): check_floor()
