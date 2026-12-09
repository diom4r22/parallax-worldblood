extends SceneTree

var _failed := false


func _init() -> void:
	call_deferred("_run")


func _run() -> void:
	var room := preload("res://scenes/rooms/room_01_llegada.tscn").instantiate()
	root.add_child(room)
	var player := room.get_node("Player") as Player
	var spawn := player.position
	await _frames(3)
	_check(player.is_on_floor(), "Inicio sobre el piso")

	Input.action_press("move_right")
	await _frames(8)
	Input.action_release("move_right")
	_check(player.position.x > spawn.x + 4.0, "Movimiento lateral")

	Input.action_press("jump")
	await _frames(2)
	Input.action_release("jump")
	_check(not player.is_on_floor() and player.velocity.y < 0.0, "Salto")
	await _frames(48)
	_check(player.is_on_floor(), "Aterrizaje")

	Input.action_press("move_right")
	for step in range(90):
		await physics_frame
		if room.get_node("Interface/Status").text.begins_with("Caída"):
			break
	Input.action_release("move_right")
	_check(room.get_node("Interface/Status").text.begins_with("Caída"), "Caída y aviso")
	_check(player.position.distance_to(spawn) < 2.0, "Reaparición en el punto de inicio")

	Input.action_press("move_left")
	await _frames(8)
	Input.action_release("move_left")
	_check(player.position.x < spawn.x - 4.0, "Movimiento a la izquierda tras reaparecer")
	Input.action_press("reset_room")
	await _frames(2)
	Input.action_release("reset_room")
	_check(player.position.distance_to(spawn) < 1.0, "Reinicio manual")
	_check(room.get_node("Interface/Status").text == "Sala reiniciada", "Aviso de reinicio")
	quit(1 if _failed else 0)


func _frames(count: int) -> void:
	for step in range(count):
		await physics_frame


func _check(ok: bool, label: String) -> void:
	if ok:
		print("[PASS] ", label)
	else:
		push_error(label)
		_failed = true
