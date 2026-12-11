extends "res://scripts/rooms/room_01_llegada.gd"

enum Phase { WAIT, WARNING, IMPACT, RECOVERY, OPENING }
enum Drill { CUT, WAVE, DISCHARGE }

const START_DELAY := 0.50
const WARNING_TIME := 0.65
const IMPACT_TIME := 0.10
const RECOVERY_TIME := 0.45
const PRECISE_WINDOW := 0.18
const OPENING_TIME := 0.80
const PLAYER_HEALTH := 4
const ATTACK_ZONE := Rect2(80, 112, 96, 32)
const WAVE_WARNING_TIME := 0.55
const WAVE_ORIGIN := Vector2(160, 136)
const WAVE_SIZE := Vector2(16, 8)
const WAVE_SPEED := 156.0
const WAVE_TRAVEL_TIME := (WAVE_ORIGIN.x + WAVE_SIZE.x) / WAVE_SPEED
const DISCHARGE_ZONE := Rect2(64, 0, 64, 144)
const DISCHARGE_WARNING_TIME := 0.70
const DISCHARGE_IMPACT_TIME := 0.15

const RECOVERY_POSE := preload("res://assets/sprites/bosses/custodio/custodio_recovery.png")
const POSES := {
	Phase.WARNING: preload("res://assets/sprites/bosses/custodio/custodio_warning.png"),
	Phase.IMPACT: preload("res://assets/sprites/bosses/custodio/custodio_impact.png"),
	Phase.OPENING: preload("res://assets/sprites/bosses/custodio/custodio_opening.png"),
}
const CUT_WARNING := preload("res://assets/vfx/custodio/custodio_cut_warning.png")
const CUT_IMPACT := preload("res://assets/vfx/custodio/custodio_cut_impact.png")
const CUT_ECHO := preload("res://assets/vfx/custodio/custodio_cut_echo.png")

const WAVE_POSE := preload("res://assets/sprites/bosses/custodio/custodio_wave_warning.png")
const WAVE_WARNING := preload("res://assets/vfx/custodio/custodio_wave_warning_ground.png")
const WAVE_SOLID := preload("res://assets/vfx/custodio/custodio_wave_solid.png")
const WAVE_ECHO := preload("res://assets/vfx/custodio/custodio_wave_echo.png")

const DISCHARGE_POSE := preload("res://assets/sprites/bosses/custodio/custodio_discharge_warning.png")
const DISCHARGE_WARNING := preload("res://assets/vfx/custodio/custodio_discharge_warning_zone.png")
const DISCHARGE_IMPACT := preload("res://assets/vfx/custodio/custodio_discharge_impact.png")
const DISCHARGE_PLANES := preload("res://assets/vfx/custodio/custodio_discharge_planes.png")

@export var drill: Drill = Drill.CUT

var phase := Phase.WAIT
var phase_left := START_DELAY
var health := PLAYER_HEALTH
var counters := 0

var _hurt_this_attack := false
var _precise_candidate := false
var _early_shift := false
var _counter_used := false

@onready var reality: RealityController = $RealityController
@onready var combat_label: Label = $Interface/Combat
@onready var custodian_anchor: Marker2D = $CustodianAnchor
@onready var custodian_pose: Sprite2D = $CustodianAnchor/Pose
@onready var cut_vfx: Sprite2D = $CutVfx
@onready var discharge_planes: Sprite2D = $DischargePlanes
@onready var precise_prompt: Label = $CustodianAnchor/PrecisePrompt
@onready var player_collider: CollisionShape2D = $Player/CollisionShape2D


