extends Control

@export var level : PackedScene

func _ready() -> void:
	$Start.grab_focus()

func _on_start_pressed() -> void:
	await get_tree().process_frame
	Counter.deathcount = 0
	get_tree().change_scene_to_packed(level)
