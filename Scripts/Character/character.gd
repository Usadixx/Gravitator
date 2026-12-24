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
@export var PunchSpeed : float = 0

@onready var sprite: AnimatedSprite2D = %Sprite

var can_move : bool = true
var can_face : bool = true
var has_gravity : bool = true
var can_punch : bool = true
var gravity_dir : Vector2 = Vector2.DOWN:
	set(new_dir):
		gravity_dir = Vector2.from_angle(snapped(new_dir.angle(), PI / 2)).round()
		up_direction = -gravity_dir
		right_dir = -up_direction.orthogonal()

var right_dir : Vector2 = Vector2.RIGHT

var jumps : int = 1
var dir : int = 0
var face_dir : int = 1

func _ready() -> void:
	jumps = JumpAmount

func _physics_process(delta: float) -> void:
	if can_face: sprite.flip_h = face_dir < 0
	rotation = lerp_angle(rotation, gravity_dir.angle() - PI / 2, 5 * delta)
	if !is_on_floor() and has_gravity: apply_gravity(delta)
	if can_move: move_and_slide()

func _unhandled_input(_event: InputEvent) -> void:
	if !can_move: return
	var input_dir := Input.get_axis("left", "right")
	if gravity_dir.y < 0:
		input_dir = -input_dir
	dir = sign(input_dir)
	if dir != 0: face_dir = dir

func apply_gravity(delta : float):
	velocity += (Gravity * delta) * gravity_dir
