extends State

func enter() -> void:
	animator.play("jump")
	character.jumps -= 1
	character.velocity = character.velocity.slide(character.gravity_dir) - (character.gravity_dir * character.JumpVelocity)

func physics_update(_delta: float) -> void:
	if character.velocity.dot(character.gravity_dir) > 0: transition_to.emit("fall")
	if character.dir: character.velocity = character.velocity.move_toward(character.velocity.slide(character.right_dir) + (character.Speed * character.right_dir * character.dir), character.AirAcceleration * _delta)
	else: character.velocity = character.velocity.move_toward(character.velocity.slide(character.right_dir), character.AirFriction * _delta)
	if character.is_on_floor(): check_floor()
