extends Camera3D

@export var follow_target: Penguin
@export var follow_speed = 5.0
@export var x_min: float
@export var x_max: float
@export var y_min: float
var displacement

func _ready():
	displacement = position - follow_target.position

func _process(delta: float) -> void:
	#displacement.x = follow_target.velocity.x * 5
	position = position.move_toward(follow_target.position + displacement, follow_speed * delta)
	position.x = clamp(position.x, x_min, x_max)
	position.y = clamp(position.y, y_min, 9999)
