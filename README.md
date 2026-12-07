# Parallax: Worldblood

Prototipo jugable en **Godot 4.7.2-stable** basado en el GDD v0.5 (*Primer Prototipo — Sala 01: Llegada, Umbral de las Terrazas*).

## Controles

| Acción | Teclado | Mando |
| --- | --- | --- |
| Moverse | `A` / `D` o `←` / `→` | Cruceta / Stick izquierdo |
| Saltar | `Espacio` | `A` |
| Atacar (corte) | `J` | `X` |
| Cambiar de plano (Tierra ↔ Agua) | `L` | `LB` |
| Reiniciar sala | `R` | `Select` / `Back` |

## Qué valida este primer prototipo

- Lienzo lógico `320 × 180` con escalado entero y pixel snapping.
- Separación por capas físicas en `TileMapLayer`: **Común** (bit 1), **Tierra** (bit 2) y **Agua** (bit 3).
- Cambio de plano en suelo, aire o durante recuperación de ataque, conservando posición y velocidad.
- **Buffer de cambio (80 ms)** y **cadencia mínima (180 ms)** sin consumo de barra de energía.
- **Validación de destino** con `PhysicsDirectSpaceState2D` + **corrección de borde (1–3 px)** verificando seguridad tanto en destino como en origen.
- **Rechazo seguro** contra paredes sólidas (no cambia de plano, no dispara cooldown y muestra aviso).
- **Margen de salto (coyote time 90 ms)** si desaparece el piso al cambiar de plano (no se rearma con un segundo cambio en el aire).
- **Atribución de fallo** en pantalla al caer por la brecha tras cambiar de plano.

## Estructura del proyecto

- `scripts/core/` — `Planes` y `RealityController`
- `scripts/player/` — `Player` (`CharacterBody2D`)
- `scripts/rooms/` — Control determinista de `room_01_llegada`
- `scripts/ui/` — `GameHUD`
- `scenes/` — Escenas `.tscn` de jugador, HUD y sala 01
- `resources/tilesets/` — `TileSet` con capas físicas separadas
- `assets/` — Carpeta exclusiva para arte y audio (ver [`ASSETS.md`](ASSETS.md))
- `tests/verify_prototype.gd` — Suite automatizada headless en Godot 4.7.2

## Validación automática por consola

```powershell
& "C:\Users\dariasa\Downloads\Godot_v4.7.2-stable_win64.exe\Godot_v4.7.2-stable_win64_console.exe" --headless --path . --script res://tests/verify_prototype.gd
```
