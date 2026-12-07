extends SceneTree

var _failures: Array[String] = []
var _room: Node2D = null
var _player: Player = null
var _rc: RealityController = null


func _init() -> void:
	call_deferred("_run_suite")


func _run_suite() -> void:
	var packed := load("res://scenes/rooms/room_01_llegada.tscn") as PackedScene
	_check(packed != null, "Load room_01_llegada.tscn")
	if packed == null:
		_finish()
		return

	_room = packed.instantiate()
	root.add_child(_room)
	await _step_frames(3)

	_player = _room.get_node("Player") as Player
	_rc = _room.get_node("RealityController") as RealityController
	_check(_player != null and _rc != null, "Player and RealityController present")

	await _test_1_tilemap_layers()
	await _test_2_walk_jump_land()
	await _test_3_plane_shift_preserves_velocity()
	await _test_4_cooldown_and_buffer()
	await _test_5_solid_wall_rejects_without_cooldown()
	await _test_6_edge_correction()
	await _test_7_plane_loss_coyote_once()
	await _test_8_fall_attribution_and_respawn()

	_room.queue_free()
	await process_frame
	_finish()


func _test_1_tilemap_layers() -> void:
	var comun := _room.get_node("ComunLayer") as TileMapLayer
	var manifiesta := _room.get_node("ManifiestaLayer") as TileMapLayer
	var oculta := _room.get_node("OcultaLayer") as TileMapLayer
	_check(comun != null and comun.tile_set.get_physics_layer_collision_layer(0) == 1, "T1: ComunLayer physics layer == 1")
	_check(manifiesta != null and manifiesta.tile_set.get_physics_layer_collision_layer(0) == 2, "T1: ManifiestaLayer physics layer == 2")
	_check(oculta != null and oculta.tile_set.get_physics_layer_collision_layer(0) == 4, "T1: OcultaLayer physics layer == 4")


func _test_2_walk_jump_land() -> void:
	_room.reset_room()
	await _step_frames(3)
	var start_x := _player.global_position.x
	_check(_player.is_on_floor(), "T2: Player starts on floor")

	Input.action_press("move_right")
	await _step_frames(10)
	Input.action_release("move_right")
	_check(_player.global_position.x > start_x + 4.0, "T2: Player walks right")

	Input.action_press("jump")
	await _step_frames(2)
	Input.action_release("jump")
	_check(_player.velocity.y < -100.0 and not _player.is_on_floor(), "T2: Player jumps upward")

	await _step_frames(48)
	_check(_player.is_on_floor(), "T2: Player lands back on Manifiesta")


func _test_3_plane_shift_preserves_velocity() -> void:
	_room.reset_room()
	await _step_frames(3)
	_check(_player.collision_mask == 3, "T3: Initial collision_mask == 3 (Comun|Manifiesta)")

	# Salto real en carrera antes de cambiar de plano en el aire.
	Input.action_press("move_right")
	await _step_frames(4)
	Input.action_press("jump")
	await _step_frames(3)
	Input.action_release("jump")
	var vx_before := _player.velocity.x
	var vy_before := _player.velocity.y
	_check(not _player.is_on_floor() and vx_before > 30.0 and vy_before < -120.0, "T3: Mid-air momentum established before shift")

	_rc.request_shift()
	await _step_frames(1)
	Input.action_release("move_right")
	_check(_rc.current_plane == Planes.Id.OCULTA, "T3: Shifted to OCULTA")
	_check(_player.collision_mask == 5, "T3: collision_mask updated to 5 (Comun|Oculta)")
	_check(_player.velocity.x >= vx_before and _player.velocity.y < -100.0, "T3: Velocity preserved across plane shift")
	_check(_rc.is_on_cooldown(), "T3: Cooldown armed after accepted shift")


func _test_4_cooldown_and_buffer() -> void:
	# Continúa desde T3 donde el cooldown de 180 ms acaba de iniciarse en OCULTA.
	_rc.request_shift()
	await _step_frames(1)
	_check(_rc.current_plane == Planes.Id.OCULTA, "T4: Cooldown blocks immediate shift back")

	# Avanzar ~133 ms (8 frames a 60 Hz): el cooldown restante (~30 ms) cae dentro del buffer de 80 ms.
	await _step_frames(8)
	_rc.request_shift()
	await _step_frames(5)
	_check(_rc.current_plane == Planes.Id.MANIFIESTA, "T4: Buffered shift fires once cooldown expires")


