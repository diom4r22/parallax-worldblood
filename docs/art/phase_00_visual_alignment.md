# Etapa 00 · Alineación visual y auditoría de dirección artística

**Responsable** · Antigravity (dirección artística y producción visual).  
**Base auditada** · Rama `studio/f00-20261209-122515-654047`, commit `a093613495e0e3012259d20501d85983602d57d4` (el informe original partió de `969a08265c07922c76148284663f10ddca6f519d`). Revisión cruzada contra el informe técnico actualizado de Codex ([docs/contracts/phase_00.md](../contracts/phase_00.md)), la memoria compartida ([docs/contracts/phase_00_shared.md](../contracts/phase_00_shared.md)), [docs/ART_BIBLE.md](../ART_BIBLE.md), [docs/VISUAL_CONTEXT.md](../VISUAL_CONTEXT.md), [docs/FASE_01.md](../FASE_01.md), [ASSETS.md](../../ASSETS.md), [docs/asset_manifest.example.json](../asset_manifest.example.json), la configuración y escenas activas y los ocho archivos PNG en [docs/visual_refs/](../visual_refs/).

**Alcance y limitaciones declaradas** · Esta entrega es exclusivamente de auditoría visual y documental para la Etapa 00. No se produjeron assets, escenas ni código, y no se modificó el informe técnico ni la memoria compartida.
- **Inspección visual directa:** se inspeccionaron directamente los **8 PNG** de `docs/visual_refs/`.
- **Fuentes documentales y PDF:** esta actualización cotejó directamente `docs/ART_BIBLE.md`, `docs/VISUAL_CONTEXT.md`, `docs/FASE_01.md`, `ASSETS.md`, `docs/contracts/phase_00.md`, `docs/contracts/phase_00_shared.md`, `project.godot`, `room_01_llegada.tscn` y `player.tscn`. No se abrieron directamente los tres PDF maestros (`Parallax_Worldblood_GDD_Maestro_v1.0.pdf`, `Parallax_Plan_Maestro_Produccion.pdf`, `Parallax_Biblia_Artistica_v2.pdf`) ni se releyeron íntegramente `GDD_MASTER.txt` y `PRODUCTION_PLAN.txt` en esta pasada, apoyándose en la auditoría documental consolidada y las citas verificadas de los informes vigentes.
- **Validación en motor:** aunque Codex confirmó la disponibilidad de Godot `4.7.2.stable.official.ed1daf0bf` en el entorno, por el alcance documental de la Etapa 00 no se ejecutó la importación, la suite `tests/verify_prototype.gd`, las pruebas físicas ni capturas o mediciones de rendimiento; toda validación en motor queda pendiente para la Etapa 01 y posteriores.

---

## 1. Qué entendemos por *Parallax: Worldblood*

*Parallax: Worldblood* es un metroidvania 2D lateral de acción, exploración y fantasía oscura ambientado en una América fantástica. Un guerrero elegido colectivamente por pueblos distintos —no por una profecía divina— descubre en el Umbral, al observar la realidad **Oculta**, que los dioses se burlan del sufrimiento humano mientras absorben sus tributos. La alianza de los pueblos ya existe al comienzo y recupera sus rutas y capacidad de acción a lo largo de la campaña.

Desde la dirección artística, el proyecto descansa sobre cinco pilares no negociables:

1. **Belleza natural frente a corrupción dolorosa:** el mundo no debe ser un pasillo oscuro homogéneo. Alternar paisajes luminosos, flora, agua, arquitectura viva y refugios cálidos hace que la fractura dimensional y el avance orgánico del *Worldblood* resulten inquietantes y emocionalmente significativos.
2. **Eje territorial independiente del eje dimensional:** el atlas conserva **8 macrorregiones**, **32 submapas** con identidad propia (paleta, horizonte, clima, materiales y arquitectura) y un catálogo de trabajo de **62 encuentros** (22 jefes principales, 16 opcionales y 24 minibosses). No se convierte en un castillo continuo.
3. **Cuatro realidades jugables aprobadas (distintas del parallax visual de fondo):**
   - **Manifiesta:** materia visible, pueblos, naturaleza y huellas del abandono. Referencia espacial base.
   - **Oculta:** conductos del tributo, miradas y arquitectura divina, rutas invisibles reveladas por observación y tránsito.
   - **Rota:** discontinuidad estructural, vacíos, fragmentos suspendidos y trayectorias alteradas; debe distinguir claramente lo transitable de la decoración.
   - **Corrompida:** *Worldblood* vivo, materia deformada, raíces y criaturas alteradas con peligro anticipado.
   - La quinta realidad primordial sigue **no aprobada** y no debe diseñarse como canon. Ninguna sala está obligada a tener cuatro variantes si su ficha territorial no lo exige.
