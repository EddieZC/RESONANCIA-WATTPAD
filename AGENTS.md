# MEMORIA DEL PROYECTO — RESONANCIA

## Qué es este repositorio

Bóveda de Obsidian (`.obsidian/`) con la novela **"RESONANCIA: El Último Asiento
Frente a la Arena"**, una novela ligera en español con estilo anime/Wattpad
(ciencia ficción, romance lento, drama adolescente, comedia slice-of-life,
misterio galáctico y acción progresiva).

No hay código: solo Markdown, imágenes de referencia y la biblia narrativa.
La carpeta `BIBLIA DE LA NOVELA` es la fuente de verdad. Los capítulos están
organizados en carpetas por arco.

## Estructura

- `BIBLIA DE LA NOVELA/` → 00 cómo usar · 01 concepto y tono · 02 personajes
  principales · 03 secundarios · 04 mundo/Arena/Resonancia · 05 resumen de arcos
  · 06 índice de capítulos · 07 guía para generar capítulos con IA ·
  08 continuidad y pendientes.
- `ARCO 1 … ARCO 10/` → capítulos en Markdown, un archivo por capítulo.
- `Utilidades/` → scripts de QA: `auditar-duplicados.ps1` (detecta calcos y
  desajustes de formato) y `contar-palabras.ps1` (recuentos y sincronía con
  `09`). Ejecutar el primero **antes** de dar por publicado un capítulo.
- `PLAN DE REVISION E IMPLEMENTACION - ARCOS 1 A 4.md` → auditoría completa de
  los capítulos 1–32 con 109 hallazgos y el plan de corrección por fases.
- Imágenes PNG sueltas en la raíz (referencias visuales).

## Canon esencial

- **Ren Aizaki (18)**: reservado, observador, evita destacar; sabe pelear y
  oculta su nivel. Resonancia anómala (lectura bloqueada). Su frase guía:
  "Si lo hago grande, luego esperan que lo repita." Nunca debe volverse
  arrogante ni presumido.
- **Aoi Kanzaki (18)**: amiga de infancia, frontal, cariñosa y mandona,
  perceptiva; lee emociones y detecta mentiras. Celosa por miedo, no por orgullo.
  Entra a la casa de Ren sin tocar y usa la ventana.
- **Lyra (~18-19)**: alienígena observadora, curiosa, directa, socialmente
  torpe; no entiende costumbres humanas (no sabe fumar). Oculta información por
  un bloqueo. Compatibilidad anómala con Ren, superior a todo registro.
- **Familia**: Takumi (padre, "Control antes que fuerza"), Miyako (madre, centro
  emocional), Yui (13, hermana gamer y sarcástica). Son el ancla humana.
- **Secundarios**: Mika (mejor amiga de Aoi, humana seleccionada, alivio
  cómico; molesta a Ren pero es leal a Aoi), Haru Senda (genio gamer), Daichi y
  Mateo (combatientes humanos), madre/abuela de Aoi, representante enmascarado
  de la Arena.
- **Mundo**: la Tierra es Civilización Emergente Nivel 0. La Luna es una
  fortaleza artificial que guarda el Corazón del Meteorito. La Arena no es un
  torneo: evalúa y, en secreto, busca al sucesor del Último Observador. La
  Resonancia nace de voluntad, emoción, experiencia, instinto, decisiones y
  vínculos; siempre tiene un costo.
- **Estructura**: 10 arcos / 88 capítulos / 4 sagas, con epílogo que abre una
  secuela en la Universidad Intergaláctica de Resonancia.

## Canon congelado (Fase 0 de revisión, arcos 1–4)

Decisiones tomadas y **cerradas**. El detalle está en `08` §8 y `04`. No
reabrir sin registrar el motivo.

- **Llavero**: Aoi conserva el gato y Ren la estrella desde el festival (cap. 7).
  En el cap. 31 hay un traspaso explícito en página (Aoi le da la estrella a
  Ren y se queda el gato).
- **Título del cap. 16**: "La Derrota que Duele de Verdad" (la primera derrota
  ya fue la de Daichi, cap. 13). Actualizado en `05`, `06`, `09` y en el nombre
  del archivo.
- **Comillas**: siempre rectas `"`. Las tipográficas `“ ”` quedan prohibidas.
- **Chat**: un solo formato, `**Nombre:** _texto_`.
- **Separadores**: `---` entre capítulos y tras el encabezado; `***` entre
  escenas dentro de un capítulo. Guion corto `-` en los encabezados, nunca
  raya.
- **Números**: coma decimal (`0,9 %`) y siempre espacio antes de `%`.
- **POV**: el cap. 24 es la única excepción registrada (Lyra y el consejo), y
  queda anotado en `04` y `08`.
- **Calendario**: Día absoluto 1 = lunes; Arena Día 1 = sábado;
  `Arena Día N = Día absoluto N + 12`. Ver `08` §9.
- **Plano de la Arena**: "anillo N" para las gradas (menor = más cerca del
  centro), "piso N" para la estructura bajo las gradas. Nunca usar "nivel"
  para las dos cosas. Ver `04` §EL PLANO DE LA ARENA.
