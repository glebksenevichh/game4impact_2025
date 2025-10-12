class_name Penguin
extends CharacterBody3D

signal jumped
signal sliding_started
signal sliding_finished
signal walking_started
signal walking_finished

@export var base_speed = 5.0
@export var airbone_speed_increase = 5.0
@export var jump_velocity = 9.0
@export var acceleration = 5.0
@export var rotation_speed = 720.0
@export var up_slope_speed_decrease = 1.0
@export var down_slope_speed_increase = 0
@export var up_slope_speed_decrease_while_sliding = 20.0
@export var down_slope_speed_increase_while_sliding = 20.0
@export var height_to_kill = -5.0
@export var water_level = 0.0
@export var ui: UIFade

var max_speed = 0
var target_rotation_y = 0
var target_rotation_z = 0
var is_sliding = false
var last_frame_position: Vector3
var animation_blend = 0
var xform: Transform3D
var has_landed = false
var smooth_normal = Vector3.UP
var splash
var checkpoint_position: Vector3
var has_died = false
var was_walking = false 
var was_sliding = false
var z_pos

func _ready():
	z_pos = position.z
	checkpoint_position = position
	$XRotator/AnimationPlayer.animation_finished.connect(_on_animation_finished)
	max_speed = base_speed
	splash = preload("res://scenes/splash.tscn")

func _physics_process(delta: float) -> void:
	# Set to correct Z
	position.z = z_pos
	
	# Add the gravity.
	if not is_on_floor():
		has_landed = false
		velocity += get_gravity() * 3 * delta
		# Stop walking sound when leaving ground
		if was_walking:
			walking_finished.emit()
			was_walking = false
		# Stop sliding sound when leaving ground
		if was_sliding:
			sliding_finished.emit()
			was_sliding = false
	
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
		is_sliding = false
		jumped.emit()
		if !is_sliding:
			$XRotator/AnimationTree.active = false
			$XRotator/AnimationPlayer.play("jump")
	
	# Handle movement.
	var direction = 0
	if Input.is_action_pressed("move_left"):
		direction = -1
	if Input.is_action_pressed("move_right"):
		direction = 1
	
	# Handle acceleration and setting target rotation.
	if direction != 0:
		velocity.x = move_toward(velocity.x, max_speed * direction, acceleration * delta)
		target_rotation_z = 180 * (direction + 1.0) / 2.0
		target_rotation_y = 180 * (direction + 1.0) / 2.0
		# Only start walking if on floor and wasn't walking before
		if is_on_floor() and not was_walking and not is_sliding:
			walking_started.emit()
			was_walking = true
	else:
		velocity.x = move_toward(velocity.x, 0, acceleration * delta)
		# Only stop walking if was walking before
		if was_walking:
			walking_finished.emit()
			was_walking = false
	
	# Manage sliding controls
	if Input.is_action_just_pressed("slide"):
		if is_on_floor():
			is_sliding = true
			if was_walking:
				walking_finished.emit()
				was_walking = false
			sliding_started.emit()
			was_sliding = true
	
	if Input.is_action_just_released("slide"):
		is_sliding = false
		if was_sliding:
			sliding_finished.emit()
			was_sliding = false
	
	# Stop sliding sound if left ground while sliding
	if not is_on_floor() and is_sliding:
		sliding_finished.emit()
		is_sliding = false
	
	# Handle blending between idle, waddle, and slide animations.
	if is_sliding:
		animation_blend = move_toward(animation_blend, -1, 10.0 * delta)
	else:
		var target = (abs(velocity.x) / max_speed) * 2
		animation_blend = move_toward(animation_blend, target, 5.0 * delta)
	$XRotator/AnimationTree.set("parameters/blend_position", animation_blend)
	
	# Calculate dot product between surface and Vector3.Down
	var normal = $RayDown.get_collision_normal()
	var slope_angle_factor = normal.dot(Vector3.DOWN)
	var position_delta = position.y - last_frame_position.y
	
	# Speed increase while mid-air
	var target_speed = base_speed
	
	# Going down slope
	if (position_delta < 0):
		if is_sliding:
			target_speed = base_speed + down_slope_speed_increase_while_sliding* abs(slope_angle_factor)
		else:
			target_speed = base_speed + down_slope_speed_increase * abs(slope_angle_factor)
	# Going up slope
	if (position_delta > 0):
		if is_sliding:
			target_speed = base_speed - up_slope_speed_decrease_while_sliding * abs(slope_angle_factor)
		else:
			target_speed = base_speed - up_slope_speed_decrease * abs(slope_angle_factor)
	
	if !is_on_floor():
		target_speed += airbone_speed_increase
	
	# Setting the max speed
	max_speed = move_toward(max_speed, target_speed, acceleration * delta)
	
	if is_on_floor():
		smooth_normal = smooth_normal.move_toward(normal, 3 * delta)
		align_with_floor(smooth_normal)
		$XRotator.global_transform = xform
	
	$XRotator/YRotator.rotation_degrees.y = move_toward($XRotator/YRotator.rotation_degrees.y, target_rotation_y, rotation_speed * delta)
	
	last_frame_position = position
	
	if is_on_floor():
		if !has_landed:
			$XRotator/AnimationTree.active = false
			$XRotator/AnimationPlayer.play("land")
			is_sliding = false
			has_landed = true
	
	if position.y < height_to_kill:
		_die()
	
	if position.y < water_level:
		var new_splash = splash.instantiate()
		new_splash.position = Vector3(position.x, water_level, position.z)
	
	# Move the penguin!
	move_and_slide()
	

func align_with_floor(floor_normal):
	xform = $XRotator.global_transform
	xform.basis.y = floor_normal
	xform.basis.x = -xform.basis.z.cross(floor_normal)
	xform.basis = xform.basis.orthonormalized()
	

func _on_animation_finished(anim_name: String):
	if anim_name == "jump":
		$XRotator/AnimationTree.active = true
	if anim_name == "land":
		$XRotator/AnimationTree.active = true

func _die():
	if !has_died:
		has_died = true
		ui.full_fade()
		$DeathTimer.start()

func _on_death_timer_timeout() -> void:
	print("revived")
	position = checkpoint_position
	has_died = false
