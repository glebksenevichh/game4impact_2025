extends Area3D

@export var cam: CustomCam

func _change_cam_speed():
	cam.follow_speed = 40.0

func _on_body_entered(body: Node3D) -> void:
	if body is Penguin:
		_change_cam_speed()
