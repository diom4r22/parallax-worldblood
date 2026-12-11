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

## Visto bueno de Diomar

Diomar aprobó la lectura de la [tira conceptual de `4d097f8`](../assets/previews/fase03_custodio_descarga_tira_comparativa.png). El visto bueno cubre las salidas laterales y la lectura del impacto en ambos planos. La paleta y el acabado siguen siendo provisionales. Queda la prueba manual de visibilidad y ritmo en la arena.

## Sprites provisionales para Gemini

Entregar PNG RGBA a escala nativa, perfil A, con manifiesto por archivo y estado `draft`.

| Recurso | Ruta | Celda y pivote | Anclaje y uso |
| --- | --- | --- | --- |
| Pose de canalización | `assets/sprites/bosses/custodio/custodio_discharge_warning.png` | **48 × 48**, inferior central **(24, 48)** | Base en **(176, 144)** durante los 700 ms del aviso. |
| Franja de aviso | `assets/vfx/custodio/custodio_discharge_warning_zone.png` | **64 × 144**, superior izquierda **(0, 0)** | Fija en **(64, 0)** con bordes discontinuos y centro transparente. |
| Columna activa | `assets/vfx/custodio/custodio_discharge_impact.png` | **64 × 144**, superior izquierda **(0, 0)** | Fija en **(64, 0)** durante los 150 ms del impacto. Una textura compartida por ambos planos. |
| Señal de ambos planos | `assets/vfx/custodio/custodio_discharge_planes.png` | **32 × 14**, superior izquierda **(0, 0)** | Propuesta de posición **(80, 10)**, centrada sobre la franja. Círculo y ojo en la misma placa. |

Mantener los bordes continuos del impacto y atenuar el relleno central para que se vea al guerrero si recibe el golpe dentro de la zona. Codex añadirá los cheurones fuera de la franja durante el aviso. La zona de daño queda en el código de la arena.

## Integración en Godot

Los cuatro sprites de `977f23a` están integrados en la variante de la descarga. La pose y la franja discontinua aparecen durante el aviso, junto con los cheurones exteriores. La columna activa y la placa de ambos planos conservan la misma posición al cambiar de realidad. Los efectos desaparecen al entrar en recuperación. El HUD baja seis píxeles para dejar espacio debajo de la placa.

## Resultado manual

Diomar probó `4bb4858` con teclado. Confirmó que el aviso y los cheurones le dieron tiempo de salir por los lados y que el guerrero sigue visible al recibir el impacto. La validación reportada en Godot 4.7.2 fue de **86/86** comprobaciones, incluidas **16/16** de la descarga. La prueba con mando físico queda pendiente.

## Relevo a la etapa 04

El primer bloque de la sección jugable conecta **Llegada → Revelación → Custodio**. En Revelación, observar Oculta revela el camino. Cambiar de plano permite atravesarlo y recoger el sello. Volver a Manifiesta permite abrir el portón hacia el Custodio. El sello y el estado del portón deben sobrevivir a una caída y al regreso a la sala. La primera prueba comprueba el recorrido desde el arranque hasta la entrada al combate sin abrir escenas a mano.

Para Gemini, preparar una muestra `concept_only` a **320 × 180**, en color y grises. Mostrar el sello recogible en Oculta y el mismo portón en Manifiesta cerrado, con el sello colocado y con el paso abierto. Mantener un hito común en el encuadre y distinguir cada estado por silueta y contraste. Codex fijará coordenadas y pivotes de los PNG de juego cuando el recorrido esté montado en Godot. Los tres ataques del Custodio ya tienen arte provisional integrado.