4. **Estándar comercial artesanal:** pixel art lateral diseñado en cuadrícula nativa, con siluetas inequívocas, masas deliberadas y fondos vivos independientes de la cámara. Prohibido presentar bloques geométricos, recolores simples, ilustraciones reducidas automáticamente o UI por defecto de Godot como arte final.
5. **Rigor cultural y separación entre ficción e investigación:** no generalizar pueblos indígenas en una estética pan-indígena genérica, no mezclar insignias sagradas reales como adorno y no presentar antagonistas ficticios como representaciones de deidades reales. Toda referencia cultural específica requiere investigación por pueblo, contexto y aprobación de Diomar.

---

## 2. Estado actual del repositorio y revisión cruzada con Codex

La inspección directa de [project.godot](../../project.godot), [room_01_llegada.tscn](../../scenes/rooms/room_01_llegada.tscn) y [player.tscn](../../scenes/player/player.tscn) confirma íntegramente el inventario registrado por Codex en [docs/contracts/phase_00.md](../contracts/phase_00.md):

| Elemento | Estado verificado en el worktree | Implicación visual inmediata |
| --- | --- | --- |
| Configuración de pantalla ([project.godot](../../project.godot)) | Viewport lógico **320 × 180** (Perfil A), ventana 1280 × 720, `canvas_items`, escala entera, `default_texture_filter = 0`, `snap_2d_transforms_to_pixel = true`, `snap_2d_vertices_to_pixel = true`, renderizador `gl_compatibility`. | La Fase 01 debe respetar estrictamente el Perfil A (píxeles nativos 1×). Cualquier migración al Perfil B (`640 × 360`) es posterior y requiere aprobación de Diomar. |
| Sala activa ([room_01_llegada.tscn](../../scenes/rooms/room_01_llegada.tscn)) | Cámara fija en `(160, 90)`. Fondo plano `Polygon2D` gris azulado oscuro `(0.09, 0.11, 0.14)`. Dos plataformas grises `(0.32, 0.38, 0.43)` con borde superior en `y = 144` y profundidad de `36 px` (`y = 144..180`): izquierda `x = 0..144` y derecha `x = 184..320` (brecha exacta de **40 px**). Etiquetas `Label` por defecto para estado y controles. | Terreno y fondo son *graybox* puro. La brecha de 40 px y la cota `y = 144` son contratos físicos inalterables en Fase 01. Además, `x = 184` cae a **8 px** de la cuadrícula global de `16 px` y la profundidad es `36 px` (2,25 tiles): el dibujo del suelo deberá anclarse o recortarse por plataforma para coincidir exactamente con los sólidos. |
| Protagonista ([player.tscn](../../scenes/player/player.tscn)) | `CharacterBody2D` en `(68, 134)` con colisionador rectangular `12 × 20` (apoyo físico local en `(0, 10)`) y `Polygon2D` beige `(0.88, 0.75, 0.55)` de 12 × 20 px. | El sprite provisional de Fase 01 (`24 × 24`) debe alinear la planta de los pies exactamente al apoyo local `(0, 10)` sin alterar el colisionador. |
| Recursos gráficos (`assets/`) | Solo contiene `.gitkeep`. No existen PNG de juego, tilesets, animaciones, VFX, audio ni manifiestos reales. | Todo el arte de producción y las muestras provisionales están por crear a partir de la Fase 01. |

**Acuerdo de coordinación con Codex:**
- Codex mantiene autoridad sobre física, colisiones, coordenadas, reloj de combate y contratos de escena. Antigravity no mueve plataformas ni modifica hitboxes por criterio estético.
- Toda entrega visual incluirá PNG RGBA a escala nativa, vista previa a tamaño de juego y ficha de `manifest` basada en [asset_manifest.example.json](../asset_manifest.example.json) con estado explícito (`concept_only`, `draft`, `integrated`, `approved`).
- Ninguna entrega sustituye la aprobación final de Diomar Alexis Arias Albarracín.

