# Assets de Parallax: Worldblood

Para la **fase 1**, el laboratorio de Llegada usa siluetas y terreno dibujados con formas de Godot. `assets/` queda disponible para la primera entrega nueva.

Gemini puede preparar una silueta provisional del guerrero, un piso de prueba y una referencia de proporciones. El lienzo lógico del juego es de **320 × 180**, con tiles de **16 × 16** y un héroe de alrededor de **24 × 24**.

| Recurso | Ruta de entrega | Dimensiones | Pivote | Estado |
| --- | --- | --- | --- | --- |
| Silueta del guerrero (Opción C) | `assets/sprites/player/player_placeholder.png` | `24 × 24` (`PNG RGBA`, escala `1×`) | `bottom_center` | `draft` |
| Piso de prueba sin costura | `assets/tilesets/floor_placeholder.png` | `16 × 16` (`PNG RGBA`, escala `1×`) | `top_left` | `draft` |
| Vista previa nativa `320 × 180` | `assets/previews/fase01_llegada_preview_320x180.png` | `320 × 180` (`preview` 1×, no runtime) | — | `draft` |
| Vista previa ampliada Fase 1 | `assets/previews/fase01_llegada_preview.png` | `640 × 538` (`preview` x5/x2, no runtime) | — | `draft` |

Entregar PNG RGBA a escala 1×, con bordes nítidos, y registrar ruta, dimensiones, pivote y procedencia. Si la entrega es una referencia, identificarla como concepto. Codex conecta los recursos en Godot y comprueba su encaje con la geometría y las colisiones.

Consultar las páginas 4–5, 7 y 48 del [Plan Maestro de Producción](docs/Parallax_Plan_Maestro_Produccion.pdf) para el contrato visual, la fase 1 y el manifiesto de entrega.

## Entrega actual · Fase 1 (`draft`)

- **Manifiestos JSON:** [player_placeholder.manifest.json](assets/sprites/player/player_placeholder.manifest.json) y [floor_placeholder.manifest.json](assets/tilesets/floor_placeholder.manifest.json) (`art_profile: "A"`, `native_pixel_grid: true`, `status: "draft"`).
- **Procedencia:** 100 % pixel art nativo original creado para *Parallax: Worldblood* (sin material externo ni símbolos culturales reales).
- **Integración para Codex:**
  - `player_placeholder.png`: pose lateral estática mirando a la derecha basada en la **Opción C**, pies apoyados en la fila inferior (`y = 23`, centrados en `x = 11..12`), lista para alinear con el `CollisionShape2D` (`12 × 20`) de `scenes/player/player.tscn` manteniendo el `bottom_center` en `y = +10`.
  - `floor_placeholder.png`: tile `16 × 16` con borde superior claro (`#B5A68E`) para leer la superficie y el corte de la brecha de `40 px`, con mampostería continua en horizontal sin costuras en `x = 0` / `x = 15`.

## Entrega · Fase 2 (`draft`, comparativa de Revelación)

Comparativa visual de [Revelación](scenes/rooms/room_02_revelacion.tscn) en perfil **A** (`320 × 180`), conservando exactamente el mismo encuadre e hitos arquitectónicos de **A02 · Umbral de las Terrazas** y las coordenadas bloqueadas (`piso y = 144`, `puente x = 144..183 / y = 144..155`, `pilar x = 28..43 / y = 112..143`, `guerrero en SpawnPoint (68, 134)`):

