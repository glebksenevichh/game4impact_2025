extends MeshInstance3D

var quad = MeshInstance3D.new()
var quad_mesh = QuadMesh.new()

func _ready():
	quad_mesh.size = Vector2(200, 100)
	quad.mesh = quad_mesh

	# Create shader material
	var material = ShaderMaterial.new()
	material.shader = preload("res://assets/background.gdshader")
	quad.material_override = material

	quad.position = Vector3(0, 0, -100)
	add_child(quad)