---

## 3. Auditoría del paquete de referencias visuales (`docs/visual_refs/`)

Todas las imágenes de `docs/visual_refs/` se clasifican como **`concept_only`**. No son assets integrables ni guías para copiar píxel a píxel.

| Archivo | Contenido observado | Valor aprovechable | Discrepancias y riesgos respecto a canon / Biblia |
| --- | --- | --- | --- |
| [01_mockup_grid_gameplay.png](../visual_refs/01_mockup_grid_gameplay.png) | Rejilla **2 × 3 (6 viñetas)** de selva/ruinas con cascada, guerrero visto de espaldas, cubo cian en la brecha, haz vertical que divide luz cálida y corrupción carmesí, jefe orgánico con cuernos/ojos múltiples y grietas rojas bajo la roca. Incluye texto `"FUSIÓN ÚNICA"` y máscara dorada. | Conservación de hitos (cascada, terrazas de piedra, silueta de suelo) entre estados; contraste tonal entre fondo luminoso y silueta oscura del héroe; sensación de *Worldblood* emergiendo desde el subsuelo. | `VISUAL_CONTEXT.md` la llama erróneamente "2×2". Perspectiva trasera/diorama (no lateral 2D). El haz vertical blanco satura el centro y viola la pauta antidestellos. La etiqueta `"FUSIÓN ÚNICA"` no está aprobada. |
| [02_mockup_four_screens.png](../visual_refs/02_mockup_four_screens.png) | Rejilla **2 × 3 (6 paneles)**: panel superior izquierdo con tira de **3 realidades** y texto IA corrupto (*"Alternancia de realiades... El jugadar..."*); cinco paneles con variaciones de cascada dividida y grietas rojas. | Lectura clara de continuidad espacial del escenario durante la transición; contraste frío/cálido/carmesí como punto de partida cromático. | Muestra **3 realidades** en lugar de las 4 aprobadas. Mantiene perspectiva trasera no jugable. Texto IA ilegible. Riesgo de interpretar el cambio como una división de pantalla permanente. |
| [03_keyart_indie_concept.png](../visual_refs/03_keyart_indie_concept.png) | Ilustración promocional vertical con título `"PARALLAX WORLDBLOOD"`: guerrero en silueta sobre cornisa de piedra, cascada escalonada, torres en selva bañada por luz solar y grietas rojas de *Worldblood* entre raíces debajo. | Excelente norte de **tono emocional, monumentalidad y jerarquía de valores** (fondo cálido/turquesa luminoso, plano medio verde profundo, cornisa pétrea y primer plano oscuro con acento rojo). | Es key art promocional vertical, no captura lateral de juego. No define anatomía lateral ni vestuario definitivo del guerrero. |
| [04_keyart_warrior_scene.png](../visual_refs/04_keyart_warrior_scene.png) | Variante limpia sin título de `03`, ampliando el estanque oscuro con reflejos rojos abajo y follaje en silueta arriba. | Referencia de encuadre atmosférico, reflejos horizontales en agua y contraste entre belleza natural (cascada y sol) y herida subterránea (*Worldblood*). | Misma limitación que `03`: ilustración conceptual vertical con silueta trasera genérica. |
| [05_simple_pixel_gameplay_reference.png](../visual_refs/05_simple_pixel_gameplay_reference.png) | Composición vertical de 2 capturas laterales de combate contra `"SERAPHIM OF THE FRACTURED"` en mazmorra pétrea con cadenas y braseros azules; arriba versión cálida con espada dorada, abajo versión fría espectral con bolas de fuego; HUD superior izquierdo y barra de jefe inferior. | **Referencia útil de encuadre lateral de combate:** relación de escala héroe vs. jefe, suelo plano legible, separación de arena para esquivar, lectura clara del arma luminosa y ubicación limpia del HUD sin tapar el duelo. | **Conflicto cultural y temático fuerte:** estética gótica europea (serafín alado esquelético, cadenas, caballero europeo). La diferencia entre paneles es casi solo un **recolor cálido/frío**, lo que contradice la transformación dimensional real. |
| [06_metroidvania_mockup_reference.png](../visual_refs/06_metroidvania_mockup_reference.png) | Variación casi idéntica de `05` (mismo `"SERAPHIM OF THE FRACTURED"`, mismo escenario, HUD y encuadre, con mínimas diferencias de detalle). | Refuerza las mismas proporciones laterales de arena y lectura de HUD que `05`. | Duplica los mismos conflictos de `05` (estética europea no canónica y cambio dimensional reducido a paleta). No aporta un ejemplo distinto de plataformas ni exploración lateral. |
| [a_collection_of_six_pixel_art_panels_in_a_3x2_grid.png](../visual_refs/a_collection_of_six_pixel_art_panels_in_a_3x2_grid.png) | Infografía conceptual en 6 bloques sobre mecánica, pilares y combate con jefe orgánico en versión verde/cálida y corrupta/carmesí; incluye texto IA con erratas (*"tre ralidades"*, *"Fusión auténtica de culturas indigenas"*). | Muestra intención de que el jefe cambie de comportamiento y lectura visual al cambiar de realidad; mantiene unidad de hito arquitectónico. | Contradice el canon al hablar de **3 realidades** y al proponer una **"fusión de culturas indígenas"** (prohibida por la Biblia y `AGENTS.md`). Perspectiva trasera no lateral. |
| [a_pixel_art_action_adventure_game_mockup_showcases.png](../visual_refs/a_pixel_art_action_adventure_game_mockup_showcases.png) | Versión pictórica de alta resolución de la misma pelea de `05`/`06` (`"SERAPHIM OF THE FRACTURED"`), mezclando fondo y jefe pintados sin cuadrícula con un héroe pequeño pseudo-pixelado. | Solo confirma la composición de arena y posición del HUD ya vista en `05`. | **Ejemplo exacto de lo que la Biblia rechaza:** mezcla de resoluciones (*mixels*), acabado pictórico suavizado no pixel-art y estética gótica europea ajena al universo de Parallax. |

