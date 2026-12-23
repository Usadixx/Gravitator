extends State

func enter() -> void:
	animator.play("fall")

func physics_update(_delta: float) -> void:
	if character.dir: character.velocity = character.velocity.move_toward(character.velocity.slide(character.right_dir) + (character.Speed * character.right_dir * character.dir), character.AirAcceleration * _delta)
	else: character.velocity = character.velocity.move_toward(character.velocity.slide(character.right_dir), character.AirFriction * _delta)
	if character.is_on_floor(): check_floor()
