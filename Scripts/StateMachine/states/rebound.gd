extends State

func enter() -> void:
	animator.play("rebound")
	character.velocity = character.velocity.slide(character.gravity_dir) - (character.gravity_dir * character.JumpVelocity / 1.25)

func physics_update(_delta: float) -> void:
	if character.velocity.dot(character.gravity_dir) < 0: return
	if character.is_on_floor(): check_floor()
