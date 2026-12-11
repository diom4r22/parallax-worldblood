# Etapa 04 · Primer recorrido del Umbral

**F5** inicia Llegada en la rama `etapa-04-umbral`. Salta la brecha y sigue a la derecha. En Revelación, **E/RB** observa el puente y **L/LB** cambia de plano. Cruza a Oculta y acércate al pedestal para recoger el sello. Vuelve a Manifiesta, párate junto al portón y pulsa **F/Y**. Cuando se abra, sigue a la derecha hasta la arena del primer corte del Custodio.

La primera pasada conecta Llegada, Revelación y la arena existente del Custodio sin selección manual de escenas. El estado del sello y el portón se conserva tras caídas, reinicios de sala y viajes entre salas **durante la partida**. Cerrar el juego termina esta partida de prueba. **R/Select** reinicia la sala actual. La ola y la descarga siguen disponibles en sus laboratorios separados.

## Referencia de arte

La [tira de `5ab48b3`](../assets/previews/fase04_revelacion_sello_porton_tira_comparativa.png) propone el sello romboidal, la traba, el sello encajado y el vano abierto. La silueta de la hoja y la lectura del hueco se distinguen en grises. Diomar aprobó la lectura de la comparativa en grises, incluida la diferencia entre el sello colocado con la hoja cerrada y el vano abierto. El visto bueno cubre la lectura de los estados. La paleta y el acabado siguen siendo provisionales.

| Pieza | Área lógica provisional | Pivote y anclaje |
| --- | --- | --- |
| Sello flotante | **12 × 12**, centro en **(236, 119)** | Centro **(6, 6)** sobre **(236, 119)**. |
| Pedestal | **16 × 8**, suelo en **y = 144** | Superior izquierdo **(0, 0)** en **(228, 136)**. |
| Portón en sus tres estados | **40 × 68** | Superior izquierdo **(0, 0)** en **(264, 76)**, misma celda para cerrado, sello colocado y abierto. |
| Estela común | **14 × 48** | Superior izquierdo **(0, 0)** en **(196, 96)**. |

La hoja de colisión ocupa **x = 272–295** e **y = 96–143**. El estado de sello colocado dura **250 ms** y la hoja solo deja de bloquear cuando el portón está abierto. Conservar el vano despejado en el estado abierto.

## Verificación

```sh
godot --headless --path . --editor --import
godot --headless --path . --script res://tests/verify_umbral.gd
```

La prueba cubre el recorrido, qué sucede al probar el sello en el plano incorrecto y la conservación del progreso al caer o regresar. La validación visual en movimiento y el encuentro con los tres ataques en secuencia pertenecen a las siguientes iteraciones.

## Prueba manual

Diomar confirmó que el recorrido de Llegada a Revelación y al Custodio funcionó de corrido con F5 y teclado en `0eaac61`. La verificación reportada en Godot 4.7.2 fue de **99/99** comprobaciones, incluidas **13/13** del recorrido. La prueba con mando físico sigue pendiente.

## Rutas para la entrega de arte

Preparar estos PNG RGBA a escala nativa, perfil A, con manifiesto `draft` por recurso. Diomar dio el visto bueno para preparar esta entrega provisional. Las celdas y pivotes corresponden a la tabla anterior.

| Recurso | Ruta |
| --- | --- |
| Sello flotante | `assets/sprites/umbral/revelacion/seal_oculta.png` |
| Pedestal | `assets/sprites/umbral/revelacion/seal_pedestal.png` |
| Portón cerrado | `assets/sprites/umbral/revelacion/gate_closed.png` |
| Portón con el sello colocado | `assets/sprites/umbral/revelacion/gate_seal_placed.png` |
| Portón abierto | `assets/sprites/umbral/revelacion/gate_open.png` |
| Estela común | `assets/sprites/umbral/revelacion/landmark_stela.png` |

Mantener la hoja visible durante el estado de sello colocado. En el sprite abierto, dejar transparente el vano en las columnas locales 8–31, filas 20–67, para que se vea el paso y el guerrero.

## Integración del sello y el portón

Los seis PNG provisionales de `f84ec2b` se integraron en [room_02_porton.tscn](../scenes/rooms/room_02_porton.tscn). El sello aparece en Oculta y desaparece al recogerlo. El portón muestra la hoja cerrada durante la colocación del sello y el vano transparente al habilitar el paso. Al regresar a Revelación, el sprite y la colisión conservan el estado abierto. La revisión visual del recorrido con los sprites integrados y la prueba con mando físico quedan pendientes.
