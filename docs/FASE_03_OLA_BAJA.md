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
