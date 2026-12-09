# Fase 2 · Núcleo Parallax

La primera prueba vive en [Revelación](../scenes/rooms/room_02_revelacion.tscn). Desde el editor de Godot, abre esa escena y pulsa **F6**. **F5** sigue abriendo el laboratorio de Llegada.

1. Pulsa **R** si la sala recuperó Oculta de una sesión anterior. Mantén **E** o **RB** para observar Oculta desde Manifiesta. Aparecen los contornos del puente y del pilar. El hueco sigue abierto.
2. Pulsa **L** o **LB** para cambiar de realidad. En Oculta, el puente y el pilar se rellenan y se vuelven sólidos. Camina por el puente.
3. Reinicia con **R** o **Select/Back**. En Manifiesta, camina hasta la posición del pilar a la izquierda e intenta cambiar. El sólido bloquea el tránsito. Prueba también el cambio en el aire.

El cambio conserva el impulso. La cadencia de 180 ms empieza al aceptar un cambio. La solicitud se puede guardar hasta 80 ms y un roce se puede corregir hasta 3 px si el destino y el recorrido en origen están libres.

## Persistencia del laboratorio

Cada cambio aceptado escribe la última realidad en `user://revelacion.cfg`. Al reabrir Revelación, el jugador aparece en el punto seguro de inicio, con la realidad guardada y sus colisiones. **R** y una caída devuelven a Manifiesta y guardan ese estado. La observación, el búfer y la cadencia son temporales. Un guardado ausente o incompatible inicia en Manifiesta.

## Encargo visual para Gemini

Preparar una comparativa de Revelación en el perfil A, con el mismo encuadre a 320 × 180 y tres lecturas: Manifiesta, observación desde Manifiesta y tránsito confirmado a Oculta. Mantener el piso en y=144, el puente en x=144–184 y el pilar en x=28–44. La muestra debe distinguir por forma o relleno qué superficie es transitable. La escena incorpora los cuatro sprites provisionales de la entrega `06c4898`. Los sprites de observación y los sólidos comparten anclajes y siguen el estado de realidad.

## Validación

```sh
godot --headless --path . --editor --import
godot --headless --path . --script res://tests/verify_prototype.gd
godot --headless --path . --script res://tests/verify_revelacion.gd
godot --headless --path . --script res://tests/verify_revelacion_save.gd
```

En `e64c2a5`, Godot 4.7.2-stable pasó 9/9 comprobaciones de Llegada y 8/8 de Revelación. Codex comprobó con entradas simuladas el búfer de cambio, la pérdida de apoyo al volver a Manifiesta sobre el puente y la cancelación de un cambio pendiente al reiniciar.

Diomar confirmó que realizó la prueba manual, incluida la de mando físico, y compartió dos capturas en Godot que muestran la observación desde Manifiesta y el terreno sólido en Oculta.

La suite de persistencia carga una copia de guardado de prueba y comprueba el regreso a la sala, el reinicio, la caída y una versión de archivo incompatible. Queda la comprobación de daño duplicado cuando exista combate.
