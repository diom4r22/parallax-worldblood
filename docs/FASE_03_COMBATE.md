# Fase 3 · Primer corte del Custodio del Tributo

Este encargo define una muestra visual para un laboratorio de combate del **Umbral de las Terrazas (A02)**. La escena jugable y sus tiempos efectivos se validarán en Godot. Para la primera entrega, usar un solo ataque local y trabajar en **perfil A, 320 × 180**.

## Plano provisional para la muestra

- Cámara fija y suelo común a **y = 144**. Composición lateral, con el guerrero a la izquierda y el Custodio mirando hacia él.
- Anclajes iniciales para el encuadre: pies del guerrero en **(96, 144)** y base del Custodio en **(176, 144)**. Mantenerlos en todas las viñetas.
- Zona candidata de impacto: **x = 80–176, y = 112–144**, con el límite derecho e inferior excluidos. Mostrar esa misma extensión en el aviso y en el impacto. Estas coordenadas sirven para el mockup y se calibrarán con colisiones en motor.

## Señales

| Momento | Qué debe entender el jugador | Propuesta para la muestra |
| --- | --- | --- |
| Aviso · 650 ms iniciales | El Custodio prepara un corte hacia la izquierda. La franja marcada en el suelo indica dónde llegará. | Pose de anticipación visible y marca discontinua en la zona de alcance. |
| Impacto | El corte está activo ahora. Puede alcanzar al jugador dentro de la zona si sigue en Manifiesta. | Arco nítido dentro del alcance anunciado y trazo continuo durante el impacto. |
| Recuperación normal | El corte terminó y el Custodio tarda un momento en recuperar la postura. | Baja el brazo y se apaga la marca del suelo. El núcleo sigue cubierto. |
| Cambio preciso | Un cambio aceptado a Oculta en los últimos 120 ms antes del impacto abre la oportunidad si al llegar el golpe el jugador sigue en Oculta y evitó el daño de ese ataque. | Al confirmar el resultado en el impacto, añadir una señal breve junto al guerrero y mostrar el núcleo expuesto durante una apertura inicial de 800 ms. Distinguirlo de la recuperación normal por silueta y símbolo. |
| Plano del ataque | El corte pertenece a Manifiesta. En Oculta se puede ver su eco mientras ocurre en Manifiesta. | Icono de círculo sólido junto al aviso para identificar el origen. Desde Oculta, dibujar el eco con contorno discontinuo y sin relleno de impacto. No usar únicamente el color para comunicar el plano. |

Los tiempos son puntos de partida. Codex comprobará el orden entre tránsito e impacto, el daño único por ataque y que la apertura se confirme en el impacto. La ola, la descarga resonante y los sprites de producción tienen sus propias tareas.

## Entrega para Gemini

Una tira de bocetos a escala nativa con el mismo encuadre: **aviso en Manifiesta → impacto en Manifiesta → recuperación normal → eco en Oculta → apertura por cambio preciso**. Añadir una lectura en escala de grises. Entregar como `concept_only` bajo `assets/previews/`, con manifiesto que indique `art_profile: A`, dimensiones y procedencia. La prueba de lectura es que Diomar pueda identificar **dónde pega**, **cuándo pega**, **en qué plano pega** y **cuándo se abre el contraataque**, sin depender de audio ni color.

## Visto bueno de la comparativa

Diomar aprobó la lectura de las señales en la [tira de `2fb9184`](../assets/previews/fase03_custodio_corte_tira_comparativa.png). Se validó la distinción entre aviso, impacto, recuperación, eco y apertura. La paleta, el fondo y el aspecto del Custodio siguen siendo provisionales.

La primera prueba jugable usará una arena de bloques. Cuando se preparen los sprites de juego, mantener el filo bien definido y atenuar el relleno del arco al cruzar la silueta del guerrero para que se vea su reacción. Se comprobará en Godot la lectura en movimiento antes de aprobar el arte de juego.

Referencias: [Plan Maestro](Parallax_Plan_Maestro_Produccion.pdf), [contrato compartido](contracts/phase_00_shared.md) y [manifiesto de ejemplo](asset_manifest.example.json).

## Arena jugable y medidas verificadas

Abrir [room_03_custodio.tscn](../scenes/rooms/room_03_custodio.tscn) y pulsar **F6**. El corte se repite. Usar **L/LB** para cambiar de realidad y **J/X** cerca del Custodio durante la apertura para confirmar un contraataque. **R/Select** reinicia la prueba. Los controles de movimiento son los de Llegada.

