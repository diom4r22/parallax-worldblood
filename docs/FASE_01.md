# Fase 1 · Llegada

**Objetivo:** comprobar que el movimiento básico se entiende y responde de forma consistente en el laboratorio de Llegada. Partimos de `df6aed5`, con Godot 4.7.2-stable.

## Encargo para Gemini

Preparar una silueta lateral provisional del guerrero mirando a la derecha y un tile provisional de suelo. La muestra debe permitir distinguir al personaje, la superficie donde pisa y el borde de la brecha en una vista a tamaño de juego.

| Entrega | Ruta propuesta | Contrato |
| --- | --- | --- |
| Guerrero | `assets/sprites/player/player_placeholder.png` | PNG RGBA de 24 × 24, fondo transparente, punto de apoyo centrado a los pies |
| Suelo | `assets/tilesets/floor_placeholder.png` | PNG de 16 × 16, borde superior legible, repetición horizontal sin costura |

Usar píxeles nativos del perfil A. Adjuntar una vista previa y una ficha por recurso a partir del [manifiesto](asset_manifest.example.json), con `art_profile: A`, ruta, dimensiones, procedencia y estado `draft`. Si la entrega es una ilustración de referencia, marcarla como `concept_only`. Esta prueba se realiza con una pose estática. La hoja de animación y la comparación de realidades quedan para sus propias tareas.

## Integración y cierre

- **Codex:** importar las muestras y comprobar el apoyo de los pies, el borde del suelo y la lectura de la brecha a 320 × 180. Mantener la geometría de colisión existente y ejecutar la suite documentada en el [README](../README.md).
- **Prueba de juego:** desde una ejecución limpia, caminar en ambas direcciones, saltar, aterrizar, dejarse caer y reiniciar. Repetir con teclado y mando físico. Registrar dispositivo y resultado.
- **Evidencia:** anotar commit, resultado de la suite, resultado manual y problemas pendientes. Adjuntar una captura tomada en Godot tras integrar la primera entrega.
- **Diomar:** revisar la lectura visual y los controles para cerrar la fase 1 según la página 7 del [Plan Maestro](Parallax_Plan_Maestro_Produccion.pdf).

## Registro inicial

- Las nueve comprobaciones automatizadas de la sala pasaron en Godot 4.7.2-stable con entradas simuladas.
- La entrega visual de `2b919e4` se integró en Llegada. El sprite apoya en `(0, 10)` local y el tile se repite desde `y = 144`. La importación y las nueve comprobaciones automatizadas volvieron a pasar en Godot 4.7.2-stable.
- Pendientes: captura en Godot y comprobación manual del cruce, de los bordes y del reinicio con teclado y mando físico.
