extends "res://scripts/rooms/room_01_llegada.gd"

enum Phase { WAIT, WARNING, IMPACT, RECOVERY, OPENING }

const START_DELAY := 0.50
const WARNING_TIME := 0.65
const IMPACT_TIME := 0.10
const RECOVERY_TIME := 0.45
const PRECISE_WINDOW := 0.12
const OPENING_TIME := 0.80
const PLAYER_HEALTH := 4
const ATTACK_ZONE := Rect2(80, 112, 96, 32)

var phase := Phase.WAIT
var phase_left := START_DELAY
var health := PLAYER_HEALTH
var counters := 0

var _hurt_this_cut := false
var _precise_candidate := false
var _counter_used := false

@onready var reality: RealityController = $RealityController
@onready var combat_label: Label = $Interface/Combat
@onready var custodian_anchor: Marker2D = $CustodianAnchor
@onready var player_collider: CollisionShape2D = $Player/CollisionShape2D


func _ready() -> void:
	reality.setup(player)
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
	if (phase == Phase.WARNING and not was_in_occult and reality.in_occult
			and phase_left <= PRECISE_WINDOW and _in_attack_zone()):
		_precise_candidate = true

	if phase_left > 0.000001:
		return
	match phase:
		Phase.WAIT:
			_set_phase(Phase.WARNING, WARNING_TIME)
		Phase.WARNING:
			_set_phase(Phase.IMPACT, IMPACT_TIME)
		Phase.IMPACT:
			_set_phase(Phase.RECOVERY, RECOVERY_TIME)
		Phase.RECOVERY, Phase.OPENING:
			_hurt_this_cut = false
			_precise_candidate = false
			_counter_used = false
			_set_phase(Phase.WAIT, START_DELAY)


func _resolve_after_movement() -> void:
	if health == 0:
		return
	if phase == Phase.IMPACT:
		if reality.in_occult and _precise_candidate and not _hurt_this_cut:
			_set_phase(Phase.OPENING, OPENING_TIME)
		elif not reality.in_occult and not _hurt_this_cut and _in_attack_zone():
			_hurt_this_cut = true
			health -= 1
			status.text = "Reinicia con R" if health == 0 else "Golpe recibido"

	if (phase == Phase.OPENING and reality.in_occult and not _counter_used
			and Input.is_action_just_pressed("counterattack")
			and _player_bounds().intersects(_counter_zone())):
		_counter_used = true
		counters += 1
		status.text = "Contraataque confirmado"
	_update_display()


func reset_room(message: String = "") -> void:
	super.reset_room(message)
	reality.reset()
	health = PLAYER_HEALTH
	counters = 0
	_hurt_this_cut = false
	_precise_candidate = false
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


func _in_attack_zone() -> bool:
	return ATTACK_ZONE.intersects(_player_bounds())


func _update_display() -> void:
	var reality_name := "Oculta" if reality.in_occult else "Manifiesta"
	var cue := ""
	match phase:
		Phase.WARNING:
			cue = "Aviso · corte en Manifiesta"
		Phase.IMPACT:
			cue = "Eco · origen Manifiesta" if reality.in_occult else "Impacto · Manifiesta"
		Phase.RECOVERY:
			cue = "Recuperación"
		Phase.OPENING:
			cue = "Núcleo expuesto · J en Oculta" if not _counter_used else "Apertura aprovechada"
	combat_label.text = "%s  |  Vida %d/%d  |  Contraataques %d\n%s" % [
		reality_name, health, PLAYER_HEALTH, counters, cue]
	queue_redraw()


func _draw() -> void:
	if not is_instance_valid(custodian_anchor):
		return
	var base := custodian_anchor.position
	var body := Color("a9a498") if not reality.in_occult or phase == Phase.OPENING else Color("657381")
	draw_rect(Rect2(base + Vector2(-8, -32), Vector2(16, 32)), body)
	match phase:
		Phase.WARNING:
			draw_line(base + Vector2(5, -18), base + Vector2(8, -41), body, 3.0)
			_draw_attack_outline(Color("dcbf81"), 5.0)
		Phase.IMPACT:
			if reality.in_occult:
				_draw_attack_outline(Color("a3b9be"), 4.0)
			else:
				draw_rect(ATTACK_ZONE, Color(1.0, 0.73, 0.47, 0.15))
				draw_line(Vector2(80, 143), Vector2(176, 143), Color("ffe5b4"), 2.0)
				draw_circle(Vector2(87, 106), 3.0, Color("ffe5b4"))
		Phase.OPENING:
			draw_line(base + Vector2(-8, -24), base + Vector2(-18, -32), body, 3.0)
			draw_line(base + Vector2(8, -24), base + Vector2(18, -32), body, 3.0)
			var core := base + Vector2(0, -20)
			draw_colored_polygon(PackedVector2Array([
				core + Vector2.UP * 6, core + Vector2.RIGHT * 6,
				core + Vector2.DOWN * 6, core + Vector2.LEFT * 6]), Color("f3faf1"))
		_:
			draw_line(base + Vector2(-7, -15), base + Vector2(-14, -3), body, 3.0)


func _draw_attack_outline(color: Color, dash: float) -> void:
	var top_left := ATTACK_ZONE.position
	var bottom_right := ATTACK_ZONE.end - Vector2(1, 1)
	var corners := [top_left, Vector2(bottom_right.x, top_left.y), bottom_right,
		Vector2(top_left.x, bottom_right.y)]
	for i in range(corners.size()):
		draw_dashed_line(corners[i], corners[(i + 1) % corners.size()], color, 1.0, dash)
	draw_circle(Vector2(87, 106), 3.0, color)
