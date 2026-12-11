# Fase 3 · Encargo visual de la ola baja

**Escena de referencia:** [arena del Custodio](../scenes/rooms/room_03_custodio.tscn), perfil A, 320 × 180. El guerrero parte con los pies en (96, 144) y el Custodio apoya en (176, 144). Mantener el encuadre del corte para comparar ambos ataques.

**Objetivo de lectura:** que el jugador vea un peligro que avanza pegado al suelo y entienda que puede saltarlo. La pose del Custodio baja hacia el piso y el frente de la ola se desplaza de derecha a izquierda.

| Elemento | Valor provisional para el boceto |
| --- | --- |
| Aviso | **550 ms**. El Custodio baja la postura y marca el punto de salida junto al suelo. |
| Volumen de la ola | **16 × 8 px**. El borde superior está en **y = 136** y la base en **y = 144**. Dejar despejada la zona superior. |
| Salida | Esquina superior izquierda en **(160, 136)**. El borde derecho nace junto al apoyo del Custodio. |
| Velocidad y recorrido | **156 px/s hacia la izquierda**, desde x = 160 hasta que el borde derecho sale por x = 0. La primera arista peligrosa es la izquierda. |
| Plano y respuesta | **Ataque local de Oculta** para esta prueba. Mostrar el ojo como origen. En Manifiesta se ve un eco discontinuo. Cambiar a Manifiesta evita el daño local y la ola carece de bonificación de cambio preciso. La respuesta a enseñar es saltar. |

Con el salto actual, los pies superan y = 136 aproximadamente entre los pasos 3 y 37 a 60 Hz. La ola tarda unos 180 ms en pasar de un lado al otro del colisionador de un guerrero quieto. La comparación usa los parámetros actuales de movimiento. Godot determinará la ventana efectiva al integrar el ataque.

## Entrega para Gemini

- Preparar una tira **en color y en grises** con el mismo encuadre: aviso junto al suelo, ola al salir, guerrero saltando por encima y eco visto desde Manifiesta. Para mostrar el recorrido, usar el frente en **x = 160, 112 y 72** en las poses de avance.
- Dar a la ola una cresta baja y una dirección legible por silueta. El eco conserva la trayectoria con contorno hueco e icono del plano de origen.
- Entregar la tira como `concept_only` en `assets/previews/` con [manifiesto](asset_manifest.example.json), `art_profile: A`, dimensiones y procedencia. La evaluación consiste en identificar **qué se acerca, por dónde pasa y hacia dónde esquivarlo** sin rótulos ni audio.

Referencias: [primer corte](FASE_03_COMBATE.md) y [GDD Maestro, p. 52](Parallax_Worldblood_GDD_Maestro_v1.0.pdf).

## Aprobación y calibración en Godot

Diomar aprobó la lectura de la tira de [`4e81093`](../assets/previews/fase03_custodio_ola_baja_tira_comparativa.png), con la cresta bajo el guerrero cerca de x = 92. El arte sigue siendo provisional.

Abrir [room_03_custodio_ola.tscn](../scenes/rooms/room_03_custodio_ola.tscn) con **F6** para repetir la ola en el laboratorio de la arena del Custodio. Esta variante empieza en Oculta. **Espacio/A** salta, **L/LB** cambia el plano y **R/Select** reinicia la prueba. La escena original conserva el ejercicio del primer corte.

- Godot confirmó un aviso de **33 pasos a 60 Hz (550 ms)** y **68 pasos de recorrido** a 156 px/s hasta salir de pantalla.
- Desde x = 96, el salto evitó la ola en Oculta al pulsar con el frente cerca de **x = 128** y **x = 112**. Son dos puntos comprobados, con el guerrero quieto en horizontal.
- En Oculta, quedarse en el suelo causa **un punto de daño por ola**. En Manifiesta, el eco cruza sin causar daño ni abrir el núcleo.

## Sprites de juego para Gemini

Entregar cuatro PNG RGBA a escala nativa, perfil A, con su manifiesto y estado `draft`. Usar las coordenadas de esta prueba y mantener el espacio por encima de la cresta despejado.

| Entrega | Ruta | Celda y pivote | Anclaje en Godot |
| --- | --- | --- | --- |
| Pose baja del Custodio | `assets/sprites/bosses/custodio/custodio_wave_warning.png` | **48 × 48**, inferior central **(24, 48)** | Base fija **(176, 144)**. |
| Aviso en el suelo | `assets/vfx/custodio/custodio_wave_warning_ground.png` | **16 × 8**, superior izquierda **(0, 0)** | Fijo en **(160, 136)** durante el aviso. |
| Ola sólida | `assets/vfx/custodio/custodio_wave_solid.png` | **16 × 8**, superior izquierda **(0, 0)** | Nace en **(160, 136)** y se desplaza con el frente. Mantener el filo izquierdo reconocible. |
| Eco hueco | `assets/vfx/custodio/custodio_wave_echo.png` | **16 × 8**, superior izquierda **(0, 0)** | Comparte el anclaje móvil de la ola sólida. Mantener el centro transparente y el contorno discontinuo. |

El aviso del punto de salida es independiente de la ola en movimiento. El icono de origen puede ir en la interfaz, fuera de la celda de la cresta.

```sh
godot --headless --path . --editor --import
godot --headless --path . --script res://tests/verify_custodio_ola.gd
```

La entrega `ad2ba3c` quedó integrada en la variante de la arena. La pose baja y el aviso fijo se muestran durante la carga. Al salir, la cresta sólida o el eco siguen el mismo rectángulo de colisión a lo largo del recorrido. Los PNG conservan las medidas del laboratorio.


## Resultado manual

Diomar probó la ola con teclado en `47f87a6` y confirmó que la postura y el aviso se leen bien y que el ritmo permite saltarla. La entrega visual provisional queda cerrada. Se reportaron 70/70 comprobaciones automatizadas en Godot 4.7.2. La prueba con mando físico sigue pendiente.
