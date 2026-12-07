class_name RealityController
extends Node

## Controlador autoritativo del cambio de plano (GDD Maestro v1.0, pág. 53).
## Captura solicitudes con buffer, valida destino (con corrección de borde) y aplica en el mismo paso de física.

signal plane_changed(new_plane: Planes.Id, correction_offset: Vector2)
signal shift_rejected(current_plane: Planes.Id, target_plane: Planes.Id)

@export var shift_cooldown_ms: int = 180
@export var shift_buffer_ms: int = 80
@export var edge_correction_max_px: int = 3
@export var query_inset_px: float = 0.5

var current_plane: Planes.Id = Planes.Id.MANIFIESTA
var _cooldown_timer: float = 0.0
var _buffer_timer: float = 0.0
var _input_locked: bool = false
var _player: Player = null
var _query_shape: RectangleShape2D = RectangleShape2D.new()


func _ready() -> void:
	# La habitación dirige el orden exacto de ejecución en _physics_process.
	set_physics_process(false)


func setup(player: Player, initial_plane: Planes.Id = Planes.Id.MANIFIESTA) -> void:
	_player = player
	force_plane(initial_plane)


func set_input_locked(locked: bool) -> void:
	_input_locked = locked
	if locked:
		clear_requests()


func request_shift() -> void:
	if _input_locked:
		return
	_buffer_timer = float(shift_buffer_ms) / 1000.0


func clear_requests() -> void:
	_buffer_timer = 0.0
	_cooldown_timer = 0.0


func is_on_cooldown() -> bool:
	return _cooldown_timer > 0.0


func force_plane(plane: Planes.Id) -> void:
	current_plane = plane
	if _player != null:
		_player.collision_mask = Planes.get_terrain_mask(current_plane)
	plane_changed.emit(current_plane, Vector2.ZERO)


func step_physics(delta: float) -> void:
	if _cooldown_timer > 0.0:
		_cooldown_timer = maxf(0.0, _cooldown_timer - delta)
	if _buffer_timer > 0.0:
		_buffer_timer = maxf(0.0, _buffer_timer - delta)

	if _player == null or _input_locked:
		return

	if _buffer_timer > 0.0 and _cooldown_timer <= 0.0:
		_attempt_shift()


func _attempt_shift() -> void:
	var target_plane := Planes.get_other_plane(current_plane)
	var valid_offset = _find_valid_shift_offset(target_plane)

	if valid_offset == null:
		# Rechazo: consume la solicitud sin activar la cadencia (GDD Maestro v1.0, pág. 53).
		_buffer_timer = 0.0
		_player.on_shift_rejected()
		shift_rejected.emit(current_plane, target_plane)
		return

	var offset: Vector2 = valid_offset
	var was_on_floor := _player.is_on_floor()

	_player.global_position += offset
	current_plane = target_plane
	_player.collision_mask = Planes.get_terrain_mask(current_plane)
	_cooldown_timer = float(shift_cooldown_ms) / 1000.0
	_buffer_timer = 0.0

	_player.on_plane_shifted(was_on_floor, current_plane)
	plane_changed.emit(current_plane, offset)


func _find_valid_shift_offset(target_plane: Planes.Id) -> Variant:
	var space_state := _player.get_world_2d().direct_space_state
	if space_state == null:
		return Vector2.ZERO

	var base_size := _player.get_collision_extents_size()
	var inset := clampf(query_inset_px, 0.0, 2.0)
	_query_shape.size = Vector2(
		maxf(2.0, base_size.x - inset * 2.0),
		maxf(2.0, base_size.y - inset * 2.0)
	)

	var target_mask := Planes.get_terrain_mask(target_plane)
	var origin_mask := Planes.get_terrain_mask(current_plane)
	var base_transform := _player.get_collision_global_transform()

	# 1. Comprobar primero el punto exacto en el destino.
	if _is_transform_free(space_state, base_transform, target_mask):
		return Vector2.ZERO

	# 2. En un roce de borde, probar desplazamientos de 1 a N píxeles (del menor al mayor).
	# Solo aceptar si el desplazamiento también es seguro en el plano de origen.
	for d in range(1, edge_correction_max_px + 1):
		var candidates := [
			Vector2(0.0, -float(d)),
			Vector2(-float(d), 0.0),
			Vector2(float(d), 0.0),
			Vector2(0.0, float(d)),
		]
		for offset: Vector2 in candidates:
			var shifted_transform := base_transform.translated(offset)
			if (
				_is_transform_free(space_state, shifted_transform, target_mask)
				and _is_transform_free(space_state, shifted_transform, origin_mask)
				and _is_correction_path_free(space_state, base_transform, origin_mask, offset)
			):
				return offset

	return null


func _is_transform_free(space_state: PhysicsDirectSpaceState2D, xform: Transform2D, mask: int) -> bool:
	return space_state.intersect_shape(_make_shape_query(xform, mask), 1).is_empty()


func _make_shape_query(xform: Transform2D, mask: int) -> PhysicsShapeQueryParameters2D:
	var params := PhysicsShapeQueryParameters2D.new()
	params.shape = _query_shape
	params.transform = xform
	params.collision_mask = mask
	params.collide_with_bodies = true
	params.collide_with_areas = false
	params.margin = 0.0
	params.exclude = [_player.get_rid()]
	return params



func _is_correction_path_free(
	space_state: PhysicsDirectSpaceState2D, start: Transform2D, origin_mask: int, offset: Vector2
) -> bool:
	var params := _make_shape_query(start, origin_mask)
	params.motion = offset
	var fractions := space_state.cast_motion(params)
	return fractions.size() == 2 and fractions[0] >= 1.0