- **Densidad de estilo**: techos medibles en `07` (p. ej. "Como si…" ≤ 2,5
  por capítulo; 0 bloques de diálogo de 3+ líneas repetidos).

## Reglas de escritura

- Tercera persona limitada centrada en Ren; cambios de POV solo si aportan.
- Capítulo normal 1800–2500 palabras; importante 2500–3500; final de arco
  3500–4500; prólogo 1000–1800; epílogo 1200–2200.
- Diálogos rápidos y con voz propia; descripciones cinematográficas; frases
  cortas para impacto; humor natural; cierre con gancho (no solo "Continuará").
- Cada capítulo debe cumplir al menos 3 objetivos: avanzar trama, desarrollar
  personaje, mostrar regla del mundo, fortalecer vínculos, generar misterio,
  preparar conflicto o resolver algo previo.
- El romance crece lento y no se resuelve antes del final; el triángulo
  Ren/Aoi/Lyra no es el centro de la historia.
- Toda pelea cuenta algo; Ren gana por observación, patrones, estrategia y
  control, no por gritar más fuerte.
- No revelar todos los misterios pronto: cada respuesta abre otra pregunta.
- Respetar la personalidad de cada personaje (no hacer a Aoi sumisa, a Takumi
  hablador, a Miyako despistada, a Yui inútil).

## Estado actual (revisado)

- Biblia completa (00–09). El índice `06` es la versión vigente y limpia de los
  arcos 1–3 (24 capítulos escritos).
- Capítulos 1 y 2 reescritos y ajustados. Cap. 1: 2.313 palabras; cap. 2:
  2.169. Correcciones de continuidad: Aoi despierta a Ren y Mika se suma al
  trayecto, examen anunciado, 31 minutos, escena del profesor desde ambos POV,
  horas unificadas (clases hasta las 4:30 p.m., luna a las 7:40 p.m.), visita
  de Mika de 5:00 a 6:40 p.m., y "Resonancia" y "Compatibilidad" retiradas del
  protocolo del cap. 1. Semillas emocionales: la mano de Ren tiembla después
  de atrapar el estuche, evita un callejón por un accidente de hace dos años y
  el juego de Yui sufre un glitch con la arena y una voz; Aoi ve el temblor y
  recuerda "la noche del accidente", teme que su abuela no la reconozca y Mika
  la apoya. La cronología de los caps. 1–2 y el plan del cap. 2 se integraron
  en `05 - Resumen de arcos.md` y `06 - Índice de capítulos.md`. Mika queda
  definida como mejor amiga de Aoi.
- **Arco 1 (9 capítulos, 1–9):** el cap. 3 siembra el video del callejón que
  se menciona en el 4 y el 8. El cap. 4 lo desarrolla: el video circula como
  "El humano que no pelea", Ren aparece "SIN CLASIFICAR" en la tabla I.R. y el
  sistema registra su perfil al 0,9 %. El cap. 5 cierra con "SINCRONIZACIÓN:
  1.1 %" en el teléfono de Ren, que no lo ve. El cap. 6 fija el sábado tras la
  alerta del viernes: Aoi teme por su abuela, la fila de Ren parpadea en la
  tabla I.R. y el teléfono sube a 1.4 %. El cap. 7 es domingo (festival); el 8,
  lunes-martes, cierra con el teléfono en 1.7 %; el 9, miércoles, con
  "CONFIRMACIÓN ACEPTADA" y "EVALUACIÓN APROBADA". La mudanza se cierra en el
  8 (la empresa congela el traslado). El cap. 9 termina con "EVALUACIÓN
  APROBADA" y sin revelar el nombre de Ren: el sistema solo lo presiente.
- **Arco 2 (7 capítulos, 10–16):** Mika queda conectada como la mejor amiga
  de Aoi y también seleccionada. Los caps. 12, 13 y 16 recibieron dos pasadas
  de expansión (13 y 16 quedaron en ~1.300). La cronología del arco está
  integrada en `05` y `06`.
- **Arco 3 (8 capítulos, 17–24):** Mika sigue siendo la mejor amiga de Aoi;
  Lyra queda presentada como observadora. Revisión final del Arco 3: corregidos
  el "sin hablar" del cap. 23, el 91 % del 22, la conversación duplicada del
  21, el typo "species" del 19 y la transición Mika/Aoi del 20.
- **Escritos con prosa real:** Arco 1 (9 capítulos, 1–9), Arco 2 (7 capítulos,
  10–16), Arco 3 (8 capítulos, 17–24) y Arco 4 (8 capítulos, 25–32: 1.954,
  1.989, 1.960, 1.897, 2.080, 1.954, 2.162 y 2.659 palabras). Los arcos 5–10
  tienen prompts listos, pendientes de prosa: Arco 5 (33–40), Arco 6 (41–48),
  Arco 7 (49–56), Arco 8 (57–65), Arco 9 (66–81) y Arco 10 (82–88), cada uno
  en su carpeta `_prompts/`. La estructura completa queda en **88 capítulos**.
