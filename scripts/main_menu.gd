extends Node3D

func _ready():
	$low_poly_emperor_penguin/AnimationPlayer.play("idle")

func _process(delta):
	if Input.is_action_just_pressed("jump"):
		$low_poly_emperor_penguin/AnimationPlayer.play("fall")
		$UiFade.fade_to_black()
		$Timer.start(1)

func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/tutorial_level.tscn")
