extends Node3D

@onready var jump_sound = $JumpSound
@onready var slide_sound = $SlideSound
@onready var walking_sound = $WalkSound

@export var walk_pitch_min = 0.9
@export var walk_pitch_max = 1.1
@export var jump_pitch_min = 0.5
@export var jump_pitch_max = 1.0

var is_walking = false

func _ready() -> void:
	walking_sound.finished.connect(_on_walking_sound_finished)

func _on_penguin_jumped() -> void:
	jump_sound.pitch_scale = randf_range(walk_pitch_min, walk_pitch_max)
	jump_sound.play()

func _on_penguin_sliding_started() -> void:
	slide_sound.play()
	
func _on_penguin_sliding_finished() -> void:
	slide_sound.stop()

func _on_penguin_walking_started() -> void:
	is_walking = true
	print("walking started")
	_play_walking_sound()

func _on_penguin_walking_finished() -> void:
	is_walking = false
	walking_sound.stop()

func _play_walking_sound() -> void:
	walking_sound.pitch_scale = randf_range(walk_pitch_min, walk_pitch_max)
	walking_sound.play()

func _on_walking_sound_finished() -> void:
	if is_walking:
		_play_walking_sound()