func _test_5_solid_wall_rejects_without_cooldown() -> void:
	_room.reset_room()
	await _step_frames(2)
	# Bloque exclusivo de Oculta en tiles x=1..2, y=7..8 -> mundo x=16..48, y=112..144.
	_player.global_position = Vector2(32.0, 134.0)
	await _step_frames(2)

	var rejected := [false]
	var conn := func(_c: Planes.Id, _t: Planes.Id) -> void:
		rejected[0] = true
	_rc.shift_rejected.connect(conn, CONNECT_ONE_SHOT)

	_rc.request_shift()
	await _step_frames(2)
	_check(rejected[0], "T5: shift_rejected signal emitted inside solid Oculta wall")
	_check(_rc.current_plane == Planes.Id.MANIFIESTA, "T5: Plane remains MANIFIESTA after rejection")
	_check(not _rc.is_on_cooldown(), "T5: Rejection does NOT trigger shift cooldown")


func _test_6_edge_correction() -> void:
	_room.reset_room()
	await _step_frames(2)
	# El borde derecho del bloque de Oculta (x=1..2) está en x=48.
	# En x=52, el query shape del jugador (ancho 12 - 1 = 11 -> semiancho 5.5) llega a 46.5 (roza 1.5 px).
	_player.global_position = Vector2(52.0, 134.0)
	_player.velocity = Vector2(45.0, 0.0)

	var recorded_offset := [Vector2.ZERO]
	var conn := func(_p: Planes.Id, offset: Vector2) -> void:
		recorded_offset[0] = offset
	_rc.plane_changed.connect(conn, CONNECT_ONE_SHOT)

	_rc.request_shift()
	await _step_frames(1)
	_check(_rc.current_plane == Planes.Id.OCULTA, "T6: Edge-grazing shift accepted via edge correction")
	_check(recorded_offset[0] == Vector2(2.0, 0.0), "T6: Applied 2px horizontal edge correction (got %s)" % [recorded_offset[0]])
	_check(_player.velocity.x > 15.0, "T6: Preserved horizontal momentum after edge correction")


func _test_7_plane_loss_coyote_once() -> void:
	_room.reset_room()
	await _step_frames(3)
	# Ledge exclusivo de Manifiesta en x=5, y=9 -> centro x=88, top y=144 -> jugador y=134.
	_player.global_position = Vector2(88.0, 134.0)
	await _step_frames(3)
	_check(_player.is_on_floor(), "T7: Standing on Manifiesta-only ledge")

	_rc.request_shift()
	await _step_frames(2)
	_check(_rc.current_plane == Planes.Id.OCULTA, "T7: Shifted to OCULTA off Manifiesta ledge")
	_check(not _player.is_on_floor(), "T7: Floor disappeared beneath player")
	_check(_player.is_plane_coyote_active(), "T7: Plane-loss coyote time armed")

	Input.action_press("jump")
	await _step_frames(2)
	Input.action_release("jump")
	_check(_player.velocity.y < -150.0, "T7: Plane-loss coyote jump succeeded")

	# Esperar >180 ms para que expire el cooldown mientras sigue en el aire, mover sobre el hueco y cambiar otra vez.
	await _step_frames(13)
	_player.global_position = Vector2(104.0, 100.0)
	_player.velocity = Vector2(0.0, 20.0)
	_rc.request_shift()
	await _step_frames(2)
	_check(not _player.is_plane_coyote_active(), "T7: Second mid-air shift does NOT rearm coyote time")

	var vy_before := _player.velocity.y
	Input.action_press("jump")
	await _step_frames(2)
	Input.action_release("jump")
	_check(_player.velocity.y > vy_before, "T7: Mid-air jump blocked after plane-coyote already used")


func _test_8_fall_attribution_and_respawn() -> void:
	_room.reset_room()
	await _step_frames(3)
	_player.global_position = Vector2(88.0, 134.0)
	await _step_frames(3)

	_rc.request_shift()
	await _step_frames(2)
	# Posicionar justo sobre el límite de caída manteniendo la ventana reciente de pérdida de piso.
	_player.global_position = Vector2(88.0, 190.0)
	_player.velocity = Vector2(0.0, 140.0)
	await _step_frames(6)

	_check(_room.last_failure_reason == "Caída · el suelo desapareció al cambiar", "T8: Failure attribution recorded accurately (got '%s')" % [_room.last_failure_reason])
	_check(_rc.current_plane == Planes.Id.MANIFIESTA, "T8: Respawned in MANIFIESTA")
	_check(_player.global_position.distance_to(Vector2(68.0, 134.0)) < 1.0, "T8: Respawned at SpawnPoint")
	_check(_player.velocity == Vector2.ZERO, "T8: Velocity cleared on respawn")


func _step_frames(count: int) -> void:
	for _i in range(count):
		await physics_frame


func _check(condition: bool, label: String) -> void:
	if condition:
		print("[PASS] " + label)
	else:
		print("[FAIL] " + label)
		_failures.append(label)


func _finish() -> void:
	if _failures.is_empty():
		print("ALL TESTS PASSED")
		quit(0)
	else:
		push_error("%d test(s) failed." % _failures.size())
		quit(1)