---

## 4. Principios visuales consolidados

Para evitar ambigüedades entre el prototipo activo y la producción comercial, Antigravity operará bajo los siguientes principios derivados de [docs/ART_BIBLE.md](../ART_BIBLE.md):

1. **Disciplina de escala (sin mezclar perfiles):**
   - **Perfil A (legado / Fase 01 Llegada):** `320 × 180`, tiles `16 × 16`, héroe visible `~24 px` (`24 × 24` en Fase 01). Uso estrictamente provisional (`draft`) para validar lectura sobre el laboratorio existente. No producir arte final en A.
   - **Perfil B (estándar comercial de producción):** `640 × 360` (escala entera 2× a 720p, 3× a 1080p, 4× a 1440p, 6× a 4K), tiles `32 × 32`, héroe visible `48–64 px` (`48 px` de referencia; celdas `80 × 80` para locomoción y `112 × 80` para cortes amplios). Se valida mediante prueba comparativa antes de migrar.
2. **Cuadrícula nativa y lenguaje de píxeles:**
   - Todo asset jugable se construye en su cuadrícula nativa a escala 1×, PNG RGBA, filtrado `nearest`, sin *mixels*, sin interpolación ni reducciones automáticas de ilustraciones IA.
   - Masas de luz y sombra agrupadas en *clusters* deliberados, contorno selectivo en zonas de contacto, paletas de 16–32 colores por familia con cambio de matiz en sombras y sin ruido de píxeles aislados.
3. **Jerarquía de lectura y profundidad:**
   - **Plano jugable (`1.0`):** bordes de suelo inequívocos, alto contraste en héroe y amenazas. Ninguna decoración de fondo puede parecer plataforma transitable.
   - **Capas de fondo vivo (independientes de la cámara):** cielo `0.05`, paisaje lejano `0.15`, siluetas `0.35`, arquitectura/vegetación `0.65`, primer plano `1.2–1.35` (siluetas oscuras despejadas o atenuadas en combate). Al menos un movimiento ambiental significativo por vista representativa (agua, viento, lluvia, hojas, aves, bruma o polvo).
   - **Materiales diferenciados:** piedra en planos angulares con juntas; madera con vetas agrupadas; textiles en bandas/pliegues; agua con reflejos horizontales; *Worldblood* con pulso orgánico y doble contorno cuando representa daño.
