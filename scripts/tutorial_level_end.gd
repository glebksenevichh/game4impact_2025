extends Area3D

func _on_body_entered(body: Node3D) -> void:
	get_tree().paused = true
	get_tree().change_scene_to_file("res://scenes/main_level.tscn")