| Recurso | Ruta de entrega | Dimensiones | Pivote | Estado |
| --- | --- | --- | --- | --- |
| Estado 1 · Manifiesta | `assets/previews/fase02_revelacion_01_manifiesta_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `draft` |
| Estado 2 · Vista de Oculta (`E`) | `assets/previews/fase02_revelacion_02_observacion_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `draft` |
| Estado 3 · Oculta transitable (`L`) | `assets/previews/fase02_revelacion_03_oculta_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `draft` |
| Hoja comparativa (color + escala de grises) | `assets/previews/fase02_revelacion_comparativa.png` | `1040 × 1160` (`PNG RGBA`, `2×/3×/4×` nearest) | `—` | `draft` |

- **Manifiestos JSON:** [fase02_revelacion_01_manifiesta_320x180.manifest.json](assets/previews/fase02_revelacion_01_manifiesta_320x180.manifest.json), [fase02_revelacion_02_observacion_320x180.manifest.json](assets/previews/fase02_revelacion_02_observacion_320x180.manifest.json), [fase02_revelacion_03_oculta_320x180.manifest.json](assets/previews/fase02_revelacion_03_oculta_320x180.manifest.json) y [fase02_revelacion_comparativa.manifest.json](assets/previews/fase02_revelacion_comparativa.manifest.json).
- **Señales visuales propuestas (legibles por forma y valor incluso en escala de grises):**
  - **Manifiesta:** atmósfera cálida de terrazas al atardecer (`#6B543A / #A98E58`), hueco abierto entre `x = 144..183` hacia la esclusa oscura, zona despejada en `x = 28..43` e insignia HUD circular sólida.
  - **Observación (`E`, no transitable):** velo periférico cian tenue, destello ocular en el guerrero e interior **hueco** en puente y pilar (el abismo y la mampostería trasera siguen visibles a través de un tramado diagonal mínimo), contorno **discontinuo** `1 px` con esquineros y separación de `1 px` respecto a ambos bordes del acantilado para que nunca parezca pisable; insignia HUD círculo + ojo punteado.
  - **Oculta (`L`, sólida y transitable):** transformación arquitectónica con conductos divinos encendidos en terrazas y nichos; el **puente** pasa a ser un bloque pétreo **100 % opaco**, anclado físicamente a ambos labios del acantilado con borde superior continuo de alto contraste a ras de `y = 144` y canal luminoso en `y = 150`; el **pilar** se vuelve un monolito opaco con capitel biselado, zócalo y sombra de contacto en `y = 144`; insignia HUD de ojo abstracto iluminado.

### Sprites runtime · Fase 2 (`draft`, puente y pilar de Revelación)

| Recurso | Ruta de entrega | Dimensiones | Pivote | Anclaje en `room_02_revelacion.tscn` | Estado |
| --- | --- | --- | --- | --- | --- |
| Puente · Observación (`E`) | `assets/sprites/occult/occult_bridge_observe.png` | `40 × 12` (`PNG RGBA`, `1×`) | `top_left` | `centered = false` en `(144, 144)` (`centered = true` en `(164, 150)`) | `draft` |
| Puente · Oculta sólida (`L`) | `assets/sprites/occult/occult_bridge_solid.png` | `40 × 12` (`PNG RGBA`, `1×`) | `top_left` | `centered = false` en `(144, 144)` (`centered = true` en `(164, 150)`), borde superior a ras en `y = 144` | `draft` |
| Pilar · Observación (`E`) | `assets/sprites/occult/occult_pillar_observe.png` | `16 × 32` (`PNG RGBA`, `1×`) | `bottom_center` | Base en `(36, 144)`: `centered = true` en `(36, 128)` (`offset = (0, -16)` si `pos = (36, 144)`) | `draft` |
| Pilar · Oculta sólida (`L`) | `assets/sprites/occult/occult_pillar_solid.png` | `16 × 32` (`PNG RGBA`, `1×`) | `bottom_center` | Base en `(36, 144)`: `centered = true` en `(36, 128)` (`offset = (0, -16)` si `pos = (36, 144)`), zócalo apoyado en `y = 144` | `draft` |

- **Manifiestos JSON:** [occult_bridge_observe.manifest.json](assets/sprites/occult/occult_bridge_observe.manifest.json), [occult_bridge_solid.manifest.json](assets/sprites/occult/occult_bridge_solid.manifest.json), [occult_pillar_observe.manifest.json](assets/sprites/occult/occult_pillar_observe.manifest.json) y [occult_pillar_solid.manifest.json](assets/sprites/occult/occult_pillar_solid.manifest.json).
- **Notas de integración para Codex:** en `occult_bridge_observe.png` las columnas `x = 0` y `x = 39` son transparentes para conservar separación visual de `1 px` respecto a las plataformas y mantener visible el hueco detrás; en `occult_bridge_solid.png` y `occult_pillar_solid.png` todo el rectángulo de colisión (`Bridge` `144..184 × 144..156`, `Pillar` `28..44 × 112..144`) es opaco sin modificar las formas físicas de la escena.

