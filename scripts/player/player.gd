class_name Player
extends CharacterBody2D

## Protagonista 2D (GDD Maestro v1.0, pág. 53).
## Conserva velocidad, impulso de salto y fase de ataque al cambiar de plano.

signal health_changed(current: int, max_hp: int)

enum AttackPhase {
	IDLE,
	WINDUP,
	ACTIVE,
	RECOVERY,
}

@export_group("Combate")
@export var max_health: int = 4
@export var attack_windup_ms: int = 60
@export var attack_active_ms: int = 100
@export var attack_recovery_ms: int = 140

@export_group("Movimiento")
@export var move_speed: float = 108.0
@export var acceleration: float = 1200.0
@export var friction: float = 1400.0
@export var air_acceleration: float = 900.0
@export var jump_velocity: float = -235.0
@export var gravity: float = 680.0
@export var fall_gravity_multiplier: float = 1.35
@export var max_fall_speed: float = 340.0

@export_group("Márgenes")
@export var jump_buffer_ms: int = 80
@export var coyote_time_ms: int = 90
@export var plane_loss_coyote_ms: int = 90

var health: int = 4
var facing: int = 1
var last_shift_lost_floor_time: float = 0.0

var _move_input: float = 0.0
var _jump_buffer_timer: float = 0.0
var _coyote_timer: float = 0.0
var _plane_coyote_timer: float = 0.0
var _used_plane_coyote_in_air: bool = false

var _attack_phase: AttackPhase = AttackPhase.IDLE
var _attack_timer: float = 0.0
var _flash_timer: float = 0.0
var _reject_shake_timer: float = 0.0

@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var visuals: Node2D = $Visuals
@onready var slash_rect: ColorRect = $Visuals/SlashRect


func _ready() -> void:
	# La habitación dirige el orden exacto de ejecución en _physics_process.
	set_physics_process(false)
	health = max_health
	if slash_rect != null:
		slash_rect.visible = false
	health_changed.emit(health, max_health)


func collect_input() -> void:
	_move_input = Input.get_axis("move_left", "move_right")
	if Input.is_action_just_pressed("jump"):
		queue_jump()
	if Input.is_action_just_pressed("attack"):
		queue_attack()


func set_move_input(axis: float) -> void:
	_move_input = clampf(axis, -1.0, 1.0)


func queue_jump() -> void:
	_jump_buffer_timer = float(jump_buffer_ms) / 1000.0


func queue_attack() -> void:
	if _attack_phase == AttackPhase.IDLE:
		_attack_phase = AttackPhase.WINDUP
		_attack_timer = float(attack_windup_ms) / 1000.0


func get_attack_phase() -> AttackPhase:
	return _attack_phase


func is_plane_coyote_active() -> bool:
	return _plane_coyote_timer > 0.0


func get_collision_extents_size() -> Vector2:
	var rect := collision_shape.shape as RectangleShape2D
	if rect != null:
		return rect.size
	return Vector2(12.0, 20.0)


func get_collision_global_transform() -> Transform2D:
	return collision_shape.global_transform


func on_plane_shifted(was_on_floor: bool, _new_plane: Planes.Id) -> void:
	# Comprobar si el piso bajo el jugador desapareció en el plano nuevo.
	var has_floor_now := test_move(global_transform, Vector2(0.0, 2.0))
	if was_on_floor and not has_floor_now:
		last_shift_lost_floor_time = 1.5
		if not _used_plane_coyote_in_air:
			_plane_coyote_timer = float(plane_loss_coyote_ms) / 1000.0
			_coyote_timer = 0.0

	_flash_timer = 0.10


func on_shift_rejected() -> void:
	_reject_shake_timer = 0.14


