# Guía de Assets para Parallax: Worldblood (GDD Maestro v1.0)

Este documento define el contrato técnico y visual para generar o reemplazar assets de arte y audio en `assets/` sin romper la lógica ni las colisiones del juego en **Godot 4.7**.

---

## 1. Reglas de oro para la IA de assets

1. **Solo trabaja dentro de `assets/`** (y actualiza la sección **Registro de cambios** al final de este archivo).
2. **NO edites archivos `.gd`**, ni modifiques `collision_layer` / `collision_mask`, ni muevas polígonos/rectángulos de colisión en `.tscn` o `.tres`.
3. **Pixel art estricto (sin antialiasing ni blur):**
   - Resolución lógica del juego: **`320 × 180`**.
   - Tamaño base de tile: **`16 × 16` píxeles**.
   - Tamaño base del protagonista: **`24 × 24` píxeles** (la caja de colisión mide `12 × 20` px y los pies apoyan en la parte inferior del sprite).
   - Exportar siempre en **PNG RGBA con fondo transparente**, bordes nítidos (Nearest Neighbor), sin suavizado ni gradientes semitransparentes innecesarios.
4. **Legibilidad por encima de todo:** los peligros y plataformas deben diferenciarse por **forma e icono**, no solo por color (accesibilidad para daltonismo).

---

## 2. Identidad visual y paletas

El Umbral presenta un templo visible, una abertura en la realidad oculta y un cauce que se cruza durante Revelación. Las paletas de abajo son provisionales para las pruebas de legibilidad. Documenta el pueblo y la fuente de cualquier referencia cultural directa junto a la entrega.

| Elemento | Rol visual | Paleta sugerida (Hex) | Signo / Forma distintiva |
| --- | --- | --- | --- |
| **Común** | Terrazas y muros presentes en ambos planos | `#3B3532` (piedra), `#59514C` (borde luz), `#241F1D` (sombra) | Piedra labrada sólida, bisel plano |
| **Realidad manifiesta** | Suelo firme, portones, ataques directos | `#C89B5B` (ocre), `#8A6336` (terracota), `#4D351C` (borde) | Icono rectangular, bordes rectos escalonados |
| **Realidad oculta** | Plataformas sobre cauces, canales y ondas | `#72D2EE` (cian claro), `#2F7FA3` (azul cauce), `#174359` (profundo) | Icono de onda, borde superior ondulado |
| **Worldblood (Grieta)** | Corriente roja entre planos | `#D94B4B` (carmesí), `#7D1E24` (sombra) | Franja pulsante en la brecha |
| **Sello y portón** | El sello se recoge en la realidad oculta y abre el portón en la manifiesta | `#F2D16B` (oro cálido), `#FFF3B0` (brillo) | Haz vertical y marca provisional |
| **Fondo lejano / medio** | Siluetas paralelas de terrazas | `#111A24`, `#1A2736`, `#243447` | Contraste bajo para no competir con plataformas |

---

## 3. Catálogo y rutas esperadas

### 3.1 Tilesets (`assets/tilesets/`)
> Nota: Los archivos actuales de `16×16` son placeholders funcionales conectados a los TileSet de la escena y referenciados en `resources/tilesets/`. Si los reemplazas **manteniendo `16×16`** (1 solo tile centrado), se actualizan automáticamente en el juego. Si creas un atlas más grande (múltiplos de `16×16`), documenta la grilla para que el dev configure los nuevos IDs en el `TileSet`.

| Archivo | Dimensiones iniciales | Descripción |
| --- | --- | --- |
| `assets/tilesets/tiles_comun.png` | `16 × 16` (o grilla de `16×16`) | Bloque de terraza de piedra compartida |
| `assets/tilesets/tiles_manifiesta.png` | `16 × 16` (o grilla de `16×16`) | Losa ocre de Manifiesta con borde recto |
| `assets/tilesets/tiles_oculta.png` | `16 × 16` (o grilla de `16×16`) | Plataforma azul de Oculta con borde ondulado |

### 3.2 Protagonista (`assets/sprites/player/`)
Spritesheet horizontal (`N` frames de **`24 × 24`** cada uno, mirando hacia la **derecha**).

