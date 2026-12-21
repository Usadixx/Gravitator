extends State

func enter() -> void:
	animator.play("move")

func physics_update(_delta: float) -> void:
	if character.dir != 0:
		character.velocity.x = move_toward(character.velocity.x, character.Speed * character.dir, character.Acceleration * _delta)
	else:
		transition_to.emit("idle")
