# Parallax: Worldblood — Biblia artística v2.0 — estándar comercial

Creador: Diomar Alexis Arias Albarracín. Propuestas de arte sujetas a aprobación.


## Identidad visual

Manual operativo para Gemini, Codex y Diomar. Complementa el GDD v1.0 y el Plan Maestro de Producción.


### Intención
Pixel art artesanal, lateral y expresivo: una América fantástica de paisajes vastos, pueblos vivos y dominios divinos. La belleza natural debe hacer que la corrupción resulte más dolorosa. No copiar sprites, composiciones ni personajes de Blasphemous o Children of Morta.


### Reglas no negociables
No entregar cubos como arte final, imágenes borrosas, ilustraciones reducidas automáticamente a píxeles ni fondos planos repetidos. Construir clusters de píxeles deliberados, siluetas, materiales y movimiento con intención. El graybox sirve para validar, no representa el producto final.


### Autoridad
Diomar Alexis Arias Albarracín es el creador y director. El atlas, la historia y los encuentros se conservan; las paletas, diseños y medidas de esta biblia son propuestas para aprobar. Ningún asistente cambia el canon ni la escala sin permiso.


### Lectura del documento
Estándares globales, personajes y animación, construcción de mapas, realidades, fondos, interfaz, catálogo de 32 submapas, flujo IA y aceptación. Las fichas de zona reproducen nombres y encuentros del Plan Maestro; el tratamiento artístico adicional es propuesto.


## Escala y cámara

El perfil B es el estándar de autoría objetivo. Validarlo en la etapa 04 antes de fabricar decenas de sprites. La configuración existente del motor no se presume migrada.


### Perfil A · legado y prototipo
320 × 180, tiles 16 × 16 y héroe visible de aproximadamente 24 px de alto. Conserva el contrato anterior solo para pruebas o migración. No producir arte final nuevo en A. Lienzo de animación puede ser mayor que el cuerpo.


### Perfil B · estándar de producción
640 × 360, tiles 32 × 32 y héroe visible de 48–64 px de alto (48 px de referencia inicial); celdas de 80 × 80 para locomoción y de 112 × 80 para cortes amplios. Mantiene proporción en pantalla y permite detalle adicional. 640 × 360 escala 2x a 720p y 3x a 1080p. No mezclar perfiles.


### Prueba de escala
Renderizar la misma arena con ambos perfiles, protagonista, enemigo pequeño, jefe y fondo. Comparar lectura, tiempo de producción, memoria y movimiento. Antes de integrar B, migrar de forma consistente tiles, colisiones y parámetros expresados en píxeles; no alterar tiempos de combate por escalar.


### Render
Texturas a escala nativa, filtrado nearest, evitar escalado fraccionario, suavizado y rotaciones que rompan píxeles. Ajustar viewport y cámara con pruebas de desplazamiento; redondear presentación cuando proceda sin redondear la física continuamente. Mantener letterbox o encuadre probado.


## Lenguaje de píxeles y color

Pautas para producir arte que parezca diseñado y no un filtro aplicado.


### Formas
Agrupar luces y sombras en masas; usar contorno selectivo en zonas de contacto; evitar ruido de un píxel aislado y líneas dobles involuntarias. Cada material se distingue por forma, borde y distribución de luz.


### Paletas
Propuesta de 16–32 colores por familia de assets, no límite global. Sombras con cambio de matiz; acentos de luz escasos. Personaje y amenazas tienen contraste local mayor que el fondo. No reservar significado exclusivamente al color.


### Profundidad
Fondo remoto: menos contraste y detalle. Plano jugable: bordes claros. Primer plano: siluetas oscuras con zonas despejadas en combate. El arte nunca oculta el suelo transitable.


### Materiales
Piedra: planos angulares y juntas; madera: vetas agrupadas; textiles: bandas y pliegues; agua: reflejos horizontales; Worldblood: pulso orgánico y contorno doble cuando es peligro. Evitar que texturas decorativas parezcan plataformas.


## Guerrero elegido

Diseño original propuesto; la identidad cultural específica requiere investigación y aprobación.


### Silueta
Guerrero de cuerpo ágil, cabello o tocado reconocible, tela corta asimétrica y arma ceremonial ficticia de hoja corta. Tres rasgos constantes: hombro asimétrico, faldón móvil y arma legible. Evitar mezclar insignias sagradas de pueblos distintos como decoración.


### Hoja de modelo
Entregar lateral izquierdo/derecho, frontal de referencia, espalda y poses de combate. Mantener proporciones, paleta, mano dominante, ropa y daños persistentes. Reflejar sprites solo si no rompe asimetrías; si importa la mano, crear segunda orientación.


### Evolución
Infancia, elección, desgaste de viaje y contacto con Worldblood deben compartir rasgos reconocibles. Los cambios de realidad se expresan con ecos, bordes y detalles, no sustituyendo al héroe por cuatro diseños irreconocibles.


### Contrato
Pivote en centro entre pies; cuerpo visible 48 px de referencia (48–64 px sujeto a encuadre); 24 px solo en prototipo legado; colisión independiente y más simple que el dibujo. La espada puede salir de la celda de locomoción: usar celda de ataque mayor con anclaje equivalente. Entregar PNG y fuente editable si existe.


## Animación del protagonista

Valores iniciales de autoría, ajustables a la física; 60 ticks/s es una hipótesis de prueba, no FPS de sprites. La fluidez se evalúa por poses, spacing, transición y respuesta, no por cantidad de cuadros únicamente.


### Locomoción
idle: 6 frames a 8 FPS, bucle; run: 8 a 12 FPS, bucle; jump_start: 3 a 15 FPS; jump_up: 3 a 10 FPS; fall: 4 a 10 FPS, bucle; land: 4 a 16 FPS. Transiciones dependen de velocidad y suelo, no de acabar una animación de salto.


### Combate
attack_01: 8 frames a 16 FPS, una vez; attack_02: 8 a 16, propuesta; hurt: 4 a 12; death: 12 a 12; shift: 6 a 20 como efecto visual; observe: 6 a 10; interact: 5 a 10. Esquiva, escalada y combos extra solo si se aprueban.