| Archivo | Tamaño de frame | Frames sugeridos | Uso |
| --- | --- | --- | --- |
| `player_idle.png` | `24 × 24` | 4 | Reposo |
| `player_run.png` | `24 × 24` | 6 | Carrera lateral |
| `player_jump.png` | `24 × 24` | 2 | Ascenso de salto |
| `player_fall.png` | `24 × 24` | 2 | Caída |
| `player_attack.png` | `24 × 24` (o `32 × 24`) | 4 | Corte rápido (preparación, impacto, recuperación) |
| `player_hurt.png` | `24 × 24` | 2 | Daño recibido |
| `player_shift.png` | `24 × 24` | 3 | Destello breve al cambiar de plano |

### 3.3 Jefe: Custodio del Umbral (`assets/sprites/bosses/custodio/`)
El Custodio defiende el tributo. Prioriza siluetas legibles para el aviso de corte local, la ola baja y la descarga resonante. Su aspecto definitivo sigue abierto. Tamaño provisional: **`48 × 48`** o **`64 × 48`** por frame.

| Archivo | Tamaño sugerido | Frames | Uso |
| --- | --- | --- | --- |
| `custodio_idle.png` | `48 × 48` | 4 | Flote / guardia |
| `custodio_telegraph_corte.png` | `48 × 48` | 3 | Alza el brazo (aviso de 650 ms en Manifiesta) |
| `custodio_attack_corte.png` | `48 × 48` | 3 | Ejecución de corte |
| `custodio_recover.png` | `48 × 48` | 3 | Apertura tras un cambio preciso (apertura de 800 ms) |
| `custodio_telegraph_ola.png` | `48 × 48` | 3 | Preparación de Ola del Canal |
| `custodio_telegraph_descarga.png` | `48 × 48` | 3 | Preparación de Descarga Resonante |

### 3.4 Fondos parallax (`assets/backgrounds/umbral/`)
Capas de **`320 × 180`** pensadas para desplazarse en horizontal (`tileable` en X).

| Archivo | Dimensiones | Uso |
| --- | --- | --- |
| `umbral_sky.png` | `320 × 180` | Cielo base |
| `umbral_far.png` | `320 × 180` | Terrazas y picos lejanos (silueta oscura) |
| `umbral_mid.png` | `320 × 180` | Ruinas y vegetación media |

### 3.5 Iconos de HUD y VFX (`assets/ui/icons/`, `assets/vfx/`)
- `assets/ui/icons/icon_manifiesta.png` (`12 × 12` o `16 × 16`) — Icono rectangular ocre.
- `assets/ui/icons/icon_oculta.png` (`12 × 12` o `16 × 16`) — Icono de onda azul.
- `assets/ui/icons/pip_health_full.png` / `pip_health_empty.png` (`8 × 8` o `10 × 10`).
- `assets/vfx/shift_ripple.png` (`32 × 32`, 4 frames) — Onda corta al cambiar de plano.
- `assets/vfx/slash_arc.png` (`24 × 24`, 3 frames) — Arco del corte básico.

### 3.6 Audio (`assets/audio/sfx/`, `assets/audio/music/`)
Formato recomendado: **WAV PCM 16-bit 44.1 kHz** para SFX cortos, **OGG Vorbis** para música/ambiente.

| Archivo | Uso |
| --- | --- |
| `assets/audio/sfx/shift_to_oculta.wav` | Sonido corto al cambiar a Oculta |
| `assets/audio/sfx/shift_to_manifiesta.wav` | Sonido corto al cambiar a Manifiesta |
| `assets/audio/sfx/shift_reject.wav` | Golpe seco corto cuando un sólido bloquea el cambio |
| `assets/audio/sfx/jump.wav` | Salto |
| `assets/audio/sfx/land.wav` | Aterrizaje |
| `assets/audio/sfx/attack_slash.wav` | Corte básico |
| `assets/audio/music/umbral_ambient.ogg` | Pista ambiental en bucle para la demo |

---

## 4. Registro de cambios de assets
*(La IA de arte/audio añade aquí qué archivos subió en cada PR o commit).*

- `v1.0-proto`: Placeholders iniciales de `16×16` (`tiles_comun.png`, `tiles_manifiesta.png`, `tiles_oculta.png`) conservados como arte provisional al migrar la nomenclatura a manifiesta y oculta.
