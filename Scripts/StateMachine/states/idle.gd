extends State

func enter() -> void:
	animator.play("idle")

func physics_process(_delta: float) -> void:
	character.velocity.x = lerp(character.velocity.x, 0, character.Friction * _delta)