### Calidad
Contacto de pies sin deslizamiento visible, arco de movimiento consistente, anticipación, impacto, recuperación, follow-through de tela y cabello. No estirar extremidades al azar. Mantener volumen y colores frame a frame.


### Sincronía
El daño nace del reloj de AttackData, no de una señal gráfica. Adaptar duración o muestreo del clip a preparación/impacto/recuperación. El cambio dimensional preserva fase de ataque y velocidad; no reinicia el clip. No retrasar el cambio físico por esperar un destello.


## Enemigos y 62 encuentros

22 principales, 16 opcionales y 24 minibosses son el catálogo de trabajo del Plan Maestro.


### Familias
Patrulla: centro de masa estable; perseguidor: postura inclinada; tirador: preparación visible; volador: ala o suspensión reconocible; pesado: base amplia; resonante: marcas dobles e icono de origen. Cada zona define sus propias siluetas y materiales.


### Escalas de producción B
Comunes: cuerpo 32–64 px; élites: 64–96; minibosses: 64–128; jefes: 128–512 px o más, con diseño modular si exceden el encuadre. La altura visible en cámara puede ser parcial en gigantes. El tamaño final depende del espacio de escape, cámara y lectura.


### Hoja de encuentro
Por jefe: silueta a escala del héroe, arena en tamaño real, fases, poses clave de cada ataque, ventanas de aviso, forma de impacto, recuperación, daño, muerte y recompensa. Clip por ataque; cambios de fase con transición propia. No inventar nuevos ataques en el arte.


### Animación
Comunes: reposo 4–6, locomoción 6–8, ataque 5–8, daño 3–4, muerte 6–10. Jefes: preparación 4–8, impacto 2–4, recuperación 4–8, muerte 10–16 como punto de partida. Para gigantes usar piezas animadas cuando mantengan estética pixel y lectura.


## Diseño de mapas

Macrorregión > submapa > áreas internas > salas o tramos. El atlas no se convierte en un único castillo.


### Plano antes del arte
Definir entrada, salida, rutas de altura, desvíos, zona tranquila, amenaza, punto de control, puzle y secreto según ficha. Dibujar grafo de conexiones y plano lateral con medidas en tiles. Etiquetar portales, habilidades requeridas y retornos.


### Ritmo
Alternar panoramas amplios, pasajes estrechos, verticalidad, lugares habitados, silencio y tensión. Una zona no necesita jefe obligatorio si su función es explorar o resolver una historia. Crear hitos visibles desde distintos puntos para orientar.


### Construcción modular
Tiles de interior, borde, esquina externa/interna, plataformas, pendientes si se aprueban, transiciones, agua, props y arquitectura. Separar decoraciones de colisión. Variantes manuales de bordes para no repetir patrones evidentes.


### Entrega
Mapa anotado, graybox, captura objetivo, atlas de tiles, props individuales, capas de fondo, tabla de geometría por realidad y manifest. El artista no mueve una plataforma sólida sin actualizar el contrato de sala con Codex.


## Realidades del Parallax

La realidad jugable no es el efecto de desplazamiento del fondo. Cuatro estados aprobados en el GDD.


### Manifiesta
Materia y mundo visible. Naturaleza, población, arquitectura, huellas del abandono. Mantener capacidad de ser bello sin negar el conflicto.


### Oculta
Revelación de conductos, tributos, miradas divinas, rutas que el mundo visible no muestra. Usar geometría, símbolos ficticios y animación de revelación; no solo púrpura.


### Rota
Discontinuidades, fragmentos, vacíos, objetos desalineados y estructuras suspendidas. Conservar hitos y coordenadas clave. Diferenciar fragmentos transitables de decoración.


### Corrompida
Worldblood vivo, materia deformada, raíces y criaturas alteradas. Mostrar amenaza con anticipación. No convertir todos los escenarios a rojo uniforme.


### Transición
Cambio físico inmediato tras validación; VFX de 80–200 ms como candidato no bloqueante. Cámara, audio, fondos y HUD reaccionan a confirmación. En rechazo mantener estado y mostrar aviso. Solo crear variantes que la ficha local exige; quinta realidad no aprobada.


## Fondos, clima y contraste

Cada territorio debe reconocerse aun sin HUD, nombre o enemigos.


### Capas
Cielo 0.05; paisaje distante 0.15; siluetas 0.35; arquitectura/vegetación 0.65; juego 1.0; primer plano 1.2–1.35. Factores de desplazamiento candidatos. Fondos separados, horizonte y anclajes definidos, repetición solo en capas diseñadas para ello.


### Vida ambiental
Agua, viento, tela, hojas, aves, estrellas, luces, bruma y actividad lejana. Animaciones independientes de la cámara, bucles con variación de fase. Clima cambia por eventos narrativos solo si está diseñado y no rompe legibilidad.


### Contrato de motor
EnvironmentController consume perfil de zona/realidad; Codex vincula capas, parámetros y partículas. Geometría sólida fuera del fondo. Confirmar versión Godot antes de elegir nodo de parallax. No simular todos los mapas; activar efectos de la sala visible y medir.


### Contraste
Áreas cálidas y florales junto a zonas hostiles; cielo luminoso frente a opresión subterránea. Diferenciar las cuatro realidades por forma, movimiento, material y sonido, además de color. Reducir destellos y movimiento ambiental mediante opciones.


## Interfaz, efectos y sonido

La estética no puede sacrificar la comprensión del combate y la exploración.


### HUD
Vida, realidad actual y destino; jefe y avisos cuando corresponda. Iconos distintos por forma: Manifiesta círculo sólido; Oculta ojo abstracto; Rota rombo partido; Corrompida gota dentada (propuestas). Mantener texto legible a tamaño real y evitar cubrir arena.


### VFX
Corte con arco claro; impacto breve; daño resonante con doble contorno y origen; cambio con eco alineado al cuerpo. Evitar pantalla blanca completa, partículas densas y sacudidas permanentes. Ofrecer opciones de reducción.


### Mapa
Mostrar macrorregión y submapa con niveles de zoom o vistas separadas, conexiones descubiertas, portales y bloqueos conocidos. No revelar secretos sin evento. Los planos se distinguen con iconos y patrones.


