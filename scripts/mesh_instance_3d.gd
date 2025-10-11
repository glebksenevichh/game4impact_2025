extends MeshInstance3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var local_y_axis = transform.basis.y
	var target_quat = Quaternion(local_y_axis, 90)
	transform.basis = Basis(target_quat)
