extends CharacterBody2D
class_name Character

@export_category("Stats")
@export var Speed : float = 300
@export var Acceleration : float = 400
@export var Friction : float = 750
@export var Gravity : float = 500
@export var JumpVelocity : float = 300

var can_move : bool = true

var dir : int = 1

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if !is_on_floor(): apply_gravity(delta)
	if can_move: move_and_slide()

func _unhandled_input(_event: InputEvent) -> void:
	if !can_move: return
	var input_dir := Input.get_axis("left", "right")
	dir = int(input_dir)

func apply_gravity(delta : float):
	velocity.y += Gravity * delta
