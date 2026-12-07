class_name GameHUD
extends CanvasLayer

## Interfaz mínima para 320x180 (GDD Maestro v1.0).
## Muestra vida, plano activo (forma + color), avisos de fallo y recordatorio de controles.

@export var reduced_motion: bool = false

var _status_timer: float = 0.0
var _flash_alpha: float = 0.0

@onready var health_box: HBoxContainer = $Root/TopLeft/HealthRow
@onready var plane_icon_manifiesta: ColorRect = $Root/TopLeft/PlaneBadge/IconManifiesta
@onready var plane_icon_oculta: ColorRect = $Root/TopLeft/PlaneBadge/IconOculta
@onready var plane_label: Label = $Root/TopLeft/PlaneBadge/PlaneLabel
@onready var status_panel: PanelContainer = $Root/StatusBanner
@onready var status_label: Label = $Root/StatusBanner/StatusLabel
@onready var screen_flash: ColorRect = $Root/ScreenFlash


func _ready() -> void:
	if status_panel != null:
		status_panel.visible = false
	if screen_flash != null:
		screen_flash.color.a = 0.0


func _process(delta: float) -> void:
	if _status_timer > 0.0:
		_status_timer -= delta
		if _status_timer <= 0.0 and status_panel != null:
			status_panel.visible = false

	if _flash_alpha > 0.0 and screen_flash != null:
		_flash_alpha = maxf(0.0, _flash_alpha - delta * 2.2)
		screen_flash.color.a = _flash_alpha


func set_health(current: int, max_hp: int) -> void:
	if health_box == null:
		return
	var pips := health_box.get_children()
	for i in range(pips.size()):
		var pip := pips[i] as ColorRect
		if pip != null:
			pip.visible = i < max_hp
			pip.color = Color("d94b4b") if i < current else Color("33292b")


func set_plane(plane: Planes.Id, flash: bool = true) -> void:
	var is_manifiesta := plane == Planes.Id.MANIFIESTA
	if plane_icon_manifiesta != null:
		plane_icon_manifiesta.visible = is_manifiesta
	if plane_icon_oculta != null:
		plane_icon_oculta.visible = not is_manifiesta
	if plane_label != null:
		plane_label.text = Planes.get_plane_name(plane)
		plane_label.modulate = Planes.get_plane_color(plane)

	if flash and not reduced_motion and screen_flash != null:
		var c := Planes.get_plane_color(plane)
		_flash_alpha = 0.14
		screen_flash.color = Color(c.r, c.g, c.b, _flash_alpha)


func show_status(text: String, color: Color = Color.WHITE, duration: float = 2.4) -> void:
	if status_panel == null or status_label == null:
		return
	status_label.text = text
	status_label.modulate = color
	status_panel.visible = true
	_status_timer = duration