### Audio
Capas ambientales, música, tensión y efectos por separado; transiciones sin cortes abruptos. No usar grabaciones rituales o melodías identificables sin autorización y contexto. Mantener equivalente visual de toda señal crítica.


## Estándar comercial y referencias de calidad

El objetivo es un metroidvania independiente publicable, no una demostración de programación. El estándar se mide en capturas reales, movimiento y experiencia jugable; no en la calidad de una ilustración promocional.

### Referentes de criterio, no de copia
Blasphemous: riqueza de materiales, composición lateral, monumentalidad y coherencia cultural. Dead Cells: respuesta del control, anticipación e impacto. Nine Sols: lectura del duelo y personalidad mitológica. The Last Faith: escala de los jefes y atmósfera. Ori: contraste lumínico, profundidad y vida ambiental, no su técnica de dibujo. Crear formas, símbolos, arquitectura y sprites propios. No extraer recursos de estos juegos ni reproducir sus protagonistas.

### Rechazo obligatorio
No aceptar cubos, círculos o rectángulos como arte de personajes definitivo; botones por defecto de Godot; escenarios vacíos; fondos repetidos sin intención; plataformas decorativas confundibles con suelo; filtros cromáticos como única diferencia dimensional; sprites borrosos o escalados con interpolación; anatomía, vestuario o arma que cambian entre frames; ni bocetos presentados como assets listos. Un motivo geométrico intencional sí puede formar parte de un diseño terminado.

### Calidad medible
A 1080p, inspeccionar captura completa y recortes al 100%: contornos nítidos, escala coherente, protagonista reconocible, suelo distinguible, señales de ataque visibles. Revisar cada animación en movimiento y fotograma a fotograma. Una escena solo pasa a approved con visto bueno de Diomar y evidencia de ejecución real. No confundir una imagen IA con un nivel terminado.

## Resolución, encuadre y rendimiento

640 × 360 es la resolución lógica del mundo, no un límite del tamaño de pantalla. Objetivo de salida 1920 × 1080 a 60 FPS estables; 2560 × 1440 y 3840 × 2160 escalan 4x y 6x. El HUD puede renderizarse aparte a resolución de pantalla, con tipografía y arte coherentes.

### Contrato de cámara
A 1080p el factor entero es 3x. Tile base de 32 × 32. Héroe de referencia 48 px (144 px en salida 1080p), hasta 64 si la arena lo permite. Mantener proporción de cámara, anticipación de saltos y espacio para jefes; para gigantes mostrar partes del cuerpo o encuadrar con reglas explícitas sin reducir arbitrariamente la escala. Evitar escalado fraccional; en tamaños incompatibles usar barras o modo alternativo claramente probado.

### Implementación y migración
Codex inspecciona project.godot y versión del motor. Probar viewport lógico, nearest, escala entera y cámara estable. Al migrar desde 320 × 180, duplicar dimensiones, offsets, formas de colisión y magnitudes espaciales de movimiento cuando corresponda; conservar segundos, ventanas de ataque y ratios. La corrección de 3 px del prototipo equivale a 6 px en B solo si se mantiene la proporción, y debe volver a probarse. No aplicar migraciones masivas sin copia funcional ni revisión.

### Presupuesto de rendimiento
Medir en una arena representativa a 1080p con enemigo, partículas, fondos y cambio. Objetivo 60 FPS; registrar equipo, renderizador, duración, tiempos de frame, p95 y p99, memoria y picos durante el cambio. 16,67 ms por frame es la referencia de 60 FPS, no un resultado medido. Reducir overdraw y partículas antes de sacrificar lectura. No declarar rendimiento validado sin datos.

## Producción de sprites con identidad

La generación de imágenes sirve para explorar conceptos; el trabajo de producción exige píxeles reales, consistencia temporal, transparencia y contratos de importación.

### Modelo maestro bloqueado
Crear hoja de modelo con vistas lateral, frontal de referencia y espalda, proporciones, expresión, paleta con rampas de sombra, arma, accesorios y silueta negra. Aprobar un sprite lateral nativo antes de generar animaciones. Guardar asset_id y versión del modelo. El guerrero debe parecer la misma persona desde infancia hasta final, con evolución narrativa documentada; no un conjunto de guerreros genéricos.

### Animación artesanal o asistida
Dibujar poses clave de anticipación, contacto y recuperación; completar intermedios con desplazamiento natural, conservar volumen y punto de apoyo. Probar a 8–20 FPS según clip mientras el juego corre a 60 FPS. No exigir 60 dibujos por segundo. La ropa, cabello y arma tienen seguimiento secundario. Los cortes pueden usar una hoja mayor sin modificar el pivote. Exportar los cuadros individuales y spritesheet cuando sea posible.

### Control de IA
Gemini recibe la referencia aprobada y una animación por tarea, con dirección, número de celdas, dimensiones y pose inicial/final. Rechazar manos extra, accesorios que aparecen, diferencias de escala y píxeles falsos. Si el modelo solo produce una ilustración grande, marcar concept_only y reconstruir en cuadrícula nativa; reducir una imagen automáticamente no basta. Codex valida dimensiones, alfa y secuencia, no certifica calidad estética por un script.

## Diseño de mapas con acabado de estudio

Cada submapa tiene un lenguaje material propio y una composición de juego lateral diseñada a escala real. El atlas conserva 32 submapas y sus encuentros; no se alteran por decisiones gráficas.

### Paquete visual por zona
Entregar mapa topológico anotado con rutas principales y alternativas, límites de cámara, altura, puntos de vista, entradas y salidas; plano de colisiones separado; captura objetivo de un panorama, un combate y una transición; tileset de 32 px con bordes, esquinas, variantes y piezas únicas; props, luces, capas y animaciones ambientales. Mantener formas orgánicas y arquitectónicas reconocibles sin hacer cada tramo idéntico.

### Composición y lectura
Crear una silueta de horizonte exclusiva por submapa. Usar contraste de valores: fondos lejanos más suaves, plataformas con bordes inequívocos y enemigos recortados. Alternar amplitud, verticalidad, refugios y espacios claustrofóbicos. Las decoraciones cercanas se atenúan cuando cubren al jugador o una amenaza. Los detalles únicos cuentan historia: herramientas, viviendas, caminos, cultivos, monumentos y huellas del conflicto.