| Elemento | Medida en el laboratorio |
| --- | --- |
| Encuadre y suelo | 320 × 180, perfil A, suelo en y = 144 |
| Guerrero y Custodio | Apoyos en (96, 144) y (176, 144). La silueta base de bloques del Custodio ocupa 16 × 32. |
| Corte local | Rectángulo (80, 112), 96 × 32. Afecta Manifiesta y aplica como máximo un punto de daño por corte. |
| Aviso e impacto | 650 ms y 100 ms (39 y 6 pasos a 60 Hz). |
| Recuperación y apertura | Recuperación normal de 450 ms. Cambio preciso en los 120 ms anteriores al impacto y apertura de 800 ms desde el impacto (48 pasos a 60 Hz). |

La suite verifica en motor la duración de las fases, el daño por plano y alcance, la diferencia entre cambio temprano y preciso, y que sea posible llegar desde el punto inicial y aprovechar la apertura. Queda por evaluar a mano si los avisos dan tiempo a reaccionar con teclado y mando. La geometría de la arena sigue siendo de bloques. Las poses y los efectos de la entrega `05bf4f7` se integraron con los anclajes indicados abajo.

## Entrega de sprites provisionales

- **Custodio:** poses de aviso, impacto, recuperación y apertura. Propuesta de celda 48 × 48 con pivote inferior central **(24, 48)**, anclado en **(176, 144)**. El volumen de 16 × 32 cumple la función de referencia del torso y el apoyo en el prototipo.
- **Corte:** aviso, impacto y eco separados. Lienzo **96 × 32** con pivote en la esquina superior izquierda **(0, 0)**, anclado a **(80, 112)**. Conservar el filo nítido y bajar el relleno para que se siga viendo al guerrero.
- Entregar PNG RGBA nativos con manifiesto y estado `draft` en `assets/sprites/bosses/custodio/` y `assets/vfx/custodio/`. Las medidas de escena se verificaron en motor. La celda artística de 48 × 48 es una propuesta inicial.

Validación en Godot 4.7.2:

```sh
godot --headless --path . --editor --import
godot --headless --path . --script res://tests/verify_custodio.gd
```

La integración aprobó 46 comprobaciones automatizadas (9 de Llegada, 8 de Revelación, 9 de persistencia y 20 del Custodio). La suite del Custodio verifica qué textura corresponde a cada fase y la duración del eco que acompaña el inicio de la apertura. 

Gemini reportó que revisó la arena en ejecución en `67b1ace` (Godot 4.7.2-stable, OpenGL, 1280 × 720) y volvió a obtener 46/46 comprobaciones. Confirmó que el guerrero se conserva visible a través del barrido, el núcleo se distingue mientras coincide con el eco y después de que este desaparece, y los sprites mantienen sus anclajes sin recortes. El reporte de seis capturas queda referenciado por nombre (`fase03_custodio_validacion_motor.md`).

Queda pendiente la prueba manual de ritmo de Diomar con teclado y mando físico. Durante el aviso, probar un cambio temprano y uno preciso. Comprobar si hay tiempo para distinguir la apertura, acercarse y contraatacar.

## Prueba manual · Aviso en dos tiempos

La prueba de Diomar identificó dos problemas: el aviso estático no indicaba cuándo cambiar, y la apertura no explicaba cómo entrar en alcance. Esta iteración conserva los 650 ms de aviso y amplía la ventana precisa de 120 a **180 ms como prueba**.

1. Durante la primera parte del aviso, el Custodio levanta el arma y muestra el alcance. Al abrirse la ventana aparece **[ L / LB ]** junto al Custodio y el HUD muestra **Cambia ahora**.
2. Si el guerrero esquiva desde la zona del corte antes de la indicación, el impacto muestra **Cambio temprano · esquiva sin apertura**. Si cambia durante la indicación, el núcleo se abre al impacto.
3. Tras la apertura, el HUD muestra **acércate al Custodio** hasta que el guerrero entra en alcance. Entonces indica **J / X ahora**. La apertura dura 800 ms.

Las 52 comprobaciones automatizadas pasaron en Godot 4.7.2, incluidas las del inicio de la señal, el cambio temprano y la indicación de alcance. 

Diomar probó `cb88ad8` con teclado y registró `Contraataques 1`. Reportó que cuesta acertar al principio, pero que el ritmo le parece razonable para una etapa inicial. El primer corte queda validado con teclado y los 180 ms quedan como referencia provisional. Falta repetir con mando físico. Si en esa prueba cuesta detectar el momento de cambiar, se evaluará una pose de punto crítico antes de ajustar otra vez la duración.

El siguiente ataque del Custodio es la [ola baja](FASE_03_OLA_BAJA.md). Su prueba debe distinguir el salto del cambio preciso que enseña el corte local.

Las variantes de laboratorio de los otros ataques son la [ola baja](FASE_03_OLA_BAJA.md) y la [descarga resonante](FASE_03_DESCARGA.md).
