extends Node2D

signal win

func _on_win_area_body_entered(body: Node2D) -> void:
	if body is not Character: return
	win.emit()