### Fondos vivos
Diseñar de cinco a siete capas cuando aporten profundidad, no por obligación. Separar cielo, horizonte, siluetas, arquitectura, vegetación, terreno jugable y primer plano. Cada capa declara anclaje, factor de scroll, límites y si repite; evitar costuras. Añadir al menos un movimiento ambiental significativo a cada vista representativa (corriente, viento, fauna distante, nubes, ceniza o estrellas). Clima y luz responden a la historia y realidad sin ocultar peligros. Las escenas de calma también merecen detalle y color.

## Transformación dimensional de calidad comercial

El mismo punto del mundo debe conservar hitos reconocibles. Cada estado transforma materiales, forma, actividad, sonido y, cuando el diseño lo requiere, geometría. No son cuatro recolores ni cuatro mapas inconexos.

### Ejemplo operativo: ruina selvática
Manifiesta: piedra húmeda, raíces y cascada, luz cálida; puente visible. Oculta: conductos y arquitectura del tributo tras la piedra, presencias divinas, paso revelado. Rota: puente fragmentado, vacío, bloques suspendidos y ruta aérea; distinguir bloques sólidos de fondo. Corrompida: materia invadida por Worldblood, pulsación y criaturas propias, paso amenazado. Este ejemplo es propuesta para la escena de referencia, no una modificación del atlas.

### Contrato técnico-visual
Gemini entrega comparación con el mismo encuadre y coordenadas, capas separadas y tabla de cambios. Codex aplica la geometría autorizada y consulta colisiones antes del cambio; las animaciones y VFX no alteran el instante físico. Las amenazas relevantes de otros estados siguen sus reglas de simulación. Ningún fondo puede confundirse con una amenaza real. Probar con audio apagado y reducción de efectos.

## Escena de referencia comercial — puerta de calidad

Antes de industrializar el atlas, construir una sección representativa de ruinas o selva con las cuatro realidades en una sala de prueba. No es una obligación de desbloquearlas todas al comienzo de la historia. Mantener el prototipo narrativo separado de esta prueba de arte.

### Entregables mínimos
Modelo aprobado del héroe, sprites de locomoción, ataque, daño, muerte y cambio; un enemigo regional completo con ataque y señales; tiles y decoración final de una sección; fondos multicapa animados; cuatro versiones del mismo encuadre; iluminación, partículas, efectos de impacto y audio; HUD diseñado para el juego; escena Godot jugable y exportación a 1080p si el entorno lo permite. Incluir captura sin HUD, captura con HUD y grabación de 30–60 segundos de exploración y combate si es posible.

### Pruebas de aprobación
1. El personaje y enemigo se leen a tamaño real y mantienen proporciones entre cuadros. 2. Carrera, salto, corte y cambio responden al control sin deslizamiento visual notable. 3. Las cuatro versiones conservan referencias espaciales y cambian más que color. 4. Fondos sin costuras ni vibración y peligros claramente visibles. 5. HUD personalizado y accesible. 6. La escena registra rendimiento y defectos sin afirmar 60 FPS por anticipado. 7. Diomar compara el resultado con la intención artística, aprueba o devuelve para corregir.

### Regla de expansión
No fabricar en masa sprites o mapas finales mientras el modelo visual de referencia siga cambiando. Sí se puede avanzar en lógica y diseño de niveles con recursos temporales identificados. Si el resultado no alcanza la intención, ajustar la muestra, no rebajar el estándar a todo el proyecto.

## Protocolo compartido de revisión

Gemini y Codex trabajan con archivos compartidos en el repositorio, no con supuesta memoria común. La capacidad de generar o editar imágenes depende del entorno y herramientas disponibles; si no existe, producir especificaciones o señalar el bloqueo, no sustituir por arte geométrico final.

### Evidencia de entrega
Cada tarea declara etapa, zona, sala, realidad, versión del modelo, escala, licencia/procedencia, archivos creados y pruebas. Guardar una captura de motor y, para animaciones, una tira de poses o preview. Estados: concept_only, draft, integrated, approved. Solo Diomar aprueba el cierre artístico. El registro mantiene defectos, prioridad y responsable.

### Revisión en dos niveles
Gemini comprueba coherencia estética, silueta y continuidad; Codex comprueba dimensiones, pivote, importación, timing, rendimiento y colisión. Ambos reportan limitaciones. No modificar canon, diseño de encuentros, geometría o reglas de combate sin autorización. Las referencias culturales se investigan por pueblo y contexto, no como estética indígena genérica.

## A01 · Aldea de Ceniza

Etapa 05 · Ficha artística territorial. Paleta propuesta: #36333B / #B46937 / #F4D29A


### Recorrido y narrativa
Casas destruidas, refugio bajo tierra, huertos secos y camino de los exiliados. Infancia en escenas jugables breves; el consejo elige al guerrero tras verlo defender a los sobrevivientes.


### Tratamiento visual
Brasas, humo bajo, tela rota, huertos secos; paleta ceniza y ámbar, refugio cálido.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: ruinas y refugios; Oculta: primeras señales del tributo, visibles pero aún inaccesibles. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Bestias hambrientas, saqueadores ficticios; enfrentamiento con un rastreador del pacto. M · Rastreador del Pacto / persigue ecos del refugiado


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## A02 · Umbral de las Terrazas

Etapa 06 · Ficha artística territorial. Paleta propuesta: #6B543A / #A98E58 / #7AC8CA


### Recorrido y narrativa
Terrazas agrícolas, canales, templo y cámaras de tributo. El guerrero oye a los dioses reír y descubre que sus promesas eran una mentira.


### Tratamiento visual
Terrazas, canales, estatuas y lluvia; contraluz dorado frente a conductos divinos fríos.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: canal seco; Oculta: plataforma y conductos divinos. Rota y Corrompida se reservan para retornos. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Guardianes pétreos; Custodio del Tributo: corte, ola y descarga resonante. P · Custodio del Tributo / corte, ola y descarga resonante M · Centinela de las Ofrendas / vigila un sello


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## A03 · Valle de las Flores

Etapa 07 · Ficha artística territorial. Paleta propuesta: #496E58 / #E7A1B7 / #F7DB82


