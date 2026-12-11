# Parallax: Worldblood

Metroidvania 2D de acción y exploración en una América fantástica. Un guerrero elegido por los pueblos descubre la traición de los dioses al observar la realidad oculta.

**Estado actual · Fase 1 — Base del proyecto**
Godot 4.7.2-stable · GDScript · Lienzo lógico de 320 × 180.

El proyecto abre **Llegada**, una sala de laboratorio para caminar, saltar, aterrizar, caer y reiniciar. El personaje y el suelo se dibujan con formas de Godot. El cambio de realidad y el combate corresponden a etapas posteriores del [Plan Maestro de Producción](docs/Parallax_Plan_Maestro_Produccion.pdf). La fase 1 está en la página 7.

El [encargo de fase 1](docs/FASE_01.md) reúne la entrega de Gemini y las pruebas de cierre. La [Biblia Artística v2.0](docs/ART_BIBLE.md) describe el objetivo de producción. [AGENTS.md](AGENTS.md) y [GEMINI.md](GEMINI.md) aplican esas referencias al trabajo del repositorio.

## Jugar y validar

Abre [project.godot](project.godot) en Godot y pulsa **F5**.

| Acción | Teclado | Mando |
| --- | --- | --- |
| Moverse | A/D o flechas | Stick izquierdo o cruceta |
| Saltar | Espacio | A |
| Reiniciar | R | Select/Back |

Prueba un salto, déjate caer por la brecha y comprueba que vuelves al inicio. La suite verifica la lógica del recorrido con entradas simuladas. La comprobación con mando físico queda pendiente.

```sh
godot --headless --path . --editor --import
godot --headless --path . --script res://tests/verify_prototype.gd
```

## Fase 2 en pruebas

La escena de [Revelación](docs/FASE_02.md) permite observar y atravesar Oculta. Ábrela con **F6** para probarla.

## Reparto de trabajo

- **Diomar** decide el alcance y revisa la experiencia.
- **Codex** implementa el código y las escenas, integra los recursos y ejecuta las pruebas.
- **Gemini** prepara los recursos visuales de la fase en curso según [ASSETS.md](ASSETS.md).

## Recorrido de etapa 04

En esta rama, **F5** inicia la prueba [Llegada → Revelación → Custodio](docs/FASE_04_UMBRAL.md). Las escenas de laboratorio siguen disponibles con **F6**.