4. **Transformación dimensional estructural (nunca solo recolor):**
   - Conservar hitos y coordenadas clave entre variantes para que el jugador reconozca el lugar en un instante.
   - Diferenciar cada realidad por **forma, material, arquitectura, actividad ambiental y sonido**, además de color.
   - Transición visual rápida y no bloqueante (`80–200 ms` candidatos), sincronizada con la confirmación física de `RealityController`.
5. **Identidad constante del Guerrero Elegido:**
   - Tres rasgos permanentes de silueta lateral: **hombro asimétrico**, **faldón móvil** y **arma ceremonial ficticia de hoja corta** legible.
   - Bloquear una **hoja de modelo** (lateral izq./der., frontal de referencia, espalda, paleta y silueta negra) y aprobar un sprite lateral nativo antes de animar clips completos.
   - Pivote constante en el centro entre los pies; la física y `AttackData` gobiernan el daño, mientras la animación representa las fases de preparación, impacto y recuperación.
6. **Legibilidad de combate, HUD y accesibilidad:**
   - HUD diseñado a medida (nunca botones/fuentes por defecto en arte final), anclado fuera del espacio de combate.
   - Iconos de realidad distinguibles por **forma** (propuestas de la Biblia: Manifiesta círculo sólido, Oculta ojo abstracto, Rota rombo partido, Corrompida gota dentada).
   - Toda señal crítica de combate o estado debe leerse con audio apagado y soportar opciones de reducción de destellos, partículas y sacudida de cámara.

---

## 5. Riesgos de estilo y discrepancias a controlar

| Riesgo / Discrepancia | Origen detectado | Mitigación obligatoria |
| --- | --- | --- |
| **1. Deriva gótica europea** | `05`, `06` y `action_adventure` (serafín alado, mazmorra con cadenas, caballero europeo). | Usar esas láminas **solo** para composición de arena y posición de HUD. Diseñar arquitectura, vestuario y criaturas desde la América fantástica y las fichas territoriales de la Biblia (ej. A02: terrazas agrícolas, canales, piedra y estatuas). |
| **2. Cámara trasera en lugar de lateral 2D** | `01`, `02`, `03`, `04` y `3x2_grid` muestran al héroe de espaldas mirando el horizonte. | Traducir la monumentalidad y cascadas a composición **ortográfica lateral** con recorrido horizontal/vertical claro y perfil lateral del guerrero. |
| **3. Reducción de realidades a 3 estados o a recolor** | `02` y `3x2_grid` mencionan "tres realidades"; `05`/`06` aplican casi solo cambio de paleta; `01` incluye `"FUSIÓN ÚNICA"`. | Mantener estrictamente las **4 realidades aprobadas** (Manifiesta, Oculta, Rota, Corrompida) y exigir tabla de cambios geométricos/materiales por variante. |
| **4. Mixels, bloom cegador y artefactos IA** | `action_adventure` mezcla HD pictórico con pixel art; `01`/`02` usan haz blanco cegador y texto IA corrupto. | Aplicar control estricto de cuadrícula nativa (sin *mixels*), evitar pantallas blancas o haces que tapen al héroe, y prohibir texto generado dentro de sprites o fondos. |
| **5. Generalización cultural ("fusión indígena")** | Texto de `3x2_grid` propone *"Fusión auténtica de culturas indigenas"*. | Rechazar esa formulación. Aplicar la regla de `AGENTS.md` y `ART_BIBLE.md`: ficción claramente declarada e investigación documentada por pueblo y contexto cuando exista referencia específica. |
| **6. Convivencia Perfil A vs. Perfil B y rutas de carpetas** | El repositorio activo corre en Perfil A con rutas `assets/`; la Biblia fija Perfil B y el Plan propone `art/`. | En Fase 01 usar Perfil A y `assets/` tal como ordenan [FASE_01.md](../FASE_01.md) y [ASSETS.md](../../ASSETS.md). Documentar la migración a Perfil B y la estructura final antes de la Etapa 04 / Puerta de Calidad. |
| **7. Desfase de cuadrícula en la plataforma derecha de Llegada** | En `room_01_llegada.tscn`, el borde derecho de la brecha está en `x = 184` (desfase de `8 px` respecto a la cuadrícula global de `16 px`) y el terreno tiene `36 px` de alto. | Diseñar `floor_placeholder.png` (`16 × 16`) con repetición horizontal sin costura y cuerpo inferior limpio que soporte anclaje o recorte por plataforma sin alterar la brecha de `40 px` ni desalinear el borde visual respecto al colisionador. |
| **8. Validación visual y rendimiento aún pendientes en motor** | Aunque `godot 4.7.2-stable` ya está verificado en el entorno, el alcance documental de la Etapa 00 excluye la ejecución del motor. | No certificar contraste, encaje de píxeles, escala entera ni 60 FPS hasta ejecutar importación, suite, capturas reales en Godot y mediciones en 1080p en sus respectivas etapas. |