## Entrega · Fase 3 (`concept_only`, primer corte del Custodio del Tributo)

Tira conceptual de 5 viñetas a escala nativa en perfil **A** (`320 × 180`), alineada con [FASE_03_COMBATE.md](docs/FASE_03_COMBATE.md) y **A02 · Umbral de las Terrazas** (`piso y = 144`, guerrero en `(96, 144)`, Custodio del Tributo en `(176, 144)`, zona candidata `x = 80..175 / y = 112..143`):

| Recurso | Ruta de entrega | Dimensiones | Pivote | Estado |
| --- | --- | --- | --- | --- |
| Viñeta 1 · Aviso en Manifiesta (`650 ms`) | `assets/previews/fase03_custodio_01_aviso_manifiesta_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 2 · Impacto en Manifiesta | `assets/previews/fase03_custodio_02_impacto_manifiesta_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 3 · Recuperación normal | `assets/previews/fase03_custodio_03_recuperacion_normal_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 4 · Eco desde Oculta | `assets/previews/fase03_custodio_04_eco_oculta_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 5 · Apertura por cambio preciso (`800 ms`) | `assets/previews/fase03_custodio_05_apertura_precisa_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Tira comparativa (color + escala de grises) | `assets/previews/fase03_custodio_corte_tira_comparativa.png` | `1336 × 1940` (`PNG RGBA`, `2×` nearest) | `—` | `concept_only` |

- **Manifiestos JSON:** [fase03_custodio_01_aviso_manifiesta_320x180.manifest.json](assets/previews/fase03_custodio_01_aviso_manifiesta_320x180.manifest.json), [fase03_custodio_02_impacto_manifiesta_320x180.manifest.json](assets/previews/fase03_custodio_02_impacto_manifiesta_320x180.manifest.json), [fase03_custodio_03_recuperacion_normal_320x180.manifest.json](assets/previews/fase03_custodio_03_recuperacion_normal_320x180.manifest.json), [fase03_custodio_04_eco_oculta_320x180.manifest.json](assets/previews/fase03_custodio_04_eco_oculta_320x180.manifest.json), [fase03_custodio_05_apertura_precisa_320x180.manifest.json](assets/previews/fase03_custodio_05_apertura_precisa_320x180.manifest.json) y [fase03_custodio_corte_tira_comparativa.manifest.json](assets/previews/fase03_custodio_corte_tira_comparativa.manifest.json).
- **Lectura sin audio ni color:** círculo sólido sobre la zona = origen en **Manifiesta**; marca discontinua (`Aviso`) vs. media luna llena y barra continua en el suelo (`Impacto`) vs. marca apagada con postura cerrada (`Recuperación normal`) vs. contorno hueco sin relleno bajo corchetes punteados (`Eco desde Oculta`) vs. silueta abierta hacia atrás + núcleo expuesto luminoso + retícula/rombo superior + destello junto al guerrero (`Apertura por cambio preciso`).

### Sprites runtime · Fase 3 (`integrated`, Custodio del Tributo y corte local)

| Recurso | Ruta de entrega | Dimensiones | Pivote | Anclaje en `room_03_custodio.tscn` | Estado |
| --- | --- | --- | --- | --- | --- |
| Custodio · Aviso (`650 ms`) | `assets/sprites/bosses/custodio/custodio_warning.png` | `48 × 48` (`PNG RGBA`, `1×`) | `bottom_center` (`24, 48`) | `CustodianAnchor (176, 144)` (`offset = (0, -24)` o `centered = true` en `(176, 120)`) | `integrated` |
| Custodio · Impacto (`100 ms`) | `assets/sprites/bosses/custodio/custodio_impact.png` | `48 × 48` (`PNG RGBA`, `1×`) | `bottom_center` (`24, 48`) | `CustodianAnchor (176, 144)` (`offset = (0, -24)` o `centered = true` en `(176, 120)`) | `integrated` |
| Custodio · Recuperación (`450 ms`) | `assets/sprites/bosses/custodio/custodio_recovery.png` | `48 × 48` (`PNG RGBA`, `1×`) | `bottom_center` (`24, 48`) | `CustodianAnchor (176, 144)` (`offset = (0, -24)` o `centered = true` en `(176, 120)`) | `integrated` |
| Custodio · Apertura (`800 ms`) | `assets/sprites/bosses/custodio/custodio_opening.png` | `48 × 48` (`PNG RGBA`, `1×`) | `bottom_center` (`24, 48`) | `CustodianAnchor (176, 144)` (`offset = (0, -24)` o `centered = true` en `(176, 120)`) | `integrated` |
| Corte · Aviso | `assets/vfx/custodio/custodio_cut_warning.png` | `96 × 32` (`PNG RGBA`, `1×`) | `top_left` (`0, 0`) | `Sprite2D` (`centered = false`) en `(80, 112)` (o `centered = true` en `(128, 128)`) | `integrated` |
| Corte · Impacto | `assets/vfx/custodio/custodio_cut_impact.png` | `96 × 32` (`PNG RGBA`, `1×`) | `top_left` (`0, 0`) | `Sprite2D` (`centered = false`) en `(80, 112)` (o `centered = true` en `(128, 128)`), filo opaco y relleno tenue | `integrated` |
| Corte · Eco desde Oculta | `assets/vfx/custodio/custodio_cut_echo.png` | `96 × 32` (`PNG RGBA`, `1×`) | `top_left` (`0, 0`) | `Sprite2D` (`centered = false`) en `(80, 112)` (o `centered = true` en `(128, 128)`), contorno hueco sin relleno | `integrated` |

- **Manifiestos JSON:** [custodio_warning.manifest.json](assets/sprites/bosses/custodio/custodio_warning.manifest.json), [custodio_impact.manifest.json](assets/sprites/bosses/custodio/custodio_impact.manifest.json), [custodio_recovery.manifest.json](assets/sprites/bosses/custodio/custodio_recovery.manifest.json), [custodio_opening.manifest.json](assets/sprites/bosses/custodio/custodio_opening.manifest.json), [custodio_cut_warning.manifest.json](assets/vfx/custodio/custodio_cut_warning.manifest.json), [custodio_cut_impact.manifest.json](assets/vfx/custodio/custodio_cut_impact.manifest.json) y [custodio_cut_echo.manifest.json](assets/vfx/custodio/custodio_cut_echo.manifest.json).
- **Notas de integración para Codex:** `custodio_recovery.png` sirve también para `Phase.WAIT`; en `custodio_cut_impact.png`, el filo es 100 % opaco hasta `x = 0` mientras el barrido interior usa alfa ≤ `0.20` para mantener visible al guerrero `(96, 144)` durante el impacto.

Integrados en `room_03_custodio.tscn`. Las poses y los efectos son provisionales.

### Entrega · Fase 3 (`concept_only`, ola baja del Custodio del Tributo)

Tira conceptual de 4 viñetas en perfil **A** (`320 × 180`), alineada con [FASE_03_OLA_BAJA.md](docs/FASE_03_OLA_BAJA.md) (`suelo y = 144`, Custodio en `(176, 144)`, ola de `16 × 8` desde `y = 136` hasta `y = 144` avanzando hacia la izquierda a `156 px/s` con frentes en `x = 160, 92, 72`):

| Recurso | Ruta de entrega | Dimensiones | Pivote | Estado |
| --- | --- | --- | --- | --- |
| Viñeta 1 · Aviso bajo en Oculta (`550 ms`) | `assets/previews/fase03_custodio_ola_01_aviso_oculta_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 2 · Salida de la ola (`x = 160`) | `assets/previews/fase03_custodio_ola_02_salida_x160_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 3 · Guerrero saltando por encima (`x = 92`) | `assets/previews/fase03_custodio_ola_03_salto_x92_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 4 · Eco desde Manifiesta (`x = 72`) | `assets/previews/fase03_custodio_ola_04_eco_manifiesta_x72_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Tira comparativa (color + escala de grises) | `assets/previews/fase03_custodio_ola_baja_tira_comparativa.png` | `1336 × 1556` (`PNG RGBA`, `2×` nearest) | `—` | `concept_only` |

- **Manifiestos JSON:** [fase03_custodio_ola_01_aviso_oculta_320x180.manifest.json](assets/previews/fase03_custodio_ola_01_aviso_oculta_320x180.manifest.json), [fase03_custodio_ola_02_salida_x160_320x180.manifest.json](assets/previews/fase03_custodio_ola_02_salida_x160_320x180.manifest.json), [fase03_custodio_ola_03_salto_x92_320x180.manifest.json](assets/previews/fase03_custodio_ola_03_salto_x92_320x180.manifest.json), [fase03_custodio_ola_04_eco_manifiesta_x72_320x180.manifest.json](assets/previews/fase03_custodio_ola_04_eco_manifiesta_x72_320x180.manifest.json) y [fase03_custodio_ola_baja_tira_comparativa.manifest.json](assets/previews/fase03_custodio_ola_baja_tira_comparativa.manifest.json).
- **Lectura sin rótulos ni audio:** postura agachada golpeando al suelo + cresta afilada de `16 × 8` a ras de `y = 144` con aire completamente despejado encima (`«salta»`); icono de **ojo abstracto** identifica **Oculta** como plano de origen; desde **Manifiesta** (HUD circular sólido) la ola se dibuja como contorno hueco discontinuo con el ojo entre corchetes.

### Sprites runtime · Fase 3 (`integrated`, ola baja del Custodio del Tributo)

Sprites provisionales (`art_profile: "A"`, `status: "integrated"`, `native_pixel_grid: true`) integrados en `scenes/rooms/room_03_custodio_ola.tscn`, siguiendo `docs/FASE_03_OLA_BAJA.md`:

| Pieza | Archivo | Dimensiones | Pivote / Anclaje Godot | Estado |
| --- | --- | --- | --- | --- |
| Pose baja del Custodio | `assets/sprites/bosses/custodio/custodio_wave_warning.png` | `48 × 48` | `bottom_center (24, 48)` → base en `(176, 144)` | `integrated` |
| Aviso en el suelo (550 ms) | `assets/vfx/custodio/custodio_wave_warning_ground.png` | `16 × 8` | `top_left (0, 0)` → fijo en `(160, 136)` | `integrated` |
| Ola sólida (Oculta) | `assets/vfx/custodio/custodio_wave_solid.png` | `16 × 8` | `top_left (0, 0)` → nace en `(160, 136)`, avanza a `-156 px/s` | `integrated` |
| Eco hueco (Manifiesta) | `assets/vfx/custodio/custodio_wave_echo.png` | `16 × 8` | `top_left (0, 0)` → mismo anclaje móvil que `custodio_wave_solid.png` | `integrated` |

- **Manifiestos JSON:** [custodio_wave_warning.manifest.json](assets/sprites/bosses/custodio/custodio_wave_warning.manifest.json), [custodio_wave_warning_ground.manifest.json](assets/vfx/custodio/custodio_wave_warning_ground.manifest.json), [custodio_wave_solid.manifest.json](assets/vfx/custodio/custodio_wave_solid.manifest.json) y [custodio_wave_echo.manifest.json](assets/vfx/custodio/custodio_wave_echo.manifest.json).

### Entrega · Fase 3 (`concept_only`, descarga resonante del Custodio del Tributo)

Tira conceptual de 4 viñetas en perfil **A** (`320 × 180`), alineada con [FASE_03_DESCARGA.md](docs/FASE_03_DESCARGA.md) (`suelo y = 144`, guerrero inicial en `(96, 144)`, Custodio en `(176, 144)` y franja fija de `64 × 144` con límites en `x = 64` y `x = 128`):

| Recurso | Ruta de entrega | Dimensiones | Pivote | Estado |
| --- | --- | --- | --- | --- |
| Viñeta 1 · Aviso (`700 ms`, `x = 64..128`) | `assets/previews/fase03_custodio_descarga_01_aviso_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 2 · Salida lateral (`x = 48`) | `assets/previews/fase03_custodio_descarga_02_salida_lateral_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 3 · Impacto en Manifiesta (`150 ms`) | `assets/previews/fase03_custodio_descarga_03_impacto_manifiesta_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 4 · Impacto en Oculta (`150 ms`) | `assets/previews/fase03_custodio_descarga_04_impacto_oculta_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Tira comparativa (color + escala de grises) | `assets/previews/fase03_custodio_descarga_tira_comparativa.png` | `1336 × 1556` (`PNG RGBA`, `2×` nearest) | `—` | `concept_only` |

- **Manifiestos JSON:** [fase03_custodio_descarga_01_aviso_320x180.manifest.json](assets/previews/fase03_custodio_descarga_01_aviso_320x180.manifest.json), [fase03_custodio_descarga_02_salida_lateral_320x180.manifest.json](assets/previews/fase03_custodio_descarga_02_salida_lateral_320x180.manifest.json), [fase03_custodio_descarga_03_impacto_manifiesta_320x180.manifest.json](assets/previews/fase03_custodio_descarga_03_impacto_manifiesta_320x180.manifest.json), [fase03_custodio_descarga_04_impacto_oculta_320x180.manifest.json](assets/previews/fase03_custodio_descarga_04_impacto_oculta_320x180.manifest.json) y [fase03_custodio_descarga_tira_comparativa.manifest.json](assets/previews/fase03_custodio_descarga_tira_comparativa.manifest.json).
- **Lectura sin rótulos ni audio:** bordes discontinuos en `x = 64` y `x = 128` con cheurones hacia ambos corredores laterales + iconos juntos de **Manifiesta y Oculta** arriba (`«sal por un lado»`); en impacto (`150 ms`), los dos planos muestran bordes continuos y relleno activo idéntico sin eco ni núcleo expuesto.

### Sprites runtime · Fase 3 (`integrated`, descarga resonante del Custodio del Tributo)

Sprites provisionales (`art_profile: "A"`, `status: "integrated"`, `native_pixel_grid: true`) integrados en `scenes/rooms/room_03_custodio_descarga.tscn`, siguiendo `docs/FASE_03_DESCARGA.md`:

| Pieza | Archivo | Dimensiones | Pivote / Anclaje Godot | Estado |
| --- | --- | --- | --- | --- |
| Pose de canalización | `assets/sprites/bosses/custodio/custodio_discharge_warning.png` | `48 × 48` | `bottom_center (24, 48)` → base en `(176, 144)` | `integrated` |
| Franja de aviso (`700 ms`) | `assets/vfx/custodio/custodio_discharge_warning_zone.png` | `64 × 144` | `top_left (0, 0)` → fija en `(64, 0)` | `integrated` |
| Columna activa compartida (`150 ms`) | `assets/vfx/custodio/custodio_discharge_impact.png` | `64 × 144` | `top_left (0, 0)` → fija en `(64, 0)` en ambos planos | `integrated` |
| Señal de ambos planos | `assets/vfx/custodio/custodio_discharge_planes.png` | `32 × 14` | `top_left (0, 0)` → fija en `(80, 10)` | `integrated` |

- **Manifiestos JSON:** [custodio_discharge_warning.manifest.json](assets/sprites/bosses/custodio/custodio_discharge_warning.manifest.json), [custodio_discharge_warning_zone.manifest.json](assets/vfx/custodio/custodio_discharge_warning_zone.manifest.json), [custodio_discharge_impact.manifest.json](assets/vfx/custodio/custodio_discharge_impact.manifest.json) y [custodio_discharge_planes.manifest.json](assets/vfx/custodio/custodio_discharge_planes.manifest.json).

### Entrega · Etapa 04 (`concept_only`, sello en Oculta y portón en Manifiesta)

Tira conceptual de 4 viñetas en perfil **A** (`320 × 180`), alineada con el relevo de etapa 04 en [FASE_03_DESCARGA.md](docs/FASE_03_DESCARGA.md) (suelo `y = 144`, brecha en `x = 144..184`, hito común en `x = 196..210` y marco del portón en `x = 264..304`):

| Recurso | Ruta de entrega | Dimensiones | Pivote | Estado |
| --- | --- | --- | --- | --- |
| Viñeta 1 · Sello recogible en Oculta | `assets/previews/fase04_revelacion_01_sello_oculta_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 2 · Portón en Manifiesta: cerrado | `assets/previews/fase04_revelacion_02_porton_cerrado_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 3 · Portón en Manifiesta: sello colocado | `assets/previews/fase04_revelacion_03_porton_sello_colocado_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Viñeta 4 · Portón en Manifiesta: paso abierto | `assets/previews/fase04_revelacion_04_porton_abierto_320x180.png` | `320 × 180` (`PNG RGBA`, `1×`) | `—` | `concept_only` |
| Tira comparativa (color + escala de grises) | `assets/previews/fase04_revelacion_sello_porton_tira_comparativa.png` | `1336 × 1556` (`PNG RGBA`, `2×` nearest) | `—` | `concept_only` |

