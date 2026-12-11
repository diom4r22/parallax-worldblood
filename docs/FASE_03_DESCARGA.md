# Fase 3 · Descarga resonante del Custodio

Abrir [room_03_custodio_descarga.tscn](../scenes/rooms/room_03_custodio_descarga.tscn) con **F6**. Esta variante repite la descarga para ensayar la salida lateral. El corte y la ola conservan sus escenas de prueba.

| Parámetro | Valor en el laboratorio |
| --- | --- |
| Encuadre y apoyos | Perfil A, **320 × 180**. Piso en **y = 144**, guerrero en **(96, 144)** y Custodio en **(176, 144)**. |
| Zona fija | **64 × 144 px**, con esquina superior izquierda en **(64, 0)**. Límites horizontales en **x = 64** y **x = 128**. Todo el arco del salto queda dentro de la altura de la zona. |
| Aviso | **700 ms**. Los dos límites se marcan antes del impacto. |
| Impacto | **150 ms**. Afecta a **Manifiesta y Oculta**, con un punto de daño máximo por descarga. |
| Respuesta | Salir corriendo por cualquiera de los lados. La descarga no abre el núcleo. |

La suite comprobó que un jugador en la posición inicial puede salir por ambos lados tras esperar 200 ms desde el aviso. Quedarse dentro tras saltar y cambiar a Oculta sigue causando daño. Cambiar de plano después de recibir el golpe no lo duplica. Estas son pruebas con entrada simulada. Falta evaluar el ritmo y la lectura con jugadores.

## Encargo visual para Gemini

Preparar **una tira conceptual a 320 × 180**, con el mismo encuadre en color y grises. Mostrar tres momentos: aviso con ambos límites y las salidas laterales despejadas, personaje saliendo de la zona y descarga activa en ambos planos. En la viñeta de impacto se pueden mostrar los dos puntos de vista lado a lado.

- En el aviso, delimitar la franja con bordes discontinuos y marcas que apunten hacia las salidas. Mostrar los iconos de Manifiesta y Oculta juntos como propuesta. Mantenerlos fuera del cuerpo del guerrero.
- En el impacto, mostrar relleno dentro de la misma franja y bordes continuos. Conservar la silueta del guerrero y de las dos salidas, con contraste por forma y valor.
- Entregar como `concept_only` en `assets/previews/`, con manifiesto, perfil A y procedencia. En grises y sin texto ni audio, la prueba debe comunicar **«sal por un lado»**. En ambos planos debe leerse como un impacto activo, con la misma extensión.

Para repetir la validación en Godot 4.7.2:

```sh
godot --headless --path . --editor --import
godot --headless --path . --script res://tests/verify_custodio_descarga.gd
```
