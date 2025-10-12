class_name CustomCam
extends Camera3D

@export var follow_target: Penguin
@export var follow_speed = 5.0
@export var x_min: float
@export var x_max: float
@export var y_min: float
var displacement
var extra: float

func _ready():
	displacement = position - follow_target.position

func _process(delta: float) -> void:
	if follow_target.velocity.x > 0:
		extra = 2
	if follow_target.velocity.x < 0:
		extra = -2
	#displacement.x = follow_target.velocity.x * 5
	position = position.move_toward(follow_target.position + displacement + Vector3(extra, 0.0, 0.0), follow_speed * delta)
	position.x = clamp(position.x, x_min, x_max)
	position.y = clamp(position.y, y_min, 9999)
	if follow_target.has_died:
		$Timer.start(0.1)

func _on_timer_timeout() -> void:
	position = follow_target.position + displacement
	position.x = clamp(position.x, x_min, x_max)
	position.y = clamp(position.y, y_min, 9999)
