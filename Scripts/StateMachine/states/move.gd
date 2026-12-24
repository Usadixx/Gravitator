extends State

func enter() -> void:
	if BufferTimer.time_left != 0: transition_to.emit("jump"); return
	animator.play("move")
	character.can_punch = true

func physics_update(_delta: float) -> void:
	if character.dir != 0:
		character.velocity = character.velocity.move_toward(character.velocity.slide(character.right_dir) + (character.Speed * character.right_dir * character.dir), character.Acceleration * _delta)
	else:
		transition_to.emit("idle")
