extends SceneTree

const Arena := preload("res://scenes/rooms/room_03_custodio_descarga.tscn")
const Combat := preload("res://scripts/rooms/room_03_custodio.gd")

var _arena: Combat
var _failed := false


func _init() -> void:
	call_deferred("_run")


func _run() -> void:
	_arena = Arena.instantiate() as Combat
	root.add_child(_arena)
	await _until_phase(Combat.Phase.WARNING)
	_check(Combat.DISCHARGE_ZONE == Rect2(64, 0, 64, 144)
		and not _arena.precise_prompt.visible,
		"La zona resonante cubre el salto y da su propio aviso")
	_check(_arena.custodian_pose.texture.resource_path.ends_with("/custodio_discharge_warning.png")
		and _arena.custodian_pose.global_position == Vector2(176, 144)
		and _arena.custodian_pose.offset == Vector2(0, -24),
		"La pose de canalización conserva el apoyo del Custodio")
	_check(_has_discharge_vfx("warning_zone") and _arena.cut_vfx.position == Vector2(64, 0)
		and not _arena.cut_vfx.centered, "La franja de aviso coincide con la zona de daño")
	_check(_arena.discharge_planes.visible
		and _arena.discharge_planes.position == Vector2(80, 10)
		and _arena.discharge_planes.texture.resource_path.ends_with("/custodio_discharge_planes.png"),
		"La placa de ambos planos aparece en su anclaje")
	_check(await _count_phase(Combat.Phase.WARNING) == 42, "Aviso de 700 ms a 60 Hz")
	_check(_arena.health == 3, "Quedarse dentro causa daño en Manifiesta")
	_check(_has_discharge_vfx("impact") and _arena.discharge_planes.visible,
		"El impacto activo reemplaza el aviso y mantiene la placa")
	var impact_texture := _arena.cut_vfx.texture
	await _tap("shift_reality")
	_check(_arena.reality.in_occult and _arena.phase == Combat.Phase.IMPACT,
		"Se puede cambiar de plano con la descarga activa")
	_check(_has_discharge_vfx("impact") and _arena.cut_vfx.texture == impact_texture
		and _arena.discharge_planes.visible, "Oculta conserva la misma columna y la placa")
	_check(2 + await _count_phase(Combat.Phase.IMPACT) == 9, "Impacto de 150 ms a 60 Hz")
	_check(_arena.health == 3 and _arena.counters == 0,
		"La misma descarga no vuelve a dañar al cambiar de plano")

	_check(not _arena.cut_vfx.visible and not _arena.discharge_planes.visible,
		"La columna y la placa desaparecen al terminar el impacto")

	_arena.reset_room()
	await _until_phase(Combat.Phase.WARNING)
	await _frames(34)
	await _tap("jump")
	await _tap("shift_reality")
	await _until_phase(Combat.Phase.IMPACT)
	_check(_arena.reality.in_occult and not _arena.player.is_on_floor()
		and _arena.health == 3 and _arena.phase == Combat.Phase.IMPACT,
		"Saltar y cambiar a Oculta dentro de la zona no evita el golpe ni abre el núcleo")

	for direction: StringName in [&"move_left", &"move_right"]:
		_arena.reset_room()
		await _until_phase(Combat.Phase.WARNING)
		await _frames(12)
		Input.action_press(direction)
		await _until_phase(Combat.Phase.IMPACT)
		Input.action_release(direction)
		_check(_arena.health == 4 and not Combat.DISCHARGE_ZONE.intersects(_arena._player_bounds()),
			"Hay tiempo para salir con %s tras 200 ms de espera" % direction)

	await _tap("reset_room")
	_check(_arena.phase == Combat.Phase.WAIT and not _arena.reality.in_occult and _arena.health == 4,
		"Reiniciar durante la descarga limpia el ataque")
	quit(1 if _failed else 0)


func _has_discharge_vfx(variant: String) -> bool:
	return (_arena.cut_vfx.visible and _arena.cut_vfx.texture != null
		and _arena.cut_vfx.texture.resource_path.get_file() == "custodio_discharge_%s.png" % variant)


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


func _frames(count: int) -> void:
	for step in range(count):
		await physics_frame


func _tap(action: StringName) -> void:
	Input.action_press(action)
	await _frames(2)
	Input.action_release(action)


func _check(ok: bool, label: String) -> void:
	print("[PASS] " if ok else "[FAIL] ", label)
	_failed = _failed or not ok
