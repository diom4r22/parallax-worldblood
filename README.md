# Parallax: Worldblood

Metroidvania 2D de acción y exploración en una América fantástica. Un guerrero elegido por los pueblos descubre la traición de los dioses al observar la realidad oculta. Cambiar de realidad transforma las rutas y las amenazas de un mismo lugar.

**Motor:** Godot 4.7.2-stable · GDScript  
**Diseño de referencia:** GDD Maestro v1.0, compartido como PDF. Para esta etapa, consultar las páginas 52–53 y 56–57.

## Estado del prototipo

La rama `main` contiene **Sala 01 — Llegada**, una prueba de movimiento, salto y cambio de realidad con geometría provisional. El código y la interfaz aún usan **Tierra ↔ Agua**, los nombres de la versión inicial. El GDD v1.0 describe la primera prueba con **manifiesta ↔ oculta**. Usar los nombres del código al diagnosticar el prototipo actual y los del GDD al describir el diseño nuevo.

- El cambio conserva el impulso, comprueba la colisión en destino y corrige roces de hasta 3 px. Usa un buffer de 80 ms y una cadencia de 180 ms.
- La sala permite cruzar la brecha, detectar la llegada y reaparecer después de una caída. El corte básico tiene fases y un efecto visual provisional.
- La suite automatizada cubre movimiento, cambio en el aire, bloqueo por sólidos, corrección de borde, margen de salto y reaparición. El recorrido completo con jugadores nuevos y el mando físico siguen pendientes de validación.

## Próximas pruebas

1. **Llegada.** Probar el cruce actual desde el inicio y observar si una persona nueva reconoce qué plataforma puede pisar y entiende el aviso si cae.
2. **Revelación.** Probar la observación de la realidad oculta antes de enseñar el cambio. Construir con bloques el cauce, el sello recogido en oculta y el portón que se abre en manifiesta.
3. **Custodio.** Probar primero el corte local y la apertura por cambio preciso en una arena de bloques. Añadir después la ola baja y la descarga resonante.

El atlas de campaña, las realidades rota y corrompida y los encuentros adicionales pertenecen al diseño de campaña. Para esta etapa, la unidad de trabajo es una mejora que se pueda verificar en las tres salas del prototipo.

## Cómo trabajamos con Codex y Gemini

| Responsable | Trabajo |
| --- | --- |
| **Diomar** | Decide el alcance de cada prueba y revisa cómo se juega y cómo se lee. |
| **Codex** | Implementa la lógica, las escenas de Godot y las colisiones. Integra los recursos entregados y ejecuta las pruebas. |
| **Gemini** | Produce arte y audio en `assets/` y registra cada entrega en [ASSETS.md](ASSETS.md). Usa esa guía para las rutas, los formatos y las dimensiones. Deja la conexión de recursos en escenas y la configuración de colisiones a Codex. |

Al empezar una tarea, lee este README y revisa la escena o el recurso afectado. En cada entrega, registra qué cambió, dónde se prueba y qué queda por validar. Si un asset necesita otro tamaño, atlas, pivote o convención visual, describe el cambio en [ASSETS.md](ASSETS.md) para que Codex lo integre. El catálogo de esa guía incluye nombres y paletas provisionales del prototipo actual.

## Ejecutar y validar

Abre [project.godot](project.godot) en Godot 4.7.2 y pulsa **F6** desde [Sala 01](scenes/rooms/room_01_llegada.tscn) o **F5** para ejecutar el proyecto.

| Acción | Teclado | Mando |
| --- | --- | --- |
| Moverse | `A` / `D` o `←` / `→` | Cruceta / Stick izquierdo |
| Saltar | `Espacio` | `A` |
| Atacar (corte) | `J` | `X` |
| Cambiar de plano (Tierra ↔ Agua) | `L` | `LB` |
| Reiniciar sala | `R` | `Select` / `Back` |

Desde la raíz del repositorio, usa el ejecutable de Godot disponible en tu equipo. En una copia nueva, importa el proyecto antes de ejecutar la suite.

```sh
godot --headless --path . --editor --import
godot --headless --path . --script res://tests/verify_prototype.gd
```

## Estructura

- [`scenes/`](scenes/) contiene las escenas del jugador, el HUD y la Sala 01.
- [`scripts/`](scripts/) contiene la lógica del jugador, el cambio de realidad, la sala y el HUD.
- [`resources/tilesets/`](resources/tilesets/) contiene recursos de terreno con capas físicas separadas.
- [`assets/`](assets/) contiene los recursos visuales y sonoros.
- [`tests/verify_prototype.gd`](tests/verify_prototype.gd) contiene la suite del prototipo.