- **Biblia sincronizada**: `05 - Resumen de arcos.md` resume los arcos 1–4 con
  su contenido real y los esquemas de los arcos 5–10; `06 - Índice de capítulos.md`
  es el índice vigente y limpio, capítulo por capítulo; `09 - Lista de capítulos
  vigente.md` lista los 32 capítulos escritos y los prompts de los arcos 5–10.
- **Arco 5 (33–40):** 8 capítulos con prompts en
  `ARCO 5 - EL ULTIMO ASIENTO/_prompts/`. Pendiente de prosa.
- **Arco 6 (41–48):** 8 capítulos con prompts en
  `ARCO 6 - EL DESPERTAR/_prompts/`. Pendiente de prosa.
- **Arco 7 (49–56):** 8 capítulos con prompts en
  `ARCO 7 - ECOS DEL PASADO/_prompts/`. Pendiente de prosa.
- **Arco 8 (57–65):** 9 capítulos con prompts en
  `ARCO 8 - EL HEREDERO DEL VACIO/_prompts/`. Pendiente de prosa.
- **Arco 9 (66–81):** 16 capítulos con prompts en
  `ARCO 9 - LA GUERRA POR LA LUNA/_prompts/`; es el arco más amplio por ser el
  clímax de acción. Pendiente de prosa.
- **Arco 10 (82–88):** 7 capítulos con prompts en `_prompts/`; es el arco más
  corto por ser el cierre reflexivo. Pendiente de prosa.
- `08 - Guía para la Continuidad y pendientes.md` quedó actualizado al cap. 32.
- La carpeta `Registro de Continuidad/` ya existe: una ficha por capítulo,
  generada con `Utilidades/generar-registro-continuidad.ps1`.
- Formato **normalizado** en los 32 capítulos: encabezado de 3 líneas + `---`,
  separadores de escena con `***`, comillas rectas, chat en `**Nombre:** _texto_`,
  coma decimal, cierre `Continuará…`. La auditoría
  (`Utilidades/auditar-duplicados.ps1`) da **0 problemas de formato y 0 bloques
  de diálogo duplicados**. Los nombres de archivo de los capítulos y de la
  biblia llevan tildes.

- **Revisión de continuidad de los prompts 5–10:** se corrigieron las
  revelaciones repetidas (el Arco 6 ya no repite el propósito revelado en el
  Arco 4), la segunda traición de Lyra (siguió reportando después del cap. 27),
  el mapa del Arco 9 (fortaleza → Corazón → batalla final), la despedida única
  de la Tierra (cap. 65) y el reparto de muertes (Ryo sobrevive herido en el 70;
  Daichi muere redimiéndose en el 75). El Arco 10 ya no destruye la Arena otra
  vez: desmonta el sistema que genera las Arenas. Se fijaron Ryo Tanaka, Daichi,
  el Administrador como antagonista final, el Primer vs. Último Observador, el
  Vacío como fuerza sin facción, el coste de memoria de la Resonancia y la
  compatibilidad 97–99 % como pista, no como romance. Se actualizaron 04, 05,
  06, 07, 08 y 09; los caps. 46 y 65 se renombraron a "El Sueño de la Guerra" y
  "Comienza la Guerra". La longitud objetivo quedó en 1.500–2.200 (normal en
  los arcos 1–4), 1.800–2.500 (normal en los arcos 5–10), 2.200–3.200
  (importante) y 3.000–4.000 (final de arco). En la segunda pasada
  se cerraron la compatibilidad 97–99 % como ancla (cap. 86), la sincronización
  al 100 % (cap. 43), el símbolo como cicatriz (cap. 88), el papel técnico de
  Yui (cap. 74) y el acceso de Daichi (cap. 47).
- **Revisión final de los prompts 5–10 (implementada):** se corrigieron el
  fragmento del Primer Observador frente al puesto del Último (cap. 79), la
  secuencia del Administrador (79), la IA duplicada (52/61), la cicatriz
  prematura y el Riesgo Universal provisional (53), el sueño repetido (50), la
  esperanza pública prematura (33), el viaje de Aoi en nave (83/86/88), la Arena
  local frente a la red de Arenas (81/85/87), la recuperación de la memoria
  (58/84/88), las tres condiciones de la Resonancia Total (78), el uso del Vacío
  como contención/redirección (74), la familia de Daichi como rehén (75), la
  subida de sincronización (43), la Fase 05 — Guerra (66) y el sellado del Vacío
  (80).

## Pendientes de canon

- Nombre de la madre y de la abuela de Aoi.
- Nombre de la civilización y facción de Lyra.
- Reglas de la Resonancia Total y costos del Vacío.
- Historia del Primer Observador.
- Detalles de la secuela (Universidad, nueva amenaza).

## Cómo trabajar aquí

1. Antes de escribir, leer 01, 02, 04, el arco correspondiente en 06 y el
   capítulo anterior.
2. Mantener continuidad de edades, lesiones, información que cada personaje
   conoce y secretos que el lector aún no debe saber.
3. Al terminar un capítulo, actualizar el estado de continuidad (crear
   `Registro de Continuidad/` si se va a usar ese flujo).
4. Escribir en español con tildes correctas y respetar el estilo Wattpad/anime.
