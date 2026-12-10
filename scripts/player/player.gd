class_name Player
extends CharacterBody2D

signal motion_resolved

@export_group("Movimiento")
@export var move_speed: float = 108.0
@export var acceleration: float = 1200.0
@export var friction: float = 1400.0
@export var air_acceleration: float = 900.0
@export var jump_velocity: float = -235.0
@export var gravity: float = 680.0
@export var fall_gravity_multiplier: float = 1.35
@export var max_fall_speed: float = 340.0

@export var jump_buffer_ms: int = 80
@export var coyote_time_ms: int = 90

var _jump_buffer: float = 0.0
var _coyote_time: float = 0.0


func _physics_process(delta: float) -> void:
	var axis := Input.get_axis("move_left", "move_right")
	var grounded := is_on_floor()
	var rate := acceleration if grounded else air_acceleration
	if absf(axis) <= 0.05:
		rate = friction if grounded else air_acceleration * 0.55
	velocity.x = move_toward(velocity.x, axis * move_speed, rate * delta)

	if not grounded:
		var gravity_scale := fall_gravity_multiplier if velocity.y > 0.0 else 1.0
		velocity.y = minf(max_fall_speed, velocity.y + gravity * gravity_scale * delta)

	_jump_buffer = maxf(0.0, _jump_buffer - delta)
	_coyote_time = float(coyote_time_ms) / 1000.0 if grounded else maxf(0.0, _coyote_time - delta)
	if Input.is_action_just_pressed("jump"):
		_jump_buffer = float(jump_buffer_ms) / 1000.0
	if _jump_buffer > 0.0 and (grounded or _coyote_time > 0.0):
		velocity.y = jump_velocity
		_jump_buffer = 0.0
		_coyote_time = 0.0

	move_and_slide()
	motion_resolved.emit()


func respawn_at(pos: Vector2) -> void:
	global_position = pos
	velocity = Vector2.ZERO
	_jump_buffer = 0.0
	_coyote_time = 0.0
	reset_physics_interpolation()
