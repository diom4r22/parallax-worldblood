extends SceneTree

const Arena := preload("res://scenes/rooms/room_03_custodio.tscn")
const Combat := preload("res://scripts/rooms/room_03_custodio.gd")

var _arena: Combat
var _failed := false


func _init() -> void:
	call_deferred("_run")


func _run() -> void:
	_arena = Arena.instantiate() as Combat
	root.add_child(_arena)
	await _frames(3)
	_check(_arena.player.is_on_floor(), "Inicio seguro en suelo común")

	_check(_arena.custodian_pose.global_position + Vector2(0, 24) + _arena.custodian_pose.offset
		== Vector2(176, 144) and _arena.cut_vfx.global_position == Vector2(80, 112)
		and not _arena.cut_vfx.centered, "Pivotes y anclajes de los dos sprites")

	await _until_phase(Combat.Phase.WARNING)
	_check(_has_art("warning", "warning"), "Pose y aviso en Manifiesta")
	_check(not _arena.precise_prompt.visible, "La carga empieza sin la indicación de cambio preciso")
	var warning_frames := await _count_phase(Combat.Phase.WARNING)
	_check(warning_frames == 39, "Aviso: 39 pasos de física a 60 Hz (650 ms)")
	_check(_has_art("impact", "impact"), "Impacto con el arco relleno en Manifiesta")
	var impact_frames := await _count_phase(Combat.Phase.IMPACT)
	_check(impact_frames == 6, "Impacto: 6 pasos de física a 60 Hz (100 ms)")
	_check(_arena.health == 3, "Un mismo corte en Manifiesta aplica un solo punto de daño")
	_check(_has_art("recovery", ""), "Recuperación sin barrido visible")
	var recovery_frames := await _count_phase(Combat.Phase.RECOVERY)
	_check(recovery_frames == 27, "Recuperación normal: 27 pasos de física a 60 Hz (450 ms)")

	_arena.reset_room()
	await _until_phase(Combat.Phase.WARNING)
	_arena.player.position.x = 65
	await _until_phase(Combat.Phase.RECOVERY)
	_check(_arena.health == 4, "Fuera del alcance no hay daño")

	_arena.reset_room()
	await _until_phase(Combat.Phase.WARNING)
	await _tap("shift_reality")
	await _until_phase(Combat.Phase.IMPACT)
	_check(_arena.reality.in_occult and _arena.health == 4, "Un cambio temprano evita el daño local")
	_check(_has_art("impact", "echo"), "El impacto en Oculta muestra el eco hueco")
	_check(_arena.status.text.begins_with("Cambio temprano"), "La esquiva temprana explica la ausencia de apertura")
	await _until_phase(Combat.Phase.RECOVERY)
	_check(_arena.phase == Combat.Phase.RECOVERY, "El cambio temprano da recuperación normal")

	_arena.reset_room()
	await _until_phase(Combat.Phase.WARNING)
	for step in range(40):
		if _arena.precise_prompt.visible:
			break
		await physics_frame
	_check(_arena.precise_prompt.visible and _arena.combat_label.text.contains("Cambia ahora")
		and _arena.phase_left <= 0.18
		and _arena.phase_left > 0.18 - 1.0 / Engine.physics_ticks_per_second,
		"La indicación cambia al comenzar la ventana de 180 ms")
	await _tap("shift_reality")
	_check(not _arena.precise_prompt.visible, "La indicación se oculta tras entrar en Oculta")
	_check(_arena.phase == Combat.Phase.WARNING, "La apertura espera al impacto")
	await _until_phase(Combat.Phase.OPENING)
	_check(_arena.reality.in_occult and _arena.health == 4, "Cambio preciso abre el núcleo en el impacto")
	_check(_has_art("opening", "echo"), "El eco acompaña el inicio de la apertura")
	_check(_arena.combat_label.text.contains("acércate"), "La apertura indica acercarse si el guerrero está lejos")
	var opening_frames := await _cross_and_counter()
	_check(_arena.counters == 1, "Se puede llegar desde el inicio y contraatacar una vez en la apertura")
	_check(opening_frames == 48, "Apertura: 48 pasos de física a 60 Hz (800 ms)")

	await _tap("reset_room")
	_check(not _arena.reality.in_occult and _arena.health == 4 and _arena.counters == 0
		and _arena.phase == Combat.Phase.WAIT, "Reiniciar limpia el estado del duelo")
	quit(1 if _failed else 0)


func _has_art(pose: String, effect: String) -> bool:
	var pose_matches := _arena.custodian_pose.texture.resource_path.get_file() == "custodio_%s.png" % pose
	if effect.is_empty():
		return pose_matches and not _arena.cut_vfx.visible
	return (pose_matches and _arena.cut_vfx.visible
		and _arena.cut_vfx.texture.resource_path.get_file() == "custodio_cut_%s.png" % effect)


func _cross_and_counter() -> int:
	var frames := 0
	var sent_counter := false
	Input.action_press("move_right")
	while _arena.phase == Combat.Phase.OPENING and frames < 100:
		if not sent_counter and _arena.player.position.x >= 146.0:
			_check(_arena.combat_label.text.contains("J / X ahora"),
				"La apertura indica contraatacar al entrar en alcance")
			Input.action_release("move_right")
			Input.action_press("counterattack")
			sent_counter = true
		await physics_frame
		frames += 1
		if frames == 6:
			_check(_has_art("opening", ""), "El eco termina tras el impacto y se mantiene el núcleo expuesto")
	Input.action_release("counterattack")
	Input.action_release("move_right")
	return frames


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
