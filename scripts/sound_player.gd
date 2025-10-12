extends Node3D
@export var audio: AudioStream

func _ready():
	$AudioStreamPlayer.stream =  audio

func _on_area_3d_body_entered(body: Node3D) -> void:
	$AudioStreamPlayer.play()
	$AudioStreamPlayer
