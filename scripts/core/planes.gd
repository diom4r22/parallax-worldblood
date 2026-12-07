class_name Planes
extends RefCounted

## Identificadores y capas físicas de los planos de realidad (GDD Maestro v1.0).

enum Id {
	MANIFIESTA = 0,
	OCULTA = 1,
}

# Bits de capa física en Godot 2D (deben coincidir con project.godot).
const LAYER_COMUN: int = 1 << 0    # Bit 1: Geometría compartida en todos los planos
const LAYER_MANIFIESTA: int = 1 << 1   # Bit 2: Geometría exclusiva de Manifiesta
const LAYER_OCULTA: int = 1 << 2     # Bit 3: Geometría exclusiva de Oculta
const LAYER_PLAYER: int = 1 << 3   # Bit 4: Cuerpo del protagonista
const LAYER_HAZARDS: int = 1 << 4  # Bit 5: Peligros y ataques


static func get_exclusive_layer(plane: Id) -> int:
	match plane:
		Id.MANIFIESTA:
			return LAYER_MANIFIESTA
		Id.OCULTA:
			return LAYER_OCULTA
	return LAYER_MANIFIESTA


static func get_terrain_mask(plane: Id) -> int:
	return LAYER_COMUN | get_exclusive_layer(plane)


static func get_other_plane(plane: Id) -> Id:
	return Id.OCULTA if plane == Id.MANIFIESTA else Id.MANIFIESTA


static func get_plane_name(plane: Id) -> String:
	match plane:
		Id.MANIFIESTA:
			return "MANIFIESTA"
		Id.OCULTA:
			return "OCULTA"
	return "MANIFIESTA"


static func get_plane_color(plane: Id) -> Color:
	match plane:
		Id.MANIFIESTA:
			return Color("c89b5b")
		Id.OCULTA:
			return Color("5eb8d9")
	return Color.WHITE