---

## 6. Cuál debe ser la primera escena representativa del juego

En plena concordancia con [docs/contracts/phase_00.md](../contracts/phase_00.md), [docs/ART_BIBLE.md](../ART_BIBLE.md) y [GEMINI.md](../../GEMINI.md), el proyecto separa explícitamente **dos hitos representativos distintos** para no mezclar objetivos de diseño narrativo con la puerta de calidad comercial:

### A. Primera sección representativa jugable (Etapa 04 · Narrativa y sistemas)
- **Ubicación:** **A02 · Umbral de las Terrazas** (`Llegada → Revelación → Custodio`), tres salas conectadas.
- **Función:** validar el bucle central del juego (movimiento, observación de Oculta, tránsito Manifiesta ↔ Oculta, puzle de sello persistente que abre puerta Manifiesta y duelo contra el **Custodio del Tributo** con corte local, ola baja y descarga resonante).
- **Dirección visual local (Ficha A02):** terrazas agrícolas, canales, templo y cámaras de tributo; lluvia y contraluz dorado frente a conductos divinos fríos; paleta propuesta `#6B543A / #A98E58 / #7AC8CA`. En esta sección solo intervienen **Manifiesta** (canal seco) y **Oculta** (plataforma y conductos divinos); Rota y Corrompida se reservan para retornos de campaña.

### B. Primera sala de referencia comercial / Puerta de Calidad v2.0 (Prueba artística posterior)
- **Ubicación y formato:** una sala de prueba artística independiente de la progresión narrativa, ambientada en un tramo de **ruina selvática con puente y cascada** (propuesta operativa de la Biblia, sujeta a validación final de ubicación y enemigo por Diomar), autorada íntegramente en **Perfil B (`640 × 360`, tiles `32 × 32`, héroe `48 px`)**.
- **Función:** servir como **puerta de expansión** antes de industrializar los 32 submapas y 62 encuentros. Debe demostrar en un único encuadre con hitos compartidos:
  1. **Manifiesta:** piedra húmeda, raíces, cascada animada, luz cálida y puente visible.
  2. **Oculta:** conductos y arquitectura del tributo revelados tras la piedra, presencias divinas y paso oculto.
  3. **Rota:** puente fragmentado, vacío y bloques suspendidos claramente diferenciados del fondo.
  4. **Corrompida:** invasión orgánica de *Worldblood*, pulsación y amenaza activa.
- **Entregables de cierre de esta puerta:** héroe aprobado con locomoción/ataque/daño/muerte/cambio, un enemigo regional completo con señales legibles, tileset nativo, capas de fondo vivo (de 5 a 7 cuando aporten profundidad), VFX, audio separado, HUD personalizado (con iconos y cadencias validadas por Diomar) y evidencia a 1080p (capturas con/sin HUD y registro real de rendimiento).

---

## 7. Prioridades de mockup

El trabajo visual debe avanzar en cuatro oleadas ordenadas por dependencia técnica, sin producir arte en masa antes de validar la escala y el modelo maestro:

1. **Prioridad 1 · Validación de lectura en Fase 01 (Perfil A, `draft`):**
   - Mockup de composición a `320 × 180` sobre las coordenadas exactas de `room_01_llegada.tscn`, validando la silueta lateral del guerrero (`24 × 24`) y el suelo modular (`16 × 16`) respecto a la brecha de 40 px y el apoyo `(0, 10)`.
2. **Prioridad 2 · Lectura dimensional y combate temprano (Etapas 02–03):**
   - Comparativa de un mismo cuarto en **Manifiesta** y **Oculta** con hitos alineados, iconos de realidad por forma (sin depender solo del color), VFX corto de transición (`80–200 ms`) y tres señales visuales diferenciadas de ataque (corte local, ola baja, descarga resonante).
