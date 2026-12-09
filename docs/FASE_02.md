# Fase 2 · Núcleo Parallax

La primera prueba vive en [Revelación](../scenes/rooms/room_02_revelacion.tscn). Desde el editor de Godot, abre esa escena y pulsa **F6**. **F5** sigue abriendo el laboratorio de Llegada.

1. Mantén **E** o **RB** para observar Oculta desde Manifiesta. Aparecen los contornos del puente y del pilar. El hueco sigue abierto.
2. Pulsa **L** o **LB** para cambiar de realidad. En Oculta, el puente y el pilar se rellenan y se vuelven sólidos. Camina por el puente.
3. Reinicia con **R** o **Select/Back**. En Manifiesta, camina hasta la posición del pilar a la izquierda e intenta cambiar. El sólido bloquea el tránsito. Prueba también el cambio en el aire.

El cambio conserva el impulso. La cadencia de 180 ms empieza al aceptar un cambio. La solicitud se puede guardar hasta 80 ms y un roce se puede corregir hasta 3 px si el destino y el recorrido en origen están libres.

## Encargo visual para Gemini

Preparar una comparativa de Revelación en el perfil A, con el mismo encuadre a 320 × 180 y tres lecturas: Manifiesta, observación desde Manifiesta y tránsito confirmado a Oculta. Mantener el piso en y=144, el puente en x=144–184 y el pilar en x=28–44. La muestra debe distinguir por forma o relleno qué superficie es transitable. La escena incorpora los cuatro sprites provisionales de la entrega `06c4898`. Los sprites de observación y los sólidos comparten anclajes y siguen el estado de realidad. La prueba manual de lectura en movimiento está pendiente.

## Validación

```sh
godot --headless --path . --editor --import
godot --headless --path . --script res://tests/verify_prototype.gd
godot --headless --path . --script res://tests/verify_revelacion.gd
```

Esta primera prueba cubre observación, tránsito y colisión. Quedan pendientes la prueba manual con mando y el resto del alcance de fase 2, incluida la persistencia de estado y la comprobación de daño duplicado cuando exista combate.
