extends Node2D

enum Stop { LLEGADA, REVELACION, CUSTODIO }
enum SealState { ON_PEDESTAL, CARRIED, PLACED, GATE_OPEN }

const ROOMS := {
	Stop.LLEGADA: preload("res://scenes/rooms/room_01_llegada.tscn"),
	Stop.REVELACION: preload("res://scenes/rooms/room_02_porton.tscn"),
	Stop.CUSTODIO: preload("res://scenes/rooms/room_03_custodio.tscn"),
}
const LEFT_EXIT := 12.0
const RIGHT_EXIT := 308.0
const SEAL_X := 236.0
const GATE_CLOSED := preload("res://assets/sprites/umbral/revelacion/gate_closed.png")
const GATE_SEAL_PLACED := preload("res://assets/sprites/umbral/revelacion/gate_seal_placed.png")
const GATE_OPEN := preload("res://assets/sprites/umbral/revelacion/gate_open.png")

var current_stop := Stop.LLEGADA
var seal_state := SealState.ON_PEDESTAL
var room: Node2D
var player: Player
var _transition_queued := false

@onready var gate_timer: Timer = $GateTimer
@onready var route_label: Label = $RouteHud/Route


func _ready() -> void:
	gate_timer.timeout.connect(_open_gate)
	_enter(Stop.LLEGADA)


func _enter(next: Stop) -> void:
	var previous := current_stop
	if is_instance_valid(room):
		remove_child(room)
		room.queue_free()

	current_stop = next
	room = ROOMS[next].instantiate()
	add_child(room)
	player = room.get_node("Player")
	if next < previous:
		player.respawn_at(Vector2(252, 134))
	player.motion_resolved.connect(_after_movement)
	_transition_queued = false
	_update_route()


func _after_movement() -> void:
	if _transition_queued:
		return

	var x := player.position.x
	match current_stop:
		Stop.LLEGADA:
			if x >= RIGHT_EXIT and player.is_on_floor():
				_queue_enter(Stop.REVELACION)
		Stop.REVELACION:
			_update_puzzle()
			if x <= LEFT_EXIT and player.is_on_floor():
				_queue_enter(Stop.LLEGADA)
			elif (x >= RIGHT_EXIT and player.is_on_floor()
					and seal_state == SealState.GATE_OPEN and not room.reality.in_occult):
				_queue_enter(Stop.CUSTODIO)
		Stop.CUSTODIO:
			if x <= LEFT_EXIT and player.is_on_floor():
				_queue_enter(Stop.REVELACION)


func _queue_enter(next: Stop) -> void:
	_transition_queued = true
	_enter.call_deferred(next)


func _update_puzzle() -> void:
	var in_occult: bool = room.reality.in_occult
	var x := player.position.x
	if seal_state == SealState.ON_PEDESTAL and in_occult and absf(x - SEAL_X) <= 12.0 and player.is_on_floor():
		seal_state = SealState.CARRIED
	elif (seal_state == SealState.CARRIED and not in_occult and x >= 248.0 and x < 272.0
			and player.is_on_floor() and Input.is_action_just_pressed("use_seal")):
		seal_state = SealState.PLACED
		gate_timer.start()
	_update_route()


func _open_gate() -> void:
	seal_state = SealState.GATE_OPEN
	_update_route()


func _update_route() -> void:
	match current_stop:
		Stop.LLEGADA:
			route_label.text = "Llegada · cruza la brecha y sigue a la derecha"
		Stop.REVELACION:
			_update_puzzle_display()
		Stop.CUSTODIO:
			route_label.text = "Custodio del Tributo · vuelve por la izquierda"


func _update_puzzle_display() -> void:
	var in_occult: bool = room.reality.in_occult
	var gate: Sprite2D = room.get_node("Gate")
	var blocker: CollisionPolygon2D = gate.get_node("Door/LeafCollision")
	var seal: Sprite2D = room.get_node("Seal")
	var open := seal_state == SealState.GATE_OPEN

	seal.visible = in_occult and seal_state == SealState.ON_PEDESTAL
	if blocker.disabled != open:
		blocker.set_deferred("disabled", open)
	gate.modulate.a = 0.55 if in_occult else 1.0
	match seal_state:
		SealState.PLACED:
			gate.texture = GATE_SEAL_PLACED
		SealState.GATE_OPEN:
			gate.texture = GATE_OPEN
		_:
			gate.texture = GATE_CLOSED

	match seal_state:
		SealState.ON_PEDESTAL:
			route_label.text = "Revelación · encuentra el sello en Oculta"
		SealState.CARRIED:
			route_label.text = ("Sello recogido · vuelve a Manifiesta" if in_occult else
				"Sello recogido · F / Y junto al portón")
		SealState.PLACED:
			route_label.text = "Sello colocado · abriendo portón"
		SealState.GATE_OPEN:
			route_label.text = "Portón abierto · entra en Manifiesta" if in_occult else "Portón abierto · sigue a la derecha"
