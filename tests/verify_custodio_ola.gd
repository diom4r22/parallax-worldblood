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
	_check(_arena.custodian_pose.texture.resource_path.get_file() == "custodio_wave_warning.png"
		and _arena.custodian_pose.global_position == Vector2(176, 144)
		and _arena.custodian_pose.offset == Vector2(0, -24),
		"La pose baja conserva el apoyo del Custodio")
	_check(_has_wave_art("warning_ground") and _arena.cut_vfx.position == Vector2(160, 136),
		"El aviso queda fijo en el punto de salida")
	var warning_ticks := await _count_phase(Combat.Phase.WARNING)
	_check(warning_ticks == 33, "Aviso de 550 ms a 60 Hz")
	_check(_arena._wave_bounds() == Rect2(160, 136, 16, 8), "Salida en (160, 136) y volumen de 16 × 8")
	await physics_frame
	var distance := 160.0 - _arena._wave_bounds().position.x
	_check(absf(distance - 2.6) < 0.001, "Velocidad hacia la izquierda: 156 px/s")

	_check(_has_wave_art("solid") and not _arena.cut_vfx.centered
		and _arena.cut_vfx.position == _arena._wave_bounds().position,
		"La cresta sólida sigue el frente del rectángulo de daño")
	var flight_ticks := 1 + await _count_phase(Combat.Phase.IMPACT)
	_check(flight_ticks == 68, "El recorrido dura 68 pasos hasta salir por el borde izquierdo")
	_check(not _arena.cut_vfx.visible, "La cresta desaparece al terminar su recorrido")
	_check(_arena.health == 3, "El guerrero quieto recibe un punto de daño una vez por ola")

	_arena.reset_room()
	await _until_phase(Combat.Phase.IMPACT)
	await _tap("shift_reality")
	_check(not _arena.reality.in_occult and _arena.combat_label.text.contains("Eco · origen Oculta"),
		"Manifiesta muestra el eco de la ola de Oculta")
	_check(_has_wave_art("echo") and _arena.cut_vfx.position == _arena._wave_bounds().position,
		"El eco conserva la trayectoria y el anclaje de la ola")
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


func _has_wave_art(variant: String) -> bool:
	return (_arena.cut_vfx.visible and _arena.cut_vfx.texture != null
		and _arena.cut_vfx.texture.resource_path.get_file() == "custodio_wave_%s.png" % variant)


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
