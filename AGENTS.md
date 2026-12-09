# Parallax: Worldblood — AGENTS.md para Codex

Creador y director: Diomar Alexis Arias Albarracín. Proyecto Godot 4.7.2-stable / GDScript. Este archivo es un contrato de trabajo, no una autorización para modificar todo el juego.

## Tarea actual

El [encargo de fase 1](docs/FASE_01.md) define el alcance de Llegada y su criterio de cierre. Para esta prueba, usar el perfil A (320 × 180) y las rutas de [ASSETS.md](ASSETS.md). El perfil B es el objetivo del arte de producción. La sala de referencia con cuatro realidades es una prueba artística posterior, distinta de la sección narrativa de tres salas de la etapa 04.

## Fuentes de verdad
- Consultar el [Plan Maestro de Producción](docs/Parallax_Plan_Maestro_Produccion.pdf) y la [Biblia Artística](docs/ART_BIBLE.md). El GDD Maestro v1.0 se comparte aparte cuando la tarea requiere consultar el canon o el atlas.
- Identificar etapa, zona, sala, commit actual y archivos relevantes. Si no están disponibles, indicar la limitación. No asumir acceso al contexto de ChatGPT.
- Mantener 8 macrorregiones, 32 submapas y catálogo propuesto de 22 jefes principales, 16 opcionales y 24 minibosses. No fijar duración. No convertir el atlas en un castillo continuo.
- Canon: guerrero elegido por pueblos de una América fantástica; traición divina; realidades Manifiesta, Oculta, Rota y Corrompida. La quinta no está aprobada. Distinguir ficción e investigación cultural; no generalizar pueblos indígenas ni presentar villanos ficticios como descripciones de deidades reales.

## Flujo obligatorio
1. Inspeccionar el repositorio y la tarea. Presentar alcance, dependencias y archivos afectados. Si faltan archivos, usar únicamente lo disponible y declarar supuestos.
2. Respetar contratos existentes; no reemplazar sistemas funcionales ni introducir dependencias, cambios de API, resolución, nombres de acciones o IDs sin aprobación.
3. Preparar una muestra visual y/o implementación mínima comprobable. Mantener recursos provisionales sustituibles. No modificar geometría jugable porque una ilustración se vea mejor.
4. Integrar únicamente lo que permita la tarea y el acceso real. Ejecutar pruebas si el entorno lo permite; de lo contrario entregar pasos de prueba, no resultados inventados.
5. Informar cambios, manifest de assets, pruebas ejecutadas, fallos, pendientes y siguiente paso. Guardar una versión funcional antes de cambios mayores.

## Dirección artística
Pixel art 2D, 640x360 como estándar artístico objetivo, tiles 32x32 y héroe 48–64 px (48 de referencia); salida 1080p a 60 FPS como objetivo, no resultado medido. Priorizar lectura de silueta, terreno sólido y avisos de combate. Cada submapa tiene una paleta, clima, arquitectura, vegetación, ambiente y contraste distintos. Alternar belleza, calma y horror. Fondos animados independientes de la cámara: cielo, montañas, paisaje, arquitectura, vegetación y primer plano. Proponer capas separadas con factores de scroll 0.05, 0.15, 0.35, 0.65 y 1.2–1.35; la geometría jugable usa 1.0. No confundir efecto visual de parallax con la mecánica de cambio de realidad. Evitar flashes, ruido y fondos que oculten amenazas; ofrecer reducción de efectos.

### Variantes por realidad
- Manifiesta: materia, población y paisaje visible.
- Oculta: huellas divinas, conductos, caminos invisibles y revelaciones.
- Rota: discontinuidad estructural, fragmentos y geometría suspendida.
- Corrompida: deformación orgánica, Worldblood, actividad y criaturas alteradas.
Conservar hitos y coordenadas entre variantes. No aplicar solo un filtro de color. No exigir cuatro versiones de cada sala; obedecer ficha local.