3. **Prioridad 3 · Prueba comparativa de escala A vs. B y Modelo Maestro del Guerrero (previo a producción masiva):**
   - Render comparativo de una misma arena en Perfil A (`320 × 180`) y Perfil B (`640 × 360`) con protagonista, enemigo común, jefe y fondo para que Diomar confirme la migración.
   - Propuesta de **tres siluetas** del Guerrero Elegido para selección de Diomar, seguida de la hoja de modelo bloqueada (`48 px` de referencia en Perfil B).
4. **Prioridad 4 · Mockups completos de A02 (Etapa 04) y Sala de Referencia Comercial (4 realidades en Perfil B):**
   - Capturas objetivo (panorama, combate y transición) con capas de fondo separadas, paleta territorial, tileset `32 × 32` completo y HUD propio.

---

## 8. Lista de assets semilla

### Lote A · Semilla inmediata para Fase 01 (Perfil A · provisional `draft`)

Rutas y contratos fijados por [docs/FASE_01.md](../FASE_01.md) y [ASSETS.md](../../ASSETS.md):

| `asset_id` sugerido | Tipo | Ruta obligatoria | Especificación | `art_profile` | Estado objetivo |
| --- | --- | --- | --- | --- | --- |
| `a02_player_placeholder_a` | Sprite estático (pose lateral derecha) | `assets/sprites/player/player_placeholder.png` | PNG RGBA `24 × 24`, fondo transparente, píxel nativo 1×, pivote centrado entre los pies alineable a `(0, 10)` local. | `A` | `draft` |
| `a02_floor_placeholder_a` | Tile de suelo modular | `assets/tilesets/floor_placeholder.png` | PNG RGBA `16 × 16`, borde superior inequívoco para `y = 144`, repetición horizontal sin costura y cuerpo inferior apto para anclaje/recorte por plataforma (`x = 184`, altura `36 px`) manteniendo legible la brecha de 40 px. | `A` | `draft` |
| `a02_llegada_preview_a` | Captura/composición de referencia | `docs/art/previews/phase_01_llegada_preview.png` *(propuesta)* | Vista previa a `320 × 180` (y copia 3× sin suavizado si ayuda a revisión) mostrando guerrero + suelo sobre el encuadre de Llegada, acompañada de manifiestos JSON. | `A` | `concept_only` / `draft` |

### Lote B · Semilla de producción comercial (Perfil B · Etapa 04 y Puerta de Calidad)

Se iniciará únicamente tras validar la Fase 01 y aprobar la migración/escala con Diomar. Rutas finales sujetas a consolidación entre `assets/` y `art/` junto con Codex:

