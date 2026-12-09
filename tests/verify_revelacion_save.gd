extends SceneTree

const Room := preload("res://scenes/rooms/room_02_revelacion.tscn")

var _save_path := "user://verify_revelacion_%d.cfg" % OS.get_process_id()
var _room: Node2D
var _failed := false


func _init() -> void:
	call_deferred("_run")


func _run() -> void:
	await _reopen()
	_check(not _room.reality.in_occult, "Una partida sin guardado empieza en Manifiesta")

	Input.action_press("observe_reality")
	await _frames(2)
	Input.action_release("observe_reality")
	_check(not FileAccess.file_exists(_save_path), "Observar no escribe un guardado")

	_room.player.global_position = Vector2(36, 134)
	await _frames(2)
	await _tap("shift_reality")
	_check(not FileAccess.file_exists(_save_path), "Un cambio bloqueado no escribe un guardado")

	_room.player.global_position = Vector2(164, 125)
	await _frames(2)
	await _tap("shift_reality")
	_check(_room.reality.in_occult and FileAccess.file_exists(_save_path),
		"Un cambio aceptado guarda Oculta")
	await _reopen()
	_check(_room.reality.in_occult and _room.player.collision_mask == 3
		and _room.player.global_position.distance_to(Vector2(68, 134)) < 1.0
		and _room.get_node("OccultTerrain").visible and not _room.get_node("OccultPreview").visible,
		"Reabrir restaura Oculta, sus colisiones y sus sprites en el punto seguro")

	await _tap("reset_room")
	await _reopen()
	_check(not _room.reality.in_occult and _room.player.collision_mask == 1,
		"Reiniciar guarda Manifiesta para la próxima carga")

	await _tap("shift_reality")
	_room.player.global_position.y = 197.0
	await _frames(2)
	await _reopen()
	_check(not _room.reality.in_occult, "Caer también guarda el retorno a Manifiesta")

	var invalid := ConfigFile.new()
	invalid.set_value("revelacion", "version", 99)
	invalid.set_value("revelacion", "reality", "oculta")
	_check(invalid.save(_save_path) == OK, "Se crea el guardado de versión desconocida")
	await _reopen()
	_check(not _room.reality.in_occult, "Un guardado incompatible vuelve a Manifiesta")

	DirAccess.remove_absolute(_save_path)
	quit(1 if _failed else 0)


func _reopen() -> void:
	if is_instance_valid(_room):
		_room.queue_free()
		await process_frame
	_room = Room.instantiate()
	_room.save_path = _save_path
	root.add_child(_room)
	await _frames(3)


func _tap(action: StringName) -> void:
	Input.action_press(action)
	await _frames(2)
	Input.action_release(action)


func _frames(count: int) -> void:
	for step in range(count):
		await physics_frame


func _check(ok: bool, message: String) -> void:
	print("[PASS] " if ok else "[FAIL] ", message)
	_failed = _failed or not ok
