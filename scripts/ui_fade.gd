class_name UIFade
extends Control

func _ready():
	fade_from_black()

func fade_from_black():
	$AnimationPlayer.play("fade_from_black")

func fade_to_black():
	$AnimationPlayer.play("fade_to_black")

func full_fade():
	$AnimationPlayer.play("full_fade")
