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
