extends Node3D

func _ready() -> void:
	$AnimationPlayer.play("idle")

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Penguin:
		$AnimationPlayer.play("break")
