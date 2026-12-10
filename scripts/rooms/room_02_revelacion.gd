extends "res://scripts/rooms/room_01_llegada.gd"

const Save := preload("res://scripts/core/revelacion_save.gd")
const REJECTION_NOTICE := "Cambio bloqueado por terreno"

@export var save_path := "user://revelacion.cfg"

@onready var reality: RealityController = $RealityController
@onready var occult_solids: Node2D = $OccultTerrain
@onready var occult_preview: Node2D = $OccultPreview
@onready var reality_label: Label = $Interface/Reality


func _ready() -> void:
	reality.setup(player)
	reality.changed.connect(_update_reality)
	reality.rejected.connect(_show_rejection)
	reality.reset(Save.load_occult(save_path))


func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("reset_room") or player.global_position.y > 196.0:
		super._physics_process(delta)
		return
	var was_in_occult := reality.in_occult
	reality.step(delta)
	if reality.in_occult != was_in_occult:
		_save_reality()


func reset_room(message: String = "") -> void:
	super.reset_room(message)
	reality.reset()
	_save_reality()


func _save_reality() -> void:
	var error := Save.save_reality(save_path, reality.in_occult)
	if error != OK:
		push_warning("No se pudo guardar el estado de Revelación: " + error_string(error))


func _update_reality() -> void:
	if status.text == REJECTION_NOTICE:
		status.text = ""
	occult_solids.visible = reality.in_occult
	occult_preview.visible = reality.observing
	if reality.in_occult:
		reality_label.text = "Oculta · terreno sólido"
	elif reality.observing:
		reality_label.text = "Manifiesta · vista de Oculta"
	else:
		reality_label.text = "Manifiesta"


func _show_rejection() -> void:
	status.text = REJECTION_NOTICE