- **Manifiestos JSON:** [fase04_revelacion_01_sello_oculta_320x180.manifest.json](assets/previews/fase04_revelacion_01_sello_oculta_320x180.manifest.json), [fase04_revelacion_02_porton_cerrado_320x180.manifest.json](assets/previews/fase04_revelacion_02_porton_cerrado_320x180.manifest.json), [fase04_revelacion_03_porton_sello_colocado_320x180.manifest.json](assets/previews/fase04_revelacion_03_porton_sello_colocado_320x180.manifest.json), [fase04_revelacion_04_porton_abierto_320x180.manifest.json](assets/previews/fase04_revelacion_04_porton_abierto_320x180.manifest.json) y [fase04_revelacion_sello_porton_tira_comparativa.manifest.json](assets/previews/fase04_revelacion_sello_porton_tira_comparativa.manifest.json).
- **Lectura en grises y hitos comunes:** en Oculta el sello romboidal flota sobre el pedestal `(228..244)` mientras el portón queda atenuado; en Manifiesta la estela `(196..210)` y el marco `(264..304)` conservan coordenadas exactas y diferencian los tres estados del portón por valor y silueta (cavidad negra cerrada → rombo blanco con traba retraída y rendija luminosa → vano oscuro abierto con sello activo arriba en el dintel).

