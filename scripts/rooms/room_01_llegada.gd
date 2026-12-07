extends Node2D

## Sala 01 / Llegada — Umbral (GDD Maestro v1.0, pág. 52).
## Dirige el paso de física en orden determinista: entrada -> cambio -> movimiento -> peligros -> interfaz.

@export var fall_limit_y: float = 196.0
@export var arrival_min_x: float = 248.0

var last_failure_reason: String = ""
var _arrival_announced: bool = false
var _first_frame_sync: bool = true

@onready var bg_sky: ColorRect = $Backdrop/Sky
@onready var bg_far: Polygon2D = $Backdrop/FarTerraces
@onready var bg_mid: Polygon2D = $Backdrop/MidTerraces
@onready var comun_layer: TileMapLayer = $ComunLayer
@onready var manifiesta_layer: TileMapLayer = $ManifiestaLayer
@onready var oculta_layer: TileMapLayer = $OcultaLayer
@onready var spawn_point: Marker2D = $SpawnPoint
@onready var player: Player = $Player
@onready var reality_controller: RealityController = $RealityController
@onready var hud: GameHUD = $HUD


func _ready() -> void:
	reality_controller.plane_changed.connect(_on_plane_changed)
	reality_controller.shift_rejected.connect(_on_shift_rejected)
	player.health_changed.connect(_on_player_health_changed)

	player.respawn_at(spawn_point.global_position)
	reality_controller.setup(player, Planes.Id.MANIFIESTA)
	_apply_plane_visuals(Planes.Id.MANIFIESTA, false)
	_on_player_health_changed(player.health, player.max_health)


func _physics_process(delta: float) -> void:
	_first_frame_sync = false

	# 1. Consolidar la entrada
	player.collect_input()
	if Input.is_action_just_pressed("shift_plane"):
		reality_controller.request_shift()
	if Input.is_action_just_pressed("reset_room"):
		reset_room("Sala reiniciada")
		return

	# 2. Validar y confirmar el cambio de plano
	reality_controller.step_physics(delta)

	# 3. Mover al jugador
	player.step_physics(delta)

	# 4. Resolver caída y llegada
	_check_room_outcomes()


func reset_room(banner_text: String = "") -> void:
	_arrival_announced = false
	reality_controller.clear_requests()
	player.respawn_at(spawn_point.global_position)
	reality_controller.force_plane(Planes.Id.MANIFIESTA)
	_apply_plane_visuals(Planes.Id.MANIFIESTA, false)
	if not banner_text.is_empty():
		hud.show_status(banner_text, Color("f2d16b"), 2.0)


func _check_room_outcomes() -> void:
	if player.global_position.y > fall_limit_y:
		if player.last_shift_lost_floor_time > 0.0:
			last_failure_reason = "Caída · el suelo desapareció al cambiar"
		else:
			last_failure_reason = "Caída · brecha del Umbral"
		reality_controller.clear_requests()
		player.respawn_at(spawn_point.global_position)
		reality_controller.force_plane(Planes.Id.MANIFIESTA)
		_apply_plane_visuals(Planes.Id.MANIFIESTA, false)
		hud.show_status(last_failure_reason, Color("f08c7d"), 2.8)
		return

	if not _arrival_announced and player.global_position.x >= arrival_min_x and player.is_on_floor():
		_arrival_announced = true
		hud.show_status("Cruce completado · Pulsa R para reiniciar", Color("f2d16b"), 3.2)


func _on_plane_changed(new_plane: Planes.Id, _offset: Vector2) -> void:
	_apply_plane_visuals(new_plane, not _first_frame_sync)


func _on_shift_rejected(_current_plane: Planes.Id, target_plane: Planes.Id) -> void:
	var target_name := Planes.get_plane_name(target_plane)
	hud.show_status("Cambio bloqueado · sólido en " + target_name, Color("f08c7d"), 1.2)


func _on_player_health_changed(current: int, max_hp: int) -> void:
	hud.set_health(current, max_hp)


func _apply_plane_visuals(active_plane: Planes.Id, flash: bool) -> void:
	var is_manifiesta := active_plane == Planes.Id.MANIFIESTA
	manifiesta_layer.modulate = Color(1.0, 1.0, 1.0, 1.0) if is_manifiesta else Color(1.0, 1.0, 1.0, 0.24)
	oculta_layer.modulate = Color(1.0, 1.0, 1.0, 1.0) if not is_manifiesta else Color(1.0, 1.0, 1.0, 0.24)

	if bg_sky != null:
		bg_sky.color = Color("191618") if is_manifiesta else Color("0d1c29")
	if bg_far != null:
		bg_far.color = Color("282124") if is_manifiesta else Color("142a3d")
	if bg_mid != null:
		bg_mid.color = Color("382d2b") if is_manifiesta else Color("1c3b54")

	if hud != null:
		hud.set_plane(active_plane, flash)