func _ready() -> void:
	reality.setup(player)
	reality.reset(drill == Drill.WAVE)
	cut_vfx.position = ATTACK_ZONE.position
	player.motion_resolved.connect(_resolve_after_movement)
	_update_display()


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("reset_room") or player.global_position.y > 196.0:
		super._physics_process(delta)
		return
	if health == 0:
		return

	phase_left = maxf(0.0, phase_left - delta)
	var was_in_occult := reality.in_occult
	reality.step(delta)
	if drill == Drill.CUT and phase == Phase.WARNING and was_in_occult != reality.in_occult:
		var escaped_zone := reality.in_occult and _in_attack_zone()
		_precise_candidate = escaped_zone and _is_precise_window()
		_early_shift = escaped_zone and not _precise_candidate

	if phase_left > 0.000001:
		return
	match phase:
		Phase.WAIT:
			_set_phase(Phase.WARNING, _warning_duration())
		Phase.WARNING:
			_set_phase(Phase.IMPACT, _impact_duration())
			if _early_shift and reality.in_occult:
				status.text = "Cambio temprano · esquiva sin apertura"
		Phase.IMPACT:
			_set_phase(Phase.RECOVERY, RECOVERY_TIME)
		Phase.RECOVERY, Phase.OPENING:
			_hurt_this_attack = false
			_precise_candidate = false
			_early_shift = false
			_counter_used = false
			_set_phase(Phase.WAIT, START_DELAY)


func _warning_duration() -> float:
	match drill:
		Drill.WAVE:
			return WAVE_WARNING_TIME
		Drill.DISCHARGE:
			return DISCHARGE_WARNING_TIME
	return WARNING_TIME


func _impact_duration() -> float:
	match drill:
		Drill.WAVE:
			return WAVE_TRAVEL_TIME
		Drill.DISCHARGE:
			return DISCHARGE_IMPACT_TIME
	return IMPACT_TIME


func _resolve_after_movement() -> void:
	if health == 0:
		return
	if phase == Phase.IMPACT:
		_resolve_attack()

	if (phase == Phase.OPENING and reality.in_occult and not _counter_used
			and Input.is_action_just_pressed("counterattack")
			and _player_bounds().intersects(_counter_zone())):
		_counter_used = true
		counters += 1
		status.text = "Contraataque confirmado"
	_update_display()


func _resolve_attack() -> void:
	if _hurt_this_attack:
		return
	if drill == Drill.WAVE:
		if reality.in_occult and _wave_bounds().intersects(_player_bounds()):
			_take_hit("Golpe de la ola")
	elif drill == Drill.DISCHARGE:
		if DISCHARGE_ZONE.intersects(_player_bounds()):
			_take_hit("Golpe de descarga resonante")
	elif reality.in_occult and _precise_candidate:
		_set_phase(Phase.OPENING, OPENING_TIME)
	elif not reality.in_occult and _in_attack_zone():
		_take_hit("Golpe recibido")


func _take_hit(message: String) -> void:
	_hurt_this_attack = true
	health -= 1
	status.text = "Reinicia con R" if health == 0 else message


func _wave_bounds() -> Rect2:
	var traveled := (WAVE_TRAVEL_TIME - phase_left) * WAVE_SPEED if phase == Phase.IMPACT else 0.0
	return Rect2(WAVE_ORIGIN - Vector2(traveled, 0), WAVE_SIZE)


func reset_room(message: String = "") -> void:
	super.reset_room(message)
	reality.reset(drill == Drill.WAVE)
	health = PLAYER_HEALTH
	counters = 0
	_hurt_this_attack = false
	_precise_candidate = false
	_early_shift = false
	_counter_used = false
	_set_phase(Phase.WAIT, START_DELAY)
	_update_display()


func _set_phase(next: Phase, duration: float) -> void:
	phase = next
	phase_left = duration
	if phase == Phase.WARNING or phase == Phase.OPENING:
		status.text = ""


func _player_bounds() -> Rect2:
	var size := (player_collider.shape as RectangleShape2D).size
	return Rect2(player_collider.global_position - size * 0.5, size)


func _counter_zone() -> Rect2:
	return Rect2(custodian_anchor.position + Vector2(-28, -32), Vector2(56, 32))


func _is_precise_window() -> bool:
	return drill == Drill.CUT and phase == Phase.WARNING and phase_left <= PRECISE_WINDOW


func _in_attack_zone() -> bool:
	return ATTACK_ZONE.intersects(_player_bounds())