### Recorrido y narrativa
Colinas florales, campos de polen, cuevas y jardines abandonados. Una comunidad conserva semillas pese a la enfermedad del suelo.


### Tratamiento visual
Praderas florales, polen, pétalos y oleadas de viento; verde y magenta contra tierra quemada.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: flores y pasos naturales; Oculta: conductos; Corrompida: raíces hostiles al retorno. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Insectos, plantas de emboscada, polinizador acorazado opcional. O · Polinizador Acorazado / alterna caparazón y raíces M · Espina Errante / emboscada anunciada


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## A04 · Aldea de los Caminos Secretos

Etapa 08 · Ficha artística territorial. Paleta propuesta: #234B42 / #83AD78 / #E8C78D


### Recorrido y narrativa
Cascadas, barrancos, talleres, consejo y viviendas ocultas. La alianza ya existe; aquí se restablece su comunicación y se discute el rumbo de la guerra.


### Tratamiento visual
Linternas, siluetas de aldeanos, puentes y vegetación nocturna; azules y luces cálidas.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: refugio protegido; Oculta: marcas de vigilancia divina en accesos exteriores. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Rastreadores del pacto fuera del poblado; interior sin combate. P · Verdugo del Pacto / asedia el acceso exterior, nunca el interior seguro O · Vigía sin Rostro / duelo en un santuario lateral


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## B01 · Selva de las Copas

Etapa 09 · Ficha artística territorial. Paleta propuesta: #1C4938 / #397F55 / #BDE09A


### Recorrido y narrativa
Dosel, troncos colosales, lianas, ruinas cubiertas y fondo de barranco. Los pueblos de la selva muestran cómo desaparecen las aguas de sus nacimientos.


### Tratamiento visual
Dosel monumental, lianas, aves y cascadas lejanas; verde húmedo y rayos solares.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: árboles y lianas; Oculta: pasarelas divinas; Rota: ramas suspendidas tras desbloqueo. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Felinos espectrales, aves de emboscada y guardián aéreo de persecución. P · Emisario de las Copas / persecución y duelo en altura M · Felino del Dosel / acecho entre ramas


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## B02 · Río de los Espejos

Etapa 10 · Ficha artística territorial. Paleta propuesta: #28536B / #6CB6BA / #E1D9A5


### Recorrido y narrativa
Rápidos, playas, cascadas, cuevas laterales y esclusas. Se demuestra que el agua se desvía hacia el cielo deliberadamente.


### Tratamiento visual
Reflejos animados, corriente, bancos de niebla y embarcaciones; turquesa y piedra oscura.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: rápidos; Oculta: canales invertidos; Rota: tramos de puente flotante. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Peces de corriente, serpientes y centinelas de compuerta. M · Centinela de la Compuerta / barrido de corriente


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## B03 · Lago de las Voces

Etapa 11 · Ficha artística territorial. Paleta propuesta: #243D59 / #5D8DAB / #F3D9A8


### Recorrido y narrativa
Orillas, islas, cavernas bajo el lago y poblado sumergido. Las voces de pueblos inundados contradicen las promesas divinas.


### Tratamiento visual
Islas reflejadas, ondas, luciérnagas y siluetas sumergidas; azul profundo y plata.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: lago; Oculta: corredores secos; Rota: orillas discontinuas. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Centinelas anfibios, espíritus del cauce, criatura lacustre opcional. O · Boca del Lago / embestida desde dos orillas


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## B04 · Pantano del Silencio

Etapa 12 · Ficha artística territorial. Paleta propuesta: #303B32 / #70865D / #C3A960


### Recorrido y narrativa
Humedal, lodo, niebla, raíces y ruinas hundidas. La corrupción deja de ser una anomalía lejana y amenaza refugios vivos.


### Tratamiento visual
Juncos, burbujas, niebla rasante y materia orgánica; verde ácido y violeta.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: lodo; Oculta: apoyos invisibles; Corrompida: raíces móviles y suelos falsos. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Insectos, cazadores ocultos, criaturas enraizadas; foco viviente opcional. P · Corazón del Fango / raíces resonantes y refugios móviles O · Reina del Foco / nidos corrompidos M · Cazador Enraizado / bloquea suelo firme


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## C01 · Páramos del Viento

Etapa 13 · Ficha artística territorial. Paleta propuesta: #596C65 / #A5BAA1 / #E7C6A0


### Recorrido y narrativa
Laderas, frailejones, nacimientos de agua y desfiladeros. Los guías de altura explican el costo de las tormentas retenidas.


### Tratamiento visual
Frailejones como referencia de paisaje, nubes bajas, hierbas al viento; ocres y gris frío.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: laderas; Oculta: corrientes ascendentes; Rota: fragmentos de puente. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Aves de ráfaga, guardianes de altura y bestias de embestida. O · Ave del Ventisquero Alto / ráfagas y picados M · Bestia de la Cumbre / embestida anunciada


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## C02 · Montañas del Trueno

Etapa 14 · Ficha artística territorial. Paleta propuesta: #343F59 / #7A8AA9 / #F3D76C


### Recorrido y narrativa
Crestas, cavernas de tormenta, riscos y torres de conducción. Un custodio convierte las tormentas en instrumentos de dominio.


### Tratamiento visual
Cordilleras en capas, relámpagos, lluvia oblicua y rocas; pizarra y blanco eléctrico.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: roca; Oculta: conductores; Rota: escalones suspendidos. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Bestias de roca, emisarios eléctricos; Custodio del Trueno con rayos locales y resonantes. P · Custodio del Trueno / torres de rayos y cambio preciso M · Emisario de la Tormenta / descarga lineal


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## C03 · Ciudad de las Escalinatas

Etapa 15 · Ficha artística territorial. Paleta propuesta: #645E59 / #BA9673 / #E6D4B2


### Recorrido y narrativa
Barrios, plazas, andenes, edificios y depósitos de tributo. Los registros revelan la magnitud de las vidas entregadas.


