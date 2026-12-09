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

	await _until_phase(Combat.Phase.WARNING)
	var warning_frames := await _count_phase(Combat.Phase.WARNING)
	_check(warning_frames == 39, "Aviso: 39 pasos de física a 60 Hz (650 ms)")
	var impact_frames := await _count_phase(Combat.Phase.IMPACT)
	_check(impact_frames == 6, "Impacto: 6 pasos de física a 60 Hz (100 ms)")
	_check(_arena.health == 3, "Un mismo corte en Manifiesta aplica un solo punto de daño")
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
	await _until_phase(Combat.Phase.RECOVERY)
	_check(_arena.phase == Combat.Phase.RECOVERY, "El cambio temprano da recuperación normal")

	_arena.reset_room()
	await _until_phase(Combat.Phase.WARNING)
	for step in range(40):
		if _arena.phase_left <= 0.09:
			break
		await physics_frame
	await _tap("shift_reality")
	_check(_arena.phase == Combat.Phase.WARNING, "La apertura espera al impacto")
	await _until_phase(Combat.Phase.OPENING)
	_check(_arena.reality.in_occult and _arena.health == 4, "Cambio preciso abre el núcleo en el impacto")
	var opening_frames := await _cross_and_counter()
	_check(_arena.counters == 1, "Se puede llegar desde el inicio y contraatacar una vez en la apertura")
	_check(opening_frames == 48, "Apertura: 48 pasos de física a 60 Hz (800 ms)")

	await _tap("reset_room")
	_check(not _arena.reality.in_occult and _arena.health == 4 and _arena.counters == 0
		and _arena.phase == Combat.Phase.WAIT, "Reiniciar limpia el estado del duelo")
	quit(1 if _failed else 0)


func _cross_and_counter() -> int:
	var frames := 0
	var sent_counter := false
	Input.action_press("move_right")
	while _arena.phase == Combat.Phase.OPENING and frames < 100:
		if not sent_counter and _arena.player.position.x >= 146.0:
			Input.action_release("move_right")
			Input.action_press("counterattack")
			sent_counter = true
		await physics_frame
		frames += 1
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