### Sprites runtime · Etapa 04 (`integrated`, sello y portón de Revelación)

Sprites provisionales (`art_profile: "A"`, `status: "integrated"`, `native_pixel_grid: true`) integrados en `scenes/rooms/room_02_porton.tscn`, siguiendo `docs/FASE_04_UMBRAL.md`:

| Pieza | Archivo | Dimensiones | Pivote / Anclaje Godot | Estado |
| --- | --- | --- | --- | --- |
| Sello flotante | `assets/sprites/umbral/revelacion/seal_oculta.png` | `12 × 12` | `center (6, 6)` → `(236, 119)` | `integrated` |
| Pedestal del sello | `assets/sprites/umbral/revelacion/seal_pedestal.png` | `16 × 8` | `top_left (0, 0)` → `(228, 136)` | `integrated` |
| Portón cerrado | `assets/sprites/umbral/revelacion/gate_closed.png` | `40 × 68` | `top_left (0, 0)` → `(264, 76)` | `integrated` |
| Portón con sello colocado (`250 ms`) | `assets/sprites/umbral/revelacion/gate_seal_placed.png` | `40 × 68` | `top_left (0, 0)` → `(264, 76)` (hoja cerrada hasta `y = 67`) | `integrated` |
| Portón abierto | `assets/sprites/umbral/revelacion/gate_open.png` | `40 × 68` | `top_left (0, 0)` → `(264, 76)` (vano `x = 8..31, y = 20..67` transparente) | `integrated` |
| Estela común | `assets/sprites/umbral/revelacion/landmark_stela.png` | `14 × 48` | `top_left (0, 0)` → `(196, 96)` | `integrated` |

- **Manifiestos JSON:** [seal_oculta.manifest.json](assets/sprites/umbral/revelacion/seal_oculta.manifest.json), [seal_pedestal.manifest.json](assets/sprites/umbral/revelacion/seal_pedestal.manifest.json), [gate_closed.manifest.json](assets/sprites/umbral/revelacion/gate_closed.manifest.json), [gate_seal_placed.manifest.json](assets/sprites/umbral/revelacion/gate_seal_placed.manifest.json), [gate_open.manifest.json](assets/sprites/umbral/revelacion/gate_open.manifest.json) y [landmark_stela.manifest.json](assets/sprites/umbral/revelacion/landmark_stela.manifest.json).





