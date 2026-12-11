extends SceneTree

const Demo := preload("res://scenes/demo/umbral.tscn")
const Route := preload("res://scripts/demo/umbral.gd")

var _demo: Route
var _failed := false


func _init() -> void:
	call_deferred("_run")


func _run() -> void:
	_demo = Demo.instantiate() as Route
	root.add_child(_demo)
	await _frames(3)
	_check(_demo.current_stop == Route.Stop.LLEGADA, "La partida arranca en Llegada")

	Input.action_press("move_right")
	await _walk_to(126.0)
	await _tap("jump")
	await _until_stop(Route.Stop.REVELACION)
	Input.action_release("move_right")
	_check(_demo.current_stop == Route.Stop.REVELACION, "El salto y la salida conectan Llegada con Revelación")

	Input.action_press("observe_reality")
	await _frames(3)
	_check(_demo.room.reality.observing and _demo.player.collision_mask == 1
		and not _demo.room.get_node("Seal").visible, "Observar revela el puente sin habilitar el sello ni su colisión")
	Input.action_release("observe_reality")
	await _tap("shift_reality")
	Input.action_press("move_right")
	await _walk_to(210.0)
	await _tap("shift_reality")
	await _walk_to(236.0)
	Input.action_release("move_right")
	_check(_demo.seal_state == Route.SealState.ON_PEDESTAL,
		"Pasar por el pedestal en Manifiesta no recoge el sello")
	await _frames(12)
	await _tap("shift_reality")
	_check(_demo.seal_state == Route.SealState.CARRIED and not _demo.room.get_node("Seal").visible,
		"Al cambiar a Oculta se recoge el sello y desaparece del pedestal")

	_demo.player.global_position.y = 197.0
	await _frames(3)
	_check(_demo.seal_state == Route.SealState.CARRIED and not _demo.room.reality.in_occult
		and _demo.player.position.x < 100, "La caída respawnea al guerrero y conserva el sello")

	await _tap("shift_reality")
	Input.action_press("move_right")
	await _walk_to(264.0)
	await _frames(8)
	Input.action_release("move_right")
	_check(_demo.player.position.x < 272.0, "El portón cerrado bloquea el paso")
	await _tap("use_seal")
	_check(_demo.seal_state == Route.SealState.CARRIED, "El sello solo se coloca en Manifiesta")
	await _tap("shift_reality")
	await _tap("use_seal")
	_check(_demo.seal_state == Route.SealState.PLACED and not _demo.room.get_node("Gate/Door/LeafCollision").disabled,
		"El sello colocado inicia la apertura con el paso aún bloqueado")
	await _frames(18)
	_check(_demo.seal_state == Route.SealState.GATE_OPEN and _demo.room.get_node("Gate/Door/LeafCollision").disabled,
		"El estado abierto habilita el paso")
	Input.action_press("move_right")
	await _until_stop(Route.Stop.CUSTODIO)
	Input.action_release("move_right")
	_check(_demo.current_stop == Route.Stop.CUSTODIO, "Cruzar el portón lleva al Custodio")

	Input.action_press("move_left")
	await _until_stop(Route.Stop.REVELACION)
	Input.action_release("move_left")
	_check(_demo.current_stop == Route.Stop.REVELACION and _demo.seal_state == Route.SealState.GATE_OPEN
		and _demo.room.get_node("Gate/Door/LeafCollision").disabled
		and not _demo.room.get_node("Seal").visible, "El portón sigue abierto al regresar a Revelación")

	await _tap("reset_room")
	_check(_demo.seal_state == Route.SealState.GATE_OPEN, "Reiniciar la sala conserva el avance de la ruta")
	quit(1 if _failed else 0)


func _walk_to(x: float) -> void:
	for step in range(180):
		if _demo.player.position.x >= x:
			return
		await physics_frame
	_check(false, "El jugador alcanzó x=%s" % x)


func _until_stop(expected: Route.Stop) -> void:
	for step in range(220):
		if _demo.current_stop == expected:
			await _frames(2)
			return
		await physics_frame
	push_error("No se pudo llegar a la sala %s" % expected)
	quit(1)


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
