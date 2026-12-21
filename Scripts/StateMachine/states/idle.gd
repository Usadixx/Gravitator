extends State

func enter() -> void:
	animator.play("idle")

func physics_update(_delta: float) -> void:
	if character.dir == 0:
		character.velocity.x = move_toward(character.velocity.x, 0, character.Friction * _delta)
	else:
		transition_to.emit("move")
