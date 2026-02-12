extends Area3D
@export var ui: UIFade

func _on_body_entered(body: Node3D) -> void:
	if body.name == 'Penguin':
		ui.fade_to_black()
		await get_tree().create_timer(1.5).timeout
		get_tree().change_scene_to_file("res://scenes/main_level.tscn")
