extends Node2D

func _on_lose_area_body_entered(body: Node2D) -> void:
	if body is not Character: return
	Counter.deathcount += 1
	get_tree().call_deferred("reload_current_scene")
