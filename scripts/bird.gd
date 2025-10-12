extends Node3D

@export var start_position: Vector3
@export var perch_position: Vector3
@export var perch_rotation: Vector3
@export var end_position: Vector3
@export var speed = 5.0

var flying_to_perch = false
var flying_to_end = false
var played_perch_anim = false
var can_fly_away = false
var pos

func _ready():
	pos = perch_position

func _enter():
	$Timer2.start(5)
	position = start_position
	look_at(perch_position, basis.y, true)
	$AnimationPlayer.play("Fly")
	flying_to_perch = true

func _leave():
	flying_to_perch = false
	$AnimationPlayer.play("Unperch")
	flying_to_end = true
	$Timer.start(1)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if flying_to_perch:
		position = position.move_toward(perch_position, speed * delta)
		var distance = (position - perch_position).length()
		if distance < 2.0:
			rotation = rotation.move_toward(perch_rotation, 2.0 * delta)
			if !played_perch_anim:
				$AnimationPlayer.play("Perch")
				played_perch_anim = true
	if flying_to_end:
		if can_fly_away:
			position = position.move_toward(end_position, speed * delta)
			$AnimationPlayer.play("Fly")

func _on_timer_timeout() -> void:
	can_fly_away = true