| `asset_id` semilla | Categoría | Especificación base (Perfil B) | Uso principal | Estado inicial |
| --- | --- | --- | --- | --- |
| `hero_model_sheet_v1` | Hoja de modelo | Vistas lateral izq./der., frontal, espalda, paleta con rampas y silueta negra (`48 px` altura visible de referencia). | Bloqueo de identidad del Guerrero Elegido antes de animar. | `concept_only` → `approved` |
| `hero_locomotion_core_b` | Spritesheets | Celdas `80 × 80`, pivote centro-pies: `idle` (6f/8fps), `run` (8f/12fps), `jump_start` (3f/15fps), `jump_up` (3f/10fps), `fall` (4f/10fps), `land` (4f/16fps). | Locomoción comercial en Perfil B. | `draft` |
| `hero_combat_parallax_b` | Spritesheets | Celdas `112 × 80` (ataque) / `80 × 80` (resto), mismo pivote: `attack_01` (8f/16fps), `hurt` (4f/12fps), `death` (12f/12fps), `shift` (6f/20fps), `observe` (6f/10fps). | Combate y cambio dimensional sincronizados con `AttackData`. | `draft` |
| `a02_tileset_terrazas_b` | Tileset modular | `32 × 32` nativo: interiores, bordes superiores/laterales, esquinas externas/internas, plataformas, variantes manuales y piezas de canal/templo (Manifiesta y Oculta). | Sección representativa A02 y base de entorno. | `draft` |
| `a02_bg_layers_manifesta_oculta_b` | Fondos multicapa | 5–6 capas separadas (`0.05`, `0.15`, `0.35`, `0.65`, `1.25`) con anclaje, horizonte y bucles de lluvia/agua/luz independientes de cámara. | Profundidad y contraste de Umbral de las Terrazas. | `draft` |
| `ref_room_4realities_pack_b` | Paquete de referencia | Comparativa de un mismo encuadre (`640 × 360`) en Manifiesta, Oculta, Rota y Corrompida con hitos compartidos (puente + cascada) y capas separadas. | Puerta de Calidad v2.0 antes de escalar el atlas. | `draft` |
| `a02_boss_custodio_tributo_b` | Enemigo / Jefe | Hoja de encuentro a escala del héroe + clips separados: reposo, locomoción, preparación/impacto/recuperación de **corte local**, **ola baja** y **descarga resonante**, daño y muerte. | Cierre jugable de Etapa 04 (Sala 3 · Custodio). | `draft` |
| `ui_hud_core_b` | Interfaz HUD | Barra de vida, indicadores de realidad con **4 iconos por forma** (círculo, ojo, rombo partido, gota dentada), barra de jefe y avisos legibles a 1080p. | Reemplazo total de etiquetas por defecto de Godot. | `draft` |
| `vfx_parallax_combat_b` | Efectos visuales | Arco de corte, impacto breve, doble contorno resonante, eco de cambio dimensional (`80–200 ms`) y aviso de rechazo por colisión, con variante de intensidad reducida. | Legibilidad de combate sin audio y accesibilidad. | `draft` |

---

## 9. Registro de cierre de Etapa 00 y plan inmediato para Fase 01

### Entendimiento compartido (Antigravity ↔ Codex)
- Ambos agentes coinciden en el canon, el inventario real del repositorio (laboratorio `Llegada` en Perfil A sin sistemas de Parallax, combate ni guardado en el árbol activo, con desfase de `8 px` en el borde `x = 184` respecto a la cuadrícula de `16 px`), la separación de contratos entre física y presentación, y la distinción entre la sección narrativa de Etapa 04 (`A02 · Umbral de las Terrazas`) y la futura sala de referencia artística con 4 realidades en Perfil B.
- Ambos agentes registraron las mismas discrepancias clave en `docs/visual_refs/` (rejillas de 6 paneles llamadas 2×2, menciones a 3 realidades, estética europea de `"SERAPHIM OF THE FRACTURED"` y ausencia de validación de juego ejecutada durante la Etapa 00).
- Las propuestas de la Biblia sobre número de capas (5–7 cuando aporten profundidad), cadencias de animación, iconos de realidad, ubicación y enemigo de la sala comercial quedan sujetas a validación práctica y aprobación de Diomar.

### Bloqueos y pendientes de Etapa 00
1. **Aprobación del director:** falta la revisión cruzada final y la aprobación explícita de Diomar Alexis Arias Albarracín para declarar cerrada la Etapa 00.
2. **Validación en motor pendiente (sin bloqueo de binario):** Codex confirmó `godot 4.7.2-stable` en el entorno, resolviendo el bloqueo previo de localización; la importación, la suite, las pruebas con teclado y mando físico, las capturas y el perfilado quedan para la Fase 01 y posteriores.
3. **Procedencia y licencias:** cualquier entrega visual futura deberá registrar su origen y licencia reales en el `manifest` (nunca inventarlos).

### Plan inmediato de Antigravity para la Fase 01
1. Producir `assets/sprites/player/player_placeholder.png` (`24 × 24` RGBA, pose lateral derecha, silueta legible del guerrero provisional con apoyo centrado en los pies, Perfil A, estado `draft`).
2. Producir `assets/tilesets/floor_placeholder.png` (`16 × 16` RGBA, borde superior nítido, repetición horizontal sin costura y tolerancia a anclaje/recorte por plataforma para cubrir `y = 144..180` y `x = 184..320`, Perfil A, estado `draft`).
3. Entregar una vista previa a `320 × 180` demostrando la lectura del personaje, el suelo y la brecha de 40 px, junto con las dos fichas de `manifest` completas para que Codex las integre en `room_01_llegada.tscn` y `player.tscn` y ejecute las pruebas reales en Godot con teclado y mando físico.