func _update_display() -> void:
	var reality_name := "Oculta" if reality.in_occult else "Manifiesta"
	var cue := ""
	precise_prompt.visible = _is_precise_window() and not reality.in_occult
	match phase:
		Phase.WARNING:
			if drill == Drill.WAVE:
				cue = "Aviso · ola baja en Oculta"
			elif drill == Drill.DISCHARGE:
				cue = "Resonante · sal de la zona hacia un lado"
			else:
				cue = "Cambia ahora · L / LB" if precise_prompt.visible else "Aviso · corte en Manifiesta"
		Phase.IMPACT:
			if drill == Drill.WAVE:
				cue = "Ola baja · salta" if reality.in_occult else "Eco · origen Oculta"
			elif drill == Drill.DISCHARGE:
				cue = "Descarga · Manifiesta y Oculta"
			else:
				cue = "Eco · origen Manifiesta" if reality.in_occult else "Impacto · Manifiesta"
		Phase.RECOVERY:
			cue = "Recuperación"
		Phase.OPENING:
			if _counter_used:
				cue = "Apertura aprovechada"
			elif not reality.in_occult:
				cue = "Núcleo expuesto · vuelve a Oculta"
			elif _player_bounds().intersects(_counter_zone()):
				cue = "Núcleo expuesto · J / X ahora"
			else:
				cue = "Núcleo expuesto · acércate al Custodio"
	combat_label.text = "%s  |  Vida %d/%d  |  Contraataques %d\n%s" % [
		reality_name, health, PLAYER_HEALTH, counters, cue]
	_update_sprites()
	if drill == Drill.DISCHARGE:
		queue_redraw()


func _update_sprites() -> void:
	if drill == Drill.WAVE:
		_update_wave_sprites()
		return
	if drill == Drill.DISCHARGE:
		_update_discharge_sprites()
		return
	custodian_pose.texture = POSES.get(phase, RECOVERY_POSE)
	custodian_pose.modulate.a = 0.55 if reality.in_occult and phase != Phase.OPENING else 1.0

	var effect: Texture2D
	match phase:
		Phase.WARNING:
			effect = CUT_WARNING
		Phase.IMPACT:
			effect = CUT_ECHO if reality.in_occult else CUT_IMPACT
		Phase.OPENING:
			# The opening begins at impact, so the echo still plays for the original impact interval.
			if reality.in_occult and phase_left > OPENING_TIME - IMPACT_TIME + 0.000001:
				effect = CUT_ECHO
	cut_vfx.texture = effect
	cut_vfx.visible = effect != null


func _update_wave_sprites() -> void:
	custodian_pose.texture = WAVE_POSE if phase == Phase.WARNING else RECOVERY_POSE
	custodian_pose.modulate.a = 1.0 if reality.in_occult else 0.55

	var effect: Texture2D
	match phase:
		Phase.WARNING:
			effect = WAVE_WARNING
		Phase.IMPACT:
			effect = WAVE_SOLID if reality.in_occult else WAVE_ECHO
	cut_vfx.position = _wave_bounds().position
	cut_vfx.texture = effect
	cut_vfx.visible = effect != null


func _update_discharge_sprites() -> void:
	custodian_pose.texture = DISCHARGE_POSE if phase == Phase.WARNING else RECOVERY_POSE
	custodian_pose.modulate.a = 1.0
	var effect: Texture2D
	match phase:
		Phase.WARNING:
			effect = DISCHARGE_WARNING
		Phase.IMPACT:
			effect = DISCHARGE_IMPACT
	cut_vfx.position = DISCHARGE_ZONE.position
	cut_vfx.texture = effect
	cut_vfx.visible = effect != null
	discharge_planes.texture = DISCHARGE_PLANES
	discharge_planes.visible = cut_vfx.visible


func _draw() -> void:
	if drill != Drill.DISCHARGE or phase != Phase.WARNING:
		return
	var color := Color("ead6a7")
	var left := Vector2(DISCHARGE_ZONE.position.x - 10.0, DISCHARGE_ZONE.end.y - 12.0)
	var right := Vector2(DISCHARGE_ZONE.end.x + 10.0, left.y)
	_draw_exit_chevrons(left, -1.0, color)
	_draw_exit_chevrons(right, 1.0, color)


func _draw_exit_chevrons(tip: Vector2, direction: float, color: Color) -> void:
	for offset in [0.0, 4.0]:
		var point := tip + Vector2(direction * offset, 0)
		var back := point - Vector2(direction * 3.0, 0)
		draw_polyline(PackedVector2Array([back + Vector2.UP * 3, point, back + Vector2.DOWN * 3]), color, 1.0)
