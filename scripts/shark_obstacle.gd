extends Node3D

@export var time_interval = 1.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.wait_time = time_interval

func _on_timer_timeout() -> void:
	$AnimationPlayer.play("jump")


func _on_kill_box_body_entered(body: Node3D) -> void:
	if body is Penguin:
		body._die()