### Tratamiento visual
Escalinatas, plazas, mercados y luces distantes; piedra cálida y sombras azules.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: ciudad ocupada; Oculta: archivos y corredores; Corrompida: depósitos deformados. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Estatuas móviles, centinelas, recaudador acorazado. P · Recaudador Acorazado / escudos por realidad y plaza escalonada M · Capitán de las Escalinatas / patrulla de altura


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## C04 · Cavernas de los Minerales

Etapa 16 · Ficha artística territorial. Paleta propuesta: #282C40 / #647C9A / #86C6D2


### Recorrido y narrativa
Túneles, cristales, pozos verticales, lagunas y salas de extracción. El Worldblood no es mineral natural: atraviesa la roca desde otra realidad.


### Tratamiento visual
Cristales, destellos, polvo mineral y cavernas profundas; índigo y cobre.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: túneles; Oculta: redes de extracción; Rota: cristales suspendidos; Corrompida: vetas activas. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Excavadores, constructos y resonadores; guardián de la veta opcional. P · Señor de la Veta / pulsos minerales y plataformas quebradas O · Guardián de la Veta / núcleo oculto


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## D01 · Costa de las Mareas

Etapa 17 · Ficha artística territorial. Paleta propuesta: #326B7C / #82B7B0 / #E4C38C


### Recorrido y narrativa
Acantilados, playas, cuevas, puerto y canales. El guerrero devuelve a la alianza una vía marítima.


### Tratamiento visual
Olas, espuma, aves, barcos lejanos y marea; azul y arena luminosa.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: mareas; Oculta: muelles y rutas sumergidas; Rota: acantilados quebrados. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Crustáceos acorazados, guardianes de sal, aves costeras. M · Guardián de Sal / golpe de marea


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## D02 · Archipiélago de los Náufragos

Etapa 18 · Ficha artística territorial. Paleta propuesta: #31586C / #6E9B9C / #D6A96D


### Recorrido y narrativa
Islas de tamaños distintos, aldeas, faros ficticios y ruinas. Los pueblos isleños reclaman voz propia en la ofensiva.


### Tratamiento visual
Faros, tormentas marinas, velas y costas recortadas; azul noche y ámbar.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: islas; Oculta: rutas divinas sobre el mar; Rota: puentes discontinuos. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Aves, criaturas de arrecife y custodios de faro. P · Custodio del Faro / señales y embestidas entre islas O · Náufrago de la Tormenta / duelo en cubierta


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## D03 · Arrecife de los Susurros

Etapa 19 · Ficha artística territorial. Paleta propuesta: #24545E / #609C94 / #E4A189


### Recorrido y narrativa
Corales, túneles inundados, cuevas de aire y restos de embarcaciones. Se descubre una red de tributo que atraviesa el océano.


### Tratamiento visual
Cardúmenes, partículas suspendidas y caústicas; coral, turquesa y azul.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: agua; Oculta: pasajes secos; Corrompida: coral agresivo. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Depredadores, espectros y criaturas de coral. O · Coloso de Coral / brazos que cierran corredores M · Depredador del Arrecife / persecución breve


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## D04 · Abismo de la Marea Negra

Etapa 20 · Ficha artística territorial. Paleta propuesta: #131E32 / #294659 / #75D1CA


### Recorrido y narrativa
Fosas, columnas bioluminiscentes y corrientes oscuras. La alianza corta una fuente de poder del firmamento.


### Tratamiento visual
Abismo negro, bioluminiscencia, fauna lejana y corrientes; negro azulado y cian.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: roca abisal; Oculta: tuberías divinas; Corrompida: corrientes de daño anunciado. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Criaturas abisales, guardianes pesados; Guardián de las Aguas. P · Guardián de las Aguas / anclajes, corrientes y golpes entre planos M · Custodio del Conducto / protege refugio


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## E01 · Desierto de los Huesos

Etapa 21 · Ficha artística territorial. Paleta propuesta: #74543C / #C69B60 / #F2D8A0


### Recorrido y narrativa
Dunas, salares, cañones, ruinas y caravanas. Se revela una ruta histórica ficticia de transporte del tributo.


### Tratamiento visual
Dunas móviles, polvo, espejismos y ruinas al horizonte; naranja, marfil y sombras violetas.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: arena; Oculta: caminos enterrados; Rota: puentes de sal; Corrompida: remolinos señalados. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Excavadores, espectros de arena y constructos. P · Custodio de la Sed / arena móvil y refugios por realidad M · Excavador de Hueso / emerge con aviso


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## E02 · Oasis de la Luna

Etapa 22 · Ficha artística territorial. Paleta propuesta: #28304F / #53768B / #DCC8A4


### Recorrido y narrativa
Manantiales, jardines nocturnos, observatorio ficticio y ruinas. Los habitantes custodian pruebas de que los dioses pueden ser contradichos.


### Tratamiento visual
Palmeras, reflejos lunares, agua quieta y estrellas; azul nocturno y plata.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: oasis; Oculta: reflejos de puertas; Rota: fragmentos de observatorio. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Cazadores de sombra y custodios nocturnos. O · Espejo Nocturno / reflejo que repite ataques


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## E03 · Bosques del Sur

Etapa 23 · Ficha artística territorial. Paleta propuesta: #354A45 / #9B794F / #D9B780


### Recorrido y narrativa
Bosque templado, cascadas frías, troncos y aldeas dispersas. Una parte de la alianza defiende sus hogares sin abandonar su identidad.


### Tratamiento visual
Bosques australes, lluvia fina, musgo y bruma; verdes oscuros y claros cálidos.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: bosque; Oculta: marcas de vigilancia; Rota: raíces y troncos suspendidos. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Criaturas de musgo, guardianes y rastreadores. M · Rastreador del Musgo / emboscada de tronco


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## E04 · Confines del Hielo

Etapa 24 · Ficha artística territorial. Paleta propuesta: #394E66 / #91B5C5 / #EDF5F3


### Recorrido y narrativa
Glaciares, cavernas azules, ventisqueros y crestas. Los pueblos de los extremos muestran el alcance continental de la traición.


### Tratamiento visual
Nieve, auroras, ventiscas y capas de glaciares; blanco, azul y luces verdes.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: hielo; Oculta: pasajes protegidos; Rota: placas separadas. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Bestias de escarcha, custodios de nieve; guardián del ventisquero opcional. P · Custodio de la Noche Blanca / puentes frágiles y viento O · Guardián del Ventisquero / avalancha señalizada M · Bestia de Escarcha / carga corta


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## F01 · Puerta de los Ancestros

