extends Area3D

@export var cam: CustomCam



func _on_body_entered(body: Node3D) -> void:
	if body is Penguin:
		cam.follow_speed = 40.0
