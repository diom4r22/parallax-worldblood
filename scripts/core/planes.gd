class_name Planes
extends RefCounted

## Identificadores y capas físicas de los planos de realidad (GDD v0.5).

enum Id {
	TIERRA = 0,
	AGUA = 1,
}

# Bits de capa física en Godot 2D (deben coincidir con project.godot).
const LAYER_COMUN: int = 1 << 0    # Bit 1: Geometría compartida en todos los planos
const LAYER_TIERRA: int = 1 << 1   # Bit 2: Geometría exclusiva de Tierra
const LAYER_AGUA: int = 1 << 2     # Bit 3: Geometría exclusiva de Agua
const LAYER_PLAYER: int = 1 << 3   # Bit 4: Cuerpo del protagonista
const LAYER_HAZARDS: int = 1 << 4  # Bit 5: Peligros y ataques


static func get_exclusive_layer(plane: Id) -> int:
	match plane:
		Id.TIERRA:
			return LAYER_TIERRA
		Id.AGUA:
			return LAYER_AGUA
	return LAYER_TIERRA


static func get_terrain_mask(plane: Id) -> int:
	return LAYER_COMUN | get_exclusive_layer(plane)


static func get_other_plane(plane: Id) -> Id:
	return Id.AGUA if plane == Id.TIERRA else Id.TIERRA


static func get_plane_name(plane: Id) -> String:
	match plane:
		Id.TIERRA:
			return "TIERRA"
		Id.AGUA:
			return "AGUA"
	return "TIERRA"


static func get_plane_color(plane: Id) -> Color:
	match plane:
		Id.TIERRA:
			return Color("c89b5b")
		Id.AGUA:
			return Color("5eb8d9")
	return Color.WHITE
