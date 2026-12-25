extends Node2D
class_name Level

@export var level_name : String = "0 - Template"
@export var next_level : PackedScene

@onready var poly: Polygon2D = %Level
@onready var collision: CollisionPolygon2D = %Collision
@onready var level_timer: Timer = %LevelTimer
@onready var timelabel: RichTextLabel = %Time
@onready var level_label: RichTextLabel = %LevelName

func _ready() -> void:
	collision.polygon = poly.polygon
	level_label.text = level_name

func _process(_delta: float) -> void:
	timelabel.text = str(snappedf(level_timer.time_left, 0.1))

func _on_level_timer_timeout() -> void:
	get_tree().call_deferred("reload_current_scene")

func _on_flag_win() -> void:
	if "0" in level_name:
		get_tree().call_deferred("change_scene_to_file", "res://Scenes/main_menu.tscn")
	else:
		get_tree().call_deferred("change_scene_to_packed", next_level)
