extends State

@export var Duration : Timer

func enter() -> void:
	animator.play("punch")
	character.can_face = false
	character.can_punch = false
	Duration.start()
	character.has_gravity = false
	character.velocity = (character.right_dir * character.face_dir) * character.PunchSpeed

func physics_update(_delta: float) -> void:
	if character.is_on_wall():
		Duration.stop()
		var new_dir := character.get_wall_normal()
		character.gravity_dir = -new_dir
		character.has_gravity = true
		character.can_face = true
		transition_to.emit("rebound")

func _on_dash_timeout() -> void:
	character.has_gravity = true
	character.can_face = true
	check_floor()
