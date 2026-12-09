extends Node2D

@onready var player: Player = $Player
@onready var spawn_point: Marker2D = $SpawnPoint
@onready var status: Label = $Interface/Status


func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("reset_room"):
		reset_room("Sala reiniciada")
	elif player.global_position.y > 196.0:
		reset_room("Caída · regreso al inicio")


func reset_room(message: String = "") -> void:
	player.respawn_at(spawn_point.global_position)
	status.text = message
