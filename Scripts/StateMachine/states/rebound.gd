extends State

func enter() -> void:
	animator.play("jump")
	character.jumps -= 1
	character.velocity = character.velocity.slide(character.gravity_dir) - (character.gravity_dir * character.JumpVelocity)

func physics_update(_delta: float) -> void:
	if character.is_on_floor(): check_floor()
