extends State

@export var Duration : Timer

func enter() -> void:
	animator.play("punch")
	Duration.start()
	character.has_gravity = false
	character.velocity = (character.right_dir * character.face_dir) * character.PunchSpeed

func physics_update(_delta: float) -> void:
	if character.is_on_wall():
		Duration.stop()
		var new_dir := character.get_wall_normal()
		character.gravity_dir = -new_dir
		_on_dash_timeout()

func _on_dash_timeout() -> void:
	character.has_gravity = true
	check_floor()