Etapa 25 · Ficha artística territorial. Paleta propuesta: #342C3D / #836D78 / #D7B38A


### Recorrido y narrativa
Cavernas, umbrales, patios de memoria y espacios de tránsito ficticios. Los muertos conservan su voz; no todos los seres sagrados sirven al pacto.


### Tratamiento visual
Piedra monumental, polvo, sombras de ancestros y luces bajas; gris y oro apagado.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: cavernas; Oculta: puertas de tránsito; Rota: pasos entre cámaras. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Custodios del tránsito y ecos; guardián de entrada negociable o combatible según guion. O · Custodio del Umbral / desafío pactado, no obligatorio M · Eco del Portón / bloquea un ramal


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## F02 · Río de los Muertos

Etapa 26 · Ficha artística territorial. Paleta propuesta: #30283D / #754B62 / #A7B9C9


### Recorrido y narrativa
Cauce oscuro, embarcaderos, orillas partidas y cavernas. El guerrero recupera nombres que el sistema trataba como cifras.


### Tratamiento visual
Corriente de almas, embarcaciones y luces en ambas orillas; azul espectral y rojo tenue.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: cauce; Oculta: trayectorias de almas; Rota: apoyos partidos. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Guardianes de paso, ecos hostiles, barquero antagonista ficticio. P · Barquero del Tributo / orillas alternas y zonas resonantes M · Guardián del Vado / barrido del paso


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## F03 · Ciudad de las Almas

Etapa 27 · Ficha artística territorial. Paleta propuesta: #3A3049 / #867795 / #E3CBB0


### Recorrido y narrativa
Plazas imposibles, barrios de memoria y recintos de confinamiento. Las víctimas revelan cómo se extrae su fuerza para los dioses.


### Tratamiento visual
Ciudad de siluetas, ventanas de almas y cadenas lejanas; púrpura y ámbar mortecino.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: ciudad de almas; Oculta: archivos del pacto; Corrompida: celdas orgánicas. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Recolectores, carceleros y ecos; Recaudador de Almas. P · Recaudador de Almas / jaulas y ataques a ecos O · Carcelero de los Nombres / cadenas entre planos


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## F04 · Raíz del Mundo

Etapa 28 · Ficha artística territorial. Paleta propuesta: #382C32 / #765242 / #A7B87A


### Recorrido y narrativa
Cavernas orgánicas, raíces gigantes y corrientes rojas. El flujo enlaza todos los dominios; el poder divino depende de él.


### Tratamiento visual
Raíces colosales, savia luminosa y pulsos; marrón profundo y rojo orgánico.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: raíces; Oculta: conductos; Rota: puentes partidos; Corrompida: pulso resonante. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Raíces vivientes, guardianes, Custodio del Flujo. P · Custodio del Flujo / anclajes vivos y terreno que se deforma M · Nudo Viviente / cierra un corredor


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## G01 · Escaleras del Cielo

Etapa 29 · Ficha artística territorial. Paleta propuesta: #57759A / #B6D1DF / #F4DDA0


### Recorrido y narrativa
Islas flotantes, nubes, columnas y rutas ascendentes. Por primera vez la alianza alcanza el territorio de los dioses.


### Tratamiento visual
Nubes en capas, estructuras suspendidas, aves gigantes; blanco, celeste y oro.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: islas; Oculta: apoyos; Rota: columnas suspendidas. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Aves divinas, centinelas alados y guardianes de ascenso. P · Centinela del Ascenso / picados y plataformas suspendidas M · Vigía Alado / bloquea una estación


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## G02 · Palacio de las Lluvias

Etapa 30 · Ficha artística territorial. Paleta propuesta: #314F70 / #749DBB / #D8E8E5


### Recorrido y narrativa
Canales suspendidos, depósitos, torres y salones de tormenta. Las reservas llenas demuestran que la sequía fue una elección divina.


### Tratamiento visual
Depósitos de lluvia, canales aéreos, tormentas distantes; azul eléctrico y plata.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: palacio; Oculta: controles; Rota: depósitos partidos; Corrompida: agua roja. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Guardianes de nube, relámpagos; deidad ficticia de la lluvia con ataques entre planos. P · Soberano de las Lluvias / reservas, rayos y descargas resonantes M · Capitán de las Nubes / ráfagas cortas


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## G03 · Reino de la Luna

Etapa 31 · Ficha artística territorial. Paleta propuesta: #272B51 / #7978AB / #E8DFCD


### Recorrido y narrativa
Cráteres, jardines nocturnos, templos de sombra y espejos. Se descubre que incluso entre los dioses hay desacuerdos sobre el pacto.


### Tratamiento visual
Cráteres, jardines nocturnos, reflejos y fases de luz; plata y violeta.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: luz lunar; Oculta: reflejos; Rota: fases discontinuas. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Reflejos hostiles, custodios lunares, regente lunar propuesto. O · Regente Lunar / duelo opcional o diálogo


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## G04 · Jardín de las Estrellas

Etapa 32 · Ficha artística territorial. Paleta propuesta: #24244A / #6262A0 / #EACB94


### Recorrido y narrativa
Puentes luminosos, vacío, observatorios y constelaciones ficticias. Las estrellas guardan rutas entre dominios y rastros de antiguas rupturas.


### Tratamiento visual
Jardines suspendidos, estrellas, polvo cósmico y constelaciones; índigo y oro.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: puentes; Oculta: trayectorias; Rota: fragmentos; Corrompida: luz deformada. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Seres de luz fragmentada y guardianes de vacío. P · Pastor de Estrellas / trayectorias y vacíos entre realidades O · Constelación Rota / reto de orientación y combate M · Custodio del Vacío / bloquea un enlace


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## H01 · Forja del Sol

Etapa 33 · Ficha artística territorial. Paleta propuesta: #512D2D / #C36A35 / #FFDF83


### Recorrido y narrativa
Hornos monumentales, templos solares, conductos y patios incandescentes. El guerrero encuentra la conversión de vidas en poder divino.


