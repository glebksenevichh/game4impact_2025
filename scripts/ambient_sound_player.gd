extends Node3D
@export var audio: AudioStream

func _ready():
	$AudioStreamPlayer.stream =  audio
	$AudioStreamPlayer.play()
