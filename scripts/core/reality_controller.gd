class_name RealityController
extends Node

signal changed
signal rejected

const OCCULT_LAYER := 1 << 1
const SUCCESS_COOLDOWN := 0.180
const INPUT_BUFFER := 0.080
const EDGE_LIMIT := 3

var in_occult := false
var observing := false

var _cooldown := 0.0
var _request_left := 0.0
var _player: Player
var _collider: CollisionShape2D
var _probe := RectangleShape2D.new()
var _base_mask: int


func setup(player: Player) -> void:
	_player = player
	_collider = player.get_node("CollisionShape2D")
	_base_mask = player.collision_mask
	# Allow ordinary floor contact without treating it as a blocked shift.
	_probe.size = (_collider.shape as RectangleShape2D).size - Vector2.ONE


func reset(restore_occult: bool = false) -> void:
	_cooldown = 0.0
	_request_left = 0.0
	in_occult = restore_occult
	observing = false
	_player.collision_mask = (_base_mask | OCCULT_LAYER) if in_occult else _base_mask
	changed.emit()


func step(delta: float) -> void:
	var preview := not in_occult and Input.is_action_pressed("observe_reality")
	if observing != preview:
		observing = preview
		changed.emit()

	_cooldown = maxf(0.0, _cooldown - delta)
	_request_left = maxf(0.0, _request_left - delta)
	if Input.is_action_just_pressed("shift_reality"):
		_request_left = INPUT_BUFFER
	if _request_left > 0.0 and _cooldown <= 0.0:
		_request_left = 0.0
		_shift()


func _shift() -> void:
	var target_mask := _base_mask if in_occult else _base_mask | OCCULT_LAYER
	var offset = _find_offset(target_mask)
	if offset == null:
		rejected.emit()
		return

	_player.global_position += offset as Vector2
	_player.collision_mask = target_mask
	in_occult = not in_occult
	observing = false
	_cooldown = SUCCESS_COOLDOWN
	changed.emit()


func _find_offset(target_mask: int) -> Variant:
	var space := _player.get_world_2d().direct_space_state
	var start := _collider.global_transform
	if space.intersect_shape(_query(start, target_mask), 1).is_empty():
		return Vector2.ZERO

	var origin_mask := _player.collision_mask
	for distance in range(1, EDGE_LIMIT + 1):
		for direction: Vector2 in [Vector2.UP, Vector2.LEFT, Vector2.RIGHT, Vector2.DOWN]:
			var offset := direction * distance
			var end := start.translated(offset)
			if not space.intersect_shape(_query(end, target_mask), 1).is_empty():
				continue
			if not space.intersect_shape(_query(end, origin_mask), 1).is_empty():
				continue
			var sweep := _query(start, origin_mask)
			sweep.motion = offset
			var fractions := space.cast_motion(sweep)
			if fractions.size() == 2 and fractions[0] >= 1.0:
				return offset
	return null


func _query(transform: Transform2D, mask: int) -> PhysicsShapeQueryParameters2D:
	var query := PhysicsShapeQueryParameters2D.new()
	query.shape = _probe
	query.transform = transform
	query.collision_mask = mask
	query.exclude = [_player.get_rid()]
	return query