func step_physics(delta: float) -> void:
	_update_timers(delta)
	_update_attack(delta)

	# Movimiento lateral
	if absf(_move_input) > 0.05:
		facing = 1 if _move_input > 0.0 else -1
		var accel := acceleration if is_on_floor() else air_acceleration
		velocity.x = move_toward(velocity.x, _move_input * move_speed, accel * delta)
	else:
		var decel := friction if is_on_floor() else air_acceleration * 0.55
		velocity.x = move_toward(velocity.x, 0.0, decel * delta)

	# Gravedad
	if not is_on_floor():
		var g := gravity * (fall_gravity_multiplier if velocity.y > 0.0 else 1.0)
		velocity.y = minf(max_fall_speed, velocity.y + g * delta)

	# Salto (piso normal, coyote normal o margen de salto tras perder piso por cambio)
	if _jump_buffer_timer > 0.0:
		var can_normal_jump := is_on_floor() or _coyote_timer > 0.0
		var can_plane_coyote_jump := _plane_coyote_timer > 0.0 and not _used_plane_coyote_in_air
		if can_normal_jump or can_plane_coyote_jump:
			velocity.y = jump_velocity
			_jump_buffer_timer = 0.0
			_coyote_timer = 0.0
			if can_plane_coyote_jump and not can_normal_jump:
				_used_plane_coyote_in_air = true
				_plane_coyote_timer = 0.0

	move_and_slide()

	if is_on_floor():
		_coyote_timer = float(coyote_time_ms) / 1000.0
		_plane_coyote_timer = 0.0
		_used_plane_coyote_in_air = false
		if velocity.y >= 0.0:
			last_shift_lost_floor_time = 0.0

	_update_visuals(delta)


func respawn_at(pos: Vector2) -> void:
	global_position = pos
	velocity = Vector2.ZERO
	_move_input = 0.0
	_jump_buffer_timer = 0.0
	_coyote_timer = 0.0
	_plane_coyote_timer = 0.0
	_used_plane_coyote_in_air = false
	last_shift_lost_floor_time = 0.0
	_attack_phase = AttackPhase.IDLE
	_attack_timer = 0.0
	_flash_timer = 0.0
	_reject_shake_timer = 0.0
	health = max_health
	health_changed.emit(health, max_health)
	_update_visuals(0.0)


func _update_timers(delta: float) -> void:
	if _jump_buffer_timer > 0.0:
		_jump_buffer_timer = maxf(0.0, _jump_buffer_timer - delta)
	if _coyote_timer > 0.0:
		_coyote_timer = maxf(0.0, _coyote_timer - delta)
	if _plane_coyote_timer > 0.0:
		_plane_coyote_timer = maxf(0.0, _plane_coyote_timer - delta)
	if last_shift_lost_floor_time > 0.0:
		last_shift_lost_floor_time = maxf(0.0, last_shift_lost_floor_time - delta)


func _update_attack(delta: float) -> void:
	if _attack_phase == AttackPhase.IDLE:
		return
	_attack_timer -= delta
	if _attack_timer > 0.0:
		return

	match _attack_phase:
		AttackPhase.WINDUP:
			_attack_phase = AttackPhase.ACTIVE
			_attack_timer = float(attack_active_ms) / 1000.0
		AttackPhase.ACTIVE:
			_attack_phase = AttackPhase.RECOVERY
			_attack_timer = float(attack_recovery_ms) / 1000.0
		AttackPhase.RECOVERY:
			_attack_phase = AttackPhase.IDLE
			_attack_timer = 0.0


func _update_visuals(delta: float) -> void:
	if visuals == null:
		return

	visuals.scale.x = float(facing)

	if slash_rect != null:
		slash_rect.visible = _attack_phase == AttackPhase.ACTIVE

	if _flash_timer > 0.0:
		_flash_timer = maxf(0.0, _flash_timer - delta)
		visuals.modulate = Color(1.4, 1.4, 1.4, 1.0)
	elif _reject_shake_timer > 0.0:
		_reject_shake_timer = maxf(0.0, _reject_shake_timer - delta)
		visuals.position.x = sin(_reject_shake_timer * 90.0) * 1.5
		visuals.modulate = Color(1.3, 0.55, 0.55, 1.0)
	else:
		visuals.position.x = 0.0
		visuals.modulate = Color.WHITE
