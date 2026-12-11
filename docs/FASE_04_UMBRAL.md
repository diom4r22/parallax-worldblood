# Etapa 04 · Primer recorrido del Umbral

**F5** inicia Llegada en la rama `etapa-04-umbral`. Salta la brecha y sigue a la derecha. En Revelación, **E/RB** observa el puente y **L/LB** cambia de plano. Cruza a Oculta y acércate al pedestal para recoger el sello. Vuelve a Manifiesta, párate junto al portón y pulsa **F/Y**. Cuando se abra, sigue a la derecha hasta la arena del primer corte del Custodio.

La primera pasada conecta Llegada, Revelación y la arena existente del Custodio sin selección manual de escenas. El estado del sello y el portón se conserva tras caídas, reinicios de sala y viajes entre salas **durante la partida**. Cerrar el juego termina esta partida de prueba. **R/Select** reinicia la sala actual. La ola y la descarga siguen disponibles en sus laboratorios separados.

## Referencia de arte

La [tira de `5ab48b3`](../assets/previews/fase04_revelacion_sello_porton_tira_comparativa.png) propone el sello romboidal, la traba, el sello encajado y el vano abierto. La silueta de la hoja y la lectura del hueco se distinguen en grises. Queda el visto bueno de Diomar sobre la comparativa.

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
