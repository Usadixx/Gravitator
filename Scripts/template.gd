extends Node2D

@onready var poly: Polygon2D = %Level
@onready var collision: CollisionPolygon2D = %Collision
@onready var level_timer: Timer = %LevelTimer
@onready var timelabel: RichTextLabel = %Time

func _ready() -> void:
	collision.polygon = poly.polygon

func _process(delta: float) -> void:
	timelabel.text = str(snappedf(level_timer.time_left, 0.1))


func _on_level_timer_timeout() -> void:
	print("lose")
