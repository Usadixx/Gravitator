extends State

func enter() -> void:
	animator.play("jump")
	character.jumps -= 1
	character.velocity.y = -character.JumpVelocity

func physics_update(_delta: float) -> void:
	character.velocity.x = move_toward(character.velocity.x, character.Speed * character.dir, character.AirAcceleration * _delta)
	if character.is_on_floor(): check_floor()
