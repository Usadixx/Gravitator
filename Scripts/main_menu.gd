extends Control

@export var level : PackedScene

func _ready() -> void:
	$Start.grab_focus()

func _on_start_pressed() -> void:
	get_tree().change_scene_to_packed(level)