### Tratamiento visual
Sol monumental, hornos, llamaradas, cenizas y calor; oro, rojo y negro.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: forja; Oculta: fuente del combustible; Rota: hornos abiertos; Corrompida: fuego rojo. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Constructos incandescentes, custodios solares; deidad solar ficticia. P · Soberano Solar / hornos, calor anunciado y núcleo expuesto M · Herrero del Tributo / golpes de forja


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## H02 · Palacio de los Dioses

Etapa 34 · Ficha artística territorial. Paleta propuesta: #3C374E / #A58D69 / #F4DDB3


### Recorrido y narrativa
Salones, patios, balcones y cámaras de deliberación. El guerrero alcanza el lugar desde donde vio la burla; los pueblos sostienen la ofensiva.


### Tratamiento visual
Salones inmensos, estatuas, telas, luces ceremoniales ficticias; oro frío y mármol.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Manifiesta: palacio; Oculta: vigilancia de los pueblos; Rota: alas colapsadas; Corrompida: poder desbordado. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Guardia divina, emisarios y regentes; duelos principales por ala según presupuesto. P · Regente de los Pactos / barreras y juramentos rotos P · Señor del Trono / duelo en alas del palacio M · Capitán Divino / defensa de una puerta


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## H03 · Mundo Quebrado

Etapa 35 · Ficha artística territorial. Paleta propuesta: #36314A / #887D9F / #D6C4E6


### Recorrido y narrativa
Restos suspendidos de territorios visitados, vacíos y arquitectura invertida. La caída del sistema revela el daño que podría provocar una venganza sin control.


### Tratamiento visual
Islas fracturadas, ruinas suspendidas, grietas y partículas invertidas; contraste de blanco y negro.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Rota como base; Manifiesta y Oculta en fragmentos; Corrompida en focos. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Ecos fracturados, versiones alteradas de guardianes; encuentro de ruptura. P · La Ruptura / geometría fragmentada y ataques cruzados O · Ángel de la Herida / Sangre de Ángel, prueba de hasta cinco planos M · Eco del Elegido / refleja un patrón aprendido


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## H04 · Corazón del Worldblood

Etapa 36 · Ficha artística territorial. Paleta propuesta: #381E2A / #9B3D4A / #F5B3A0


### Recorrido y narrativa
Corrientes rojas, núcleo del pacto y arquitectura divina deshecha. La venganza llega a su objetivo y el guerrero decide qué hacer con el poder.


### Tratamiento visual
Anillos pulsantes, ríos de Worldblood y siluetas imposibles; carmesí y vacío oscuro.  Construir un hito panorámico, una zona de transición y un espacio de combate o puzle según el plano aprobado. Fondo remoto, medio y cercano separados; props y animaciones ambientales exportados por separado.


### Realidades locales
Cuatro realidades fundamentales; quinta solo en desafío opcional si se aprueba. Mantener anclajes y registrar qué geometría cambia; las variantes no previstas quedan pendientes.


### Actores y encuentros
Custodios finales, ecos resonantes; encuentro final con fases legibles. P · Último Custodio / defensa final y apertura del núcleo O · Sombra del Trono / desafío de memoria tras descubrir sus condiciones


### Entrega y prueba
Tiles y bordes propios, props, capas de fondo, sprites y clips de cada encuentro asignado. Captura comparativa de realidades a escala de juego; comprobar suelo legible, avisos y rutas. El plano y el catálogo del Plan Maestro determinan la geometría y los ataques.


## Pipeline de producción

Gemini y Codex deben leer el mismo contrato. No hay comunicación automática entre asistentes.


### 1 · Preparar
Leer GDD, Plan Maestro y esta biblia. Identificar etapa, zone_id, room_id, perfil de escala aprobado, commit, versión de motor, geometría y referencias. Registrar supuestos y dependencias.


### 2 · Diseñar
Gemini propone tres siluetas o un estudio de composición cuando sea necesario; Diomar elige. Entregar modelo, paleta y prueba de una animación o fondo antes de fabricar el lote. No confundir concepto con asset.


### 3 · Producir
Crear PNG nativo con alfa, celdas uniformes por hoja, orden de izquierda a derecha, pivote constante y manifest. Verificar cada frame; conservar fuente editable y procedencia cuando estén disponibles. No inventar licencias ni atribuciones.


### 4 · Integrar
Codex revisa archivos, importa, configura SpriteFrames o AnimationPlayer, anclajes, capas, señales y sincronización con estado. No modificar hitboxes por intuición visual. Si no puede ejecutar Godot, declarar pruebas pendientes.


### 5 · Aprobar
Diomar revisa captura y video o ejecución real. Estados concept_only, draft, integrated, approved. Solo approved se considera arte final; el repositorio mantiene pendientes explícitos.


## Instrucciones y aceptación

Plantilla que se usa en cada tarea de arte o integración.


### Brief para Gemini
Lee ART_BIBLE.md y la ficha de zona del Plan Maestro. Crea [asset_id] para [zone_id/room_id], perfil B (A solo para diagnóstico), realidad [estado]. Respeta modelo aprobado, paleta, coordenadas y silueta. Entrega PNG RGBA nativo, capas o spritesheet, manifest y preview. Si solo puedes entregar concepto, marca concept_only. No cambies geometría ni inventes símbolos culturales.


### Brief para Codex
Lee AGENTS.md, ART_BIBLE.md y manifest. Inspecciona escena, código y versión de Godot. Integra solo assets de la tarea, valida pivote, escala, frames, capas y estado. Conserva lógica de combate y geometría. Ejecuta pruebas disponibles; registra archivos, resultados y pendientes.


### Aceptación
PNG sin halo ni fondo accidental; celdas y pivotes consistentes; bucles sin salto; rutas y avisos distinguibles; capas sin costuras cuando repiten; cambio de realidad sin parpadeo ni pérdida de fase; comparación a tamaño real y revisión con opciones de reducción de efectos.


### Cultura y trazabilidad
Registrar pueblo, fuente, contexto y diferencia ficción/documentación. No presentar antagonistas originales como descripciones de deidades reales. Investigar con fuentes y voces comunitarias cuando se utilicen nombres o expresiones específicas. No entregar material de procedencia dudosa como aprobado.