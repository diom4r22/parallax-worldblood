extends SceneTree

const Arena := preload("res://scenes/rooms/room_03_custodio_ola.tscn")
const Combat := preload("res://scripts/rooms/room_03_custodio.gd")

var _arena: Combat
var _failed := false


func _init() -> void:
	call_deferred("_run")


func _run() -> void:
	_arena = Arena.instantiate() as Combat
	root.add_child(_arena)
	await _until_phase(Combat.Phase.WARNING)
	_check(_arena.reality.in_occult and not _arena.precise_prompt.visible,
		"El laboratorio empieza en Oculta y el aviso pide un salto")
	var warning_ticks := await _count_phase(Combat.Phase.WARNING)
	_check(warning_ticks == 33, "Aviso de 550 ms a 60 Hz")
	_check(_arena._wave_bounds() == Rect2(160, 136, 16, 8), "Salida en (160, 136) y volumen de 16 × 8")
	await physics_frame
	var distance := 160.0 - _arena._wave_bounds().position.x
	_check(absf(distance - 2.6) < 0.001, "Velocidad hacia la izquierda: 156 px/s")

	var flight_ticks := 1 + await _count_phase(Combat.Phase.IMPACT)
	_check(flight_ticks == 68, "El recorrido dura 68 pasos hasta salir por el borde izquierdo")
	_check(_arena.health == 3, "El guerrero quieto recibe un punto de daño una vez por ola")

	_arena.reset_room()
	await _until_phase(Combat.Phase.IMPACT)
	await _tap("shift_reality")
	_check(not _arena.reality.in_occult and _arena.combat_label.text.contains("Eco · origen Oculta"),
		"Manifiesta muestra el eco de la ola de Oculta")
	await _until_phase(Combat.Phase.RECOVERY)
	_check(_arena.health == 4 and _arena.counters == 0,
		"El eco atraviesa al guerrero sin daño ni apertura")

	for trigger_x: float in [128.0, 112.0]:
		_arena.reset_room()
		await _until_phase(Combat.Phase.IMPACT)
		await _until_front(trigger_x)
		await _tap("jump")
		await _until_front(92.0)
		_check(_arena._wave_bounds().end.x > 96.0 and _arena._player_bounds().end.y <= 136.0,
			"Al saltar con el frente cerca de x=%d, la ola pasa debajo del guerrero" % trigger_x)
		await _until_phase(Combat.Phase.RECOVERY)
		_check(_arena.health == 4, "El salto desde x=%d evita el daño en Oculta" % trigger_x)

	await _tap("reset_room")
	_check(_arena.phase == Combat.Phase.WAIT and _arena.reality.in_occult and _arena.health == 4,
		"Reiniciar vuelve a colocar al guerrero en Oculta")
	quit(1 if _failed else 0)


func _until_front(x: float) -> void:
	for step in range(70):
		if _arena.phase == Combat.Phase.IMPACT and _arena._wave_bounds().position.x <= x:
			return
		await physics_frame
	_check(false, "El frente llegó a x=%d" % x)


func _until_phase(expected: Combat.Phase) -> void:
	for step in range(160):
		if _arena.phase == expected:
			return
		await physics_frame
	_check(false, "Se alcanzó la fase %s" % expected)


func _count_phase(expected: Combat.Phase) -> int:
	var frames := 0
	while _arena.phase == expected and frames < 160:
		await physics_frame
		frames += 1
	return frames


func _tap(action: StringName) -> void:
	Input.action_press(action)
	await physics_frame
	await physics_frame
	Input.action_release(action)


func _check(ok: bool, label: String) -> void:
	print("[PASS] " if ok else "[FAIL] ", label)
	_failed = _failed or not ok
