extends Node3D

func _ready():
	# Create canvas layer (renders behind 3D by default with negative layer)
	var canvas = CanvasLayer.new()
	canvas.layer = -10  # Behind 3D content

	# Add simple 2D texture
	var texture_rect = TextureRect.new()
	texture_rect.texture = preload("res://assets/2D Skybox/skybox_Background.png")
	texture_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	texture_rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	texture_rect.set_anchors_preset(Control.PRESET_FULL_RECT)

	canvas.add_child(texture_rect)
	add_child(canvas)
	
