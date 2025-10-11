class_name UIFade
extends Control

func _ready():
	$AnimationPlayer.animation_finished.connect(_on_animation_finished)
	fade_from_black()

func fade_from_black():
	$AnimationPlayer.play("fade_from_black")

func fade_to_black():
	$AnimationPlayer.play("fade_to_black")

func _on_animation_finished(anim_name: String):
	if anim_name == "fade_to_black":
		get_tree().reload_current_scene()
