extends Node3D

func _on_dialogue_controller_dialogue_finished() -> void:
	get_tree().change_scene_to_file("res://scenes/ending.tscn")
