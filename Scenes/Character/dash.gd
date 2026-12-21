extends State

@export var Duration : Timer

func enter() -> void:
	animator.play("dash")
	Duration.start()
	character.has_gravity = false
	character.velocity = Vector2.ZERO
	character.velocity.x = (character.DashSpeed * character.dir)

func physics_update(_delta: float) -> void:
	print(character.get_wall_normal())

func _on_dash_timeout() -> void:
	character.has_gravity = true
	transition_to.emit("fall")
