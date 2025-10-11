class_name Penguin
extends CharacterBody3D

@export var max_speed = 5.0
@export var jump_velocity = 9.0
@export var acceleration = 5.0
@export var rotation_speed = 720.0

var target_rotation = 0

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
	
	var direction = 0
	if Input.is_action_pressed("move_left"):
		direction = -1
	if Input.is_action_pressed("move_right"):
		direction = 1
	
	if direction != 0:
		velocity.x = move_toward(velocity.x, max_speed * direction, acceleration * delta)
		target_rotation = 90 * direction
	else:
		velocity.x = move_toward(velocity.x, 0, acceleration * delta)
	
	move_and_slide()
	$ModelContainer.rotation_degrees.y = move_toward($ModelContainer.rotation_degrees.y, target_rotation, rotation_speed * delta)
	
	var blend = velocity.x / max_speed
	$ModelContainer/AnimationTree.set("parameters/blend_position", blend)
