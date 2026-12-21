extends CharacterBody2D
class_name Character

@export_category("Stats")
@export var Speed : float = 0
@export var Acceleration : float = 0
@export var AirAcceleration : float = 0
@export var AirFriction : float = 0
@export var Friction : float = 0
@export var Gravity : float = 0
@export var JumpVelocity : float = 0
@export var JumpAmount : int = 1
@export var DashSpeed : float = 0

var can_move : bool = true
var has_gravity : bool = true

var jumps : int = 1
var dir : int = 0

func _ready() -> void:
	jumps = JumpAmount

func _physics_process(delta: float) -> void:
	if !is_on_floor() and has_gravity: apply_gravity(delta)
	if can_move: move_and_slide()

func _unhandled_input(_event: InputEvent) -> void:
	if !can_move: return
	var input_dir := Input.get_axis("left", "right")
	dir = sign(input_dir)

func apply_gravity(delta : float):
	velocity.y += Gravity * delta