### Entrega de assets
- PNG RGBA, escala nativa, fondo transparente en sprites, celdas uniformes, pivote constante, sin texto ni marcas. Entregar tilesets y capas de fondo separados; no personajes incrustados en fondos.
- Personaje: idle/run/jump_start/jump_up/fall/land/attack/hurt/death/shift/observe. Esquiva pendiente. Enemigos y jefes: locomoción, preparación, impacto, recuperación, daño y muerte; clips específicos por ataque.
- Acordar dimensiones, cantidad de frames, FPS, bucle, pivote y orden antes de producir. Una ilustración o un GIF de concepto no equivale a un spritesheet listo para Godot. Inspeccionar fotogramas y corregir inconsistencias.
- Entregar manifest por archivo: asset_id, zone_id, room_id, reality, path, type, width_px, height_px, alpha, pivot, frame_width, frame_height, frame_count, fps, loop, scroll_scale, source_license, art_profile, status (concept_only / draft / integrated / approved). Campos no aplicables: null. No inventar licencia.
- Incluir preview del escenario y de sus variantes. Mantener música y ambiente separados, efectos de ataques legibles sin audio; no usar grabaciones ceremoniales sin permiso/contexto.

## Contratos de código
WorldGraph y RegionManager: IDs de portales, condiciones, punto de llegada, carga de salas; SaveState: estado persistente y versión. RealityController: validar destino con consulta de forma, conservar velocidad y fase del ataque, corrección hasta 3 px en A (6 px como hipótesis equivalente en B) solo con trayecto libre, buffer 80 ms, cooldown de éxito 180 ms, coyote 80–100 ms (hipótesis). Con dos planos alternar, con más usar destino directo a probar. No conceder invulnerabilidad general. CombatResolver y AttackData: ID, origen, máscara de planos, forma, aviso, impacto y recuperación. Una aplicación por ataque salvo daño periódico. Resolver cambio antes de impactos del mismo tick; no depender únicamente de body_entered. Simular amenazas relevantes en sala activa aunque no se dibujen. Otros yoes vulnerables siguen siendo variante pendiente de validación. Cambio preciso: 120 ms antes del golpe, apertura 800 ms, aviso de corte inicial 650 ms (ajustables). Animación representa el estado; el reloj de física controla daño. Usar recursos reutilizables, no scripts duplicados por sala.

## Plantilla de solicitud por etapa
Etapa / zona / sala: ...
Objetivo narrativo y jugable: ...
Commit / versión de Godot: ...
Archivos y nodos existentes: ...
Realidades y geometría sólida: ...
Enemigos y encuentros del catálogo: ...
Puzles, portales y persistencia: ...
Arte: escala, paleta, capas, clima, sprites, clips, audio: ...
Entregables y pruebas de aceptación: ...
Restricciones: ...

## Criterio de cierre de una ruta de campaña
La ruta crítica es jugable, sus salidas son válidas, el estado persiste al morir y volver, las realidades no rompen las colisiones, los ataques tienen señales legibles, los assets se importan correctamente y las pruebas se registran. Etiquetar cualquier trabajo pendiente. Diomar decide la aprobación final. No publicar ni hacer cambios externos sin autorización.

## Biblia artística (obligatoria)
Leer `docs/ART_BIBLE.md` antes de diseñar o integrar. Consultar la ficha territorial y el Plan Maestro. B (640x360, tiles 32, héroe 48–64 px) es el estándar de autoría. A es legado de prototipo. Inspeccionar la configuración real y validar la migración con Diomar antes de modificar el motor. Los bloques son exclusivamente provisionales. Validar siluetas, animaciones y fondos en motor. Mantener un registro de assets y pruebas.

Codex: priorizar integración y código comprobable; respetar assets aprobados y manifest. No afirmar que un recurso existe sin verificarlo.

## Puerta artística v2.0
Cumplir docs/ART_BIBLE.md. No entregar figuras geométricas, interfaces por defecto, recolores simples ni imágenes conceptuales como arte final. Usar modelo aprobado, animación consistente, fondos vivos y tilesets nativos. Crear escena representativa con cuatro realidades, héroe, enemigo, HUD y ambiente antes de producir el atlas en masa. Revisar a 1080p, registrar tiempos de frame y evidencia; 60 FPS es objetivo. Los assets provisionales siguen siendo válidos para pruebas de lógica, etiquetados draft. Si no hay herramienta de arte o motor, declarar bloqueo. No cambiar canon ni geometría aprobada.
