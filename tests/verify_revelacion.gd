extends SceneTree

var _failed := false


func _init() -> void:
	call_deferred("_run")


func _run() -> void:
	var room := preload("res://scenes/rooms/room_02_revelacion.tscn").instantiate()
	room.save_path = ""
	root.add_child(room)
	var player := room.get_node("Player") as Player
	var reality := room.get_node("RealityController") as RealityController
	var preview := room.get_node("OccultPreview") as Node2D
	await _frames(3)

	Input.action_press("observe_reality")
	await _frames(2)
	_check(preview.visible and not reality.in_occult and player.collision_mask == 1,
		"Observar revela el contorno y conserva las colisiones de Manifiesta")
	player.global_position = Vector2(164, 133)
	await _frames(10)
	_check(not player.is_on_floor() and player.global_position.y > 135.0,
		"La plataforma observada no detiene la caída")
	Input.action_release("observe_reality")

	room.reset_room()
	player.global_position = Vector2(36, 134)
	await _frames(3)
	await _tap("shift_reality")
	_check(not reality.in_occult and player.collision_mask == 1
		and room.get_node("Interface/Status").text.begins_with("Cambio bloqueado"),
		"El pilar de destino rechaza el cambio")

	player.global_position = Vector2(48, 134)
	player.velocity = Vector2.ZERO
	await _frames(2)
	await _tap("shift_reality")
	_check(reality.in_occult and absf(player.position.x - 50.0) < 0.1,
		"Un roce se corrige 2 px y el rechazo anterior no impone espera")

	room.reset_room()
	await _frames(3)
	Input.action_press("move_right")
	await _frames(6)
	await _tap("jump")
	var velocity_before := player.velocity
	var velocity_on_shift := [Vector2.ZERO]
	reality.changed.connect(func(): velocity_on_shift[0] = player.velocity, CONNECT_ONE_SHOT)
	await _tap("shift_reality")
	_check(reality.in_occult and player.collision_mask == 3
		and velocity_on_shift[0].x == velocity_before.x
		and absf(velocity_on_shift[0].y - velocity_before.y) <= player.gravity / Engine.physics_ticks_per_second + 0.01
		and velocity_on_shift[0].y < 0.0,
		"El tránsito en el aire activa Oculta y mantiene el impulso del salto")
	await _tap("shift_reality")
	_check(reality.in_occult, "La cadencia bloquea un segundo tránsito inmediato")

	for step in range(95):
		if player.global_position.x >= 205.0:
			break
		await physics_frame
	Input.action_release("move_right")
	_check(player.global_position.x >= 205.0 and player.is_on_floor(),
		"El jugador cruza desde el inicio usando la plataforma de Oculta")
	await _tap("reset_room")
	_check(not reality.in_occult and player.collision_mask == 1 and not preview.visible,
		"Reiniciar restaura Manifiesta")
	quit(1 if _failed else 0)


func _tap(action: StringName) -> void:
	Input.action_press(action)
	await _frames(2)
	Input.action_release(action)


func _frames(count: int) -> void:
	for step in range(count):
		await physics_frame


func _check(ok: bool, message: String) -> void:
	if ok:
		print("[PASS] ", message)
	else:
		push_error(message)
		_failed = true
