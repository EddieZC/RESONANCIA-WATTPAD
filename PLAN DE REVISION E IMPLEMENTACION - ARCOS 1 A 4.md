# PLAN DE REVISIÓN E IMPLEMENTACIÓN — ARCOS 1 A 4

> **Alcance:** capítulos 1–32 (arcos 1–4) + biblia (00–09) + `AGENTS.md`.
> **Fuera de alcance:** arcos 5–10 (solo prompts), que se revalidarán al escribir.
> **Estado del documento:** plan aprobado para ejecutar por fases. Cada fase deja
> el repositorio en estado coherente (texto + biblia + contadores).

---

## 0. MÉTODO

Se auditaron:

- **32 capítulos** leídos íntegros (no por muestreo).
- **10 archivos de biblia** cotejados contra el texto escrito.
- **Auditoría automática** de: encabezados, comillas, separadores de guion,
  cierres, decimales y porcentajes, y **duplicación literal de bloques de
  diálogo** (ventanas de 3 y 4 líneas, cruce de capítulos).
- **Conteos de palabras** recalculados con la misma métrica de `09`.

Toda referencia de este plan usa `archivo:línea` para poder delegar el trabajo
sin releer.

---

## 1. VEREDICTO

**La estructura de arcos 1–4 está bien diseñada. La redacción está por debajo
del estándar que la propia biblia exige.**

La arquitectura es sólida y no necesita rediseño:

- Los cuatro arcos escalan correctamente (misterio → sistema → personaje →
  conspiración).
- La siembra/pago de semillas está casi perfecta: estuche (1) → video (3) →
  viralización (4); estuche (1) → regalo (7) → promesa (31) →回去了 (80/88);
  tabla I.R. (4) → "SIN CLASIFICAR" (6) → "SUJETO R" (22) → "heredero" (32).
- La escalada de revelaciones respeta la regla de "cada respuesta abre otra
  pregunta".
- Los cierres de arco (9, 16, 24, 32) funcionan.

Los problemas son de **ejecución**, no de diseño:

| Severidad | Cantidad | Tipo |
|---|---|---|
| **P0 — Bloqueante** | 6 | Ruptura de cuarta pared, dos calcos de bloque completo, contradicción de llavero, bloque duplicado dentro del cap. 12, cronología contradictoria |
| **P1 — Alto** | ~55 | 20 duplicaciones literales de diálogo, formato inconsistente (comillas/chat/separadores), spoiler temático ("OBSERVADOR"), espacial y geografía inconsistentes, 12 problemas de canon puntual |
| **P2 — Medio** | ~75 | 6 tics de estilo medidos (≈ 330 ocurrencias), longitudes fuera de rango, sensorialidad plana, 4 info-dumps, 3 cierres con el mismo dispositivo |
| **P3 — Bajo** | ~25 | Metadocumentación, nombres de archivo, acentos en la biblia, tildes y paréntesis |

**Hallazgo transversal dominante:** la novela está **bien planificada y mal
ejecutada en el tramo calco**. El 63 % de los problemas de la saga 1 son
**repeticiones** (bloques copiados,tic repetidos, cierres calcados,
formato sin unificar). Eso es una buena noticia: se arregla con edición
dirigida, no con rediseño.

**Estimación de trabajo:** 5 fases, ~10–12 sesiones de implementación
(~1.500–2.000 palabras nuevas, ~3.000 palabras a reescribir, 32 archivos
tocados + 10 de biblia).

---

## 2. MÉTRICAS MEDIDAS

### 2.1 Longitud por arco (objetivo declarado: 1.500–2.200)

| Arco | Capítulos | Rango real | Total | Objetivo | Estado |
|---|---|---|---:|---|---|
| 1 | 1–9 | 1.144 – 2.313 | 14.144 | 1.500–2.200 | ⚠ 5 caps. por debajo (3, 6, 9, 7, 8) |
| 2 | 10–16 | 1.088 – 1.325 | 8.707 | 1.500–2.200 | ❌ **los 7 por debajo** |
| 3 | 17–24 | 1.504 – 1.688 | 12.307 | 1.500–2.200 | ✅ |
| 4 | 25–32 | 1.897 – 2.659 | 16.655 | 1.800–2.500 | ✅ (32 excede: final de arco) |

**Conclusión:** el Arco 2 está sistemáticamente por debajo del mínimo. No es un
problema de "relleno": es que **faltan escenas obligatorias**. El Arco 2 tiene
7 capítulos para la misma cantidad de revelaciones que el Arco 4 tiene en 8.
Faltan: la estructural del barrio (reactores y panfletos), la primera prueba de
Ren, la **perspectiva de un evaluador alienígena**, y una escena deelectrificación
del protocolo. Detalle en §4.

### 2.2 Tics de estilo (32 capítulos)

| Patrón | Ocurrencias | Media/cap | Objetivo |
|---|---:|---:|---:|
| `Como si…` | 149 | 4,7 | ≤ 2,5 |
| `Demasiado + adjetivo` | 56 | 1,8 | ≤ 1,2 |
| `por primera vez` | 27 (en 27 caps.) | 0,8 | ≤ 0,4 |
| `…en el pecho` (presión) | 30 | 0,9 | ≤ 0,5 (motivo, no tic) |
| `—Lo sé.` | 37 | 1,2 | ≤ 0,8 |
| `—¿Por qué?` | 26 | 0,8 | ≤ 0,6 |
| `—No lo sé.` | 20 | 0,6 | ≤ 0,5 |
| `—Mentira.` | 16 | 0,5 | ≤ 0,4 |
| `Ren no respondió` | 15+ | — | ≤ 8 |

### 2.3 Formato

| Elemento | Estado |
|---|---|
| Bloque de encabezado | 22/32 con `---`; **10 sin él** (17, 18, 25–32) |
| Cierre | `Continuará…` plano en 31; **cap. 3 usa `**Continuará…**`** |
| Cierre de arco | `**FIN DEL ARCO N.**` correcto en 9, 16, 24, 32 |
| Comillas | **3 sistemas conviviendo**: `"` rectas (caps. 1–3, 5, 7–18, 22–24), `“ ”` tipográficas (19–21, 25–32), y **mixtas dentro del mismo capítulo** (21, 22, 26, 27, 29, 30, 31, 32) |
| Chat | **3 formatos**: `**Aoi:** _texto_` (arcos 1 y 4), `Ren: "Estoy arriba."` (cap. 17), y mezcla negrita/cursiva |
| Separador de escena | `***` (caps. 17, 18, 27, 32) vs `---` (caps. 19–24) |
| Decimales | `"0.9 %"`, `"2.3 %"` (punto) vs biblia `0,9 %` (coma) |
| Porcentajes | `87%` sin espacio (cap. 14) vs `91 %` con espacio (cap. 22) |
| Rayas de diálogo | `—Texto` mayoritario; **7 casos** de diálogo partido en párrafos separados sin guion |
| Línea de arco | `## ARCO N - …` (guion) uniforme en los 32 ✅ |
| Línea de capítulo | `## Capítulo NN - Título` (guion) en 1–24, `## Capítulo NN — Título` (**raya**) en 25–32 ❌ |

---

## 3. DIAGNÓSTICO

### A. BLOQUEANTES (P0)

#### A1. Ruptura de cuarta pared — `Capitulo 27 - El Humano de Resonancia Anomala.md:59,61`

```
59: —Eso suena a una prueba de Arc 3.
61: —Es peor. —Lyra lo miró—. En Arc 3 podíamos fingir. Aquí no.
```

"Arc 3" es el nombre del arco de la novela. Un personaje nunca puede nombrarlo.
**Fix:** reescribir el par como "una prueba de las antiguas" / "en los
combates de antes podíamos fingir".

#### A2. Duplicación literal de 6+ líneas — cap. 18 ↔ cap. 19

`Capitulo 18:341-355` y `Capitulo 19:85-97` son **el mismo bloque**:

| cap. 18 (341) | cap. 19 (85) |
|---|---|
| —Porque no sabes fumar. | —Porque tú no sabes usarlo. |
| —Puedo aprender. | —Puedo aprender. |
| —No es una habilidad que debas aprender. | —No es una habilidad que debas aprender. |
| —Los humanos aprenden muchas habilidades inútiles. | —Los humanos aprenden muchas habilidades inútiles. |
| —Eso sí es verdad —dijo Mika. | —Eso es verdad —dijo Mika. |
| Ren le lanzó una mirada. | Ren le lanzó una mirada. |
| —Sigues sin ayudar. | —Sigues sin ayudar. |

La escena del cigarrillo (cap. 18) fue **recortada y pegada** en el cap. 19.
**Fix:** conservar la versión del cap. 18 (la del cigarrillo, que es la canónica
del canon de Lyra) y reescribir por completo la del cap. 19 con material nuevo
(la interrogación sobre cómo pelea Ren).

#### A3. Duplicación literal de 5 líneas — cap. 6 ↔ cap. 20

`Capitulo 6:157-169` y `Capitulo 20:179-191`, idéntico:

```
—Al menos eres honesto.
—Eso dicen.
—No, no lo dicen.
—Entonces tú lo dices.
—Sí —dijo—. Yo lo digo.
```

**Fix:** conservar en el cap. 6; reescribir el del cap. 20 (la tensión Aoi/Lyra
necesita un remate distinto, no un calco).

#### A4. El llavero de estrella / de gato — tres versiones incompatibles

| Fuente | Qué dice |
|---|---|
| `Capitulo 07:261-269` (canónico) | Ganaron un llavero de **estrella** y uno de **gato**. Ren quiso darle el gato a Aoi; Aoi **se lo quedó** ("se lo arrebató"). Ren se queda con la **estrella**. |
| `Capitulo 27:377` | "el llavero de gato que **Ren le había dado** en el festival" ❌ contradice el cap. 7 |
| `Capitulo 31:335-337` | Aoi saca el **gato** y dice "**Yo me quedo con la estrella**" ❌ la estrella nunca pasó a ella |
| `Capitulo 32:595` | "En el bolsillo de Aoi, la estrella seguía esperando" ❌ depende del cap. 31 |

**Decisión de canon a tomar (recomendada):** Aoi conserva el gato, Ren
conserva la estrella, **hasta el cap. 31**, donde hay un traspaso explícito
en página: Aoi le pone el llavero de estrella en la mano a Ren y se queda el
gato. **Fix:**
- `27:377` → "el llavero de gato que había gardeado del festival".
- `31:335-337` → reescribir con el traspaso en página.
- `32:595` → verificar tras el cambio.

#### A5. Bloque duplicado dentro del cap. 12 — `Capitulo 12:261` vs `:273`

Dos versiones del mismo montaje de "grupos de observación" conviven:

```
261: Una mujer levantó una roca de entrenamiento bajo gravedad alterada. Un
     estudiante resolvió una secuencia de luces. Un anciano mantuvo la calma
     mientras criaturas holográficas corrían hacia él.
273: Una mujer intentó mantener la calma mientras el suelo se abría bajo sus
     pies. Un anciano resolvió un cubo de luces que cambiaba de forma. Un niño
     de diez años se quedó quieto mientras una criatura holográfica le
     olfateaba el cuello.
```

Dos "mujer", dos "anciano", dos "criatura holográfica", dos "luces" en 12
líneas: es una reescritura pegada sin limpiar. **Fix:** conservar una versión y
usar el hueco para el montaje que el chapter sí necesita (la prueba de Ren).

#### A6. Cronología contradictoria en `08 - Guía para la Continuidad y pendientes.md` (§9)

El bloque de cronología afirma:

```
Día 1  → Capítulo 1
Día 2  → Capítulo 5
Día 7  → Capítulo 9
```

Pero el texto dice: cap. 1 = **lunes**, cap. 3 = **martes**, cap. 5 = **jueves**,
cap. 6 = **sábado**, cap. 7 = **domingo**, cap. 8 = **lunes**, cap. 9 =
**miércoles**. O sea, el cap. 9 es el **Día 3**, no el Día 7. Y el cap. 5 es el
Día 4, no el Día 2.

**Fix:** rehacer el bloque de cronología con un calendario único
(Lunes = Día 1) y la numeración de "Día de la Arena" a partir del cap. 10.
Actualizar también `06` (que sólo dice "una semana de clases") y `05`.

---

### B. CONTINUIDAD DE CANON (P1)

| # | Ubicación | Problema | Fix |
|---|---|---|---|
| B1 | `Capitulo 30:309` | `**"OBSERVADOR DETECTADO."**` — el sistema llama a Ren "Observador" **un capítulo antes** de que el cap. 32 revele qué es un Observador. Además confunde con los "observadores" alienígenas (función ya establecida). | Cambiar por `**"REUBICACIÓN: NIVEL 1."**` o `**"SUJETO R — RECLASIFICADO."**` |
| B2 | `04 - Mundo, Arena y Resonancia.md` §EL SÍMBOLO vs `Capitulo 27:533` | El canon dice "aparece por primera vez en el capítulo 32"; el cap. 27 ya dice "sintió el símbolo **bajo la piel**" | Rebajar a "una presión" sin nombrar el símbolo |
| B3 | `Capitulo 26:267`, `27:275`, `29:369`, `31:555` | La descripción literal **"una espiral dentro de un círculo, con una línea que lo atravesaba"** aparece **4 veces** antes del cap. 32, donde vuelve como reconocimiento (`32:169-173`). Cuatro iteraciones pagan el efecto del 32. | Dejar **una** descripción explícita (cap. 27, donde se lee el expediente) y en 26/29/31 usar glifos vagas ("un trazo que Ren no sabía leer"). El cap. 32 conserva el callback. |
| B4 | `Capitulo 28:87` | "Porque Yui tiene trece años y ya perdió una vez a su hermano en una partida, no pienso hacerlo en la vida real" — la lógica no encaja (Yui es la hermana; Ren es el hermano; "perder a su hermano en una partida" no es un riesgo real). | Reescribir: "Porque Yui tiene trece años y esta vez no hay partida que se pueda repetir." |
| B5 | `Capitulo 29:269` | "**Mirá.**" — voseo rioplatense en una novela en español neutro | "Mira." |
| B6 | `Capitulo 27:293-305` | Diálogo roto: `—Lyra. / —No puedo decírtelo. / —Lyra, ¿qué es? / —Porque no es humano.` — el "porque" no tiene antecedente. | Reordenar: `—Lyra, ¿qué es? / —No puedo decírtelo. / —¿Por qué? / —Porque no es humano.` |
| B7 | `Capitulo 12` / `15` / `30` / `31` / `32` | **Dos sistemas de numeración distintos comparten la palabra "nivel"**: (a) *proximidad nivel N* = anillo de gradas (`12` Ren = nivel 2; `15` Aoi = nivel 4), y (b) *nivel N* = piso físico de la Arena (`30:361-363` "nivel 1, el nivel más cercano a la plataforma central"; `31` "el nivel 1 no parecía una grada, sino una sala de espera"; `32:471` salida en "nivel -1"). El lector no puede saber si "nivel 1" es un asiento o un piso. | Separar el vocabulario: **"anillo 1/2/4"** para las gradas y **"piso +1 / -1 / -3 / -5"** para la estructura. Reescribir `30:361-363`, `31:15`, `32:471` y dejar el plano textual en `04` §LA ARENA. |
| B8 | `Capitulo 26:431` → `27:95-111` | El continuity **es correcta** (el cristal contiene "los datos del núcleo **y algo más**", y en el cap. 27 el cristal resulta ser el único archivo que "se resistió" a la purga). **Sólo requiere claridad**, no corrección. | Una línea extra en `27:95-101` que explicite que el cristal conserva la cabecera que sobrevivió a la purga, para que el lector no dude de dónde sale R-0001. |
| B9 | `Capitulo 32:619-627` | Doble cierre: "Es el heredero" (619) y luego "¿Cuánto tiempo tenemos? / —Menos del que creemos" (625-627). El segundo apaga el primero. | **Reordenar**: la pregunta va primero, "Es el heredero" cierra. Así `05`/`06` conservan la frase como remate canónico. |
| B10 | `Capitulo 06:15` | "La noche del viernes…" pero el cap. 5 es jueves y el cap. 6 sábado: falta el viernes. | Añadir una línea de puente ("El viernes no pasó nada…") o marcar el cap. 6 como "viernes–sábado". |
| B11 | `Capitulo 04:567` | `FASE 01 INICIADA` aparece en el teléfono **antes de que la Arena exista** (llega en el cap. 9). `04` define Fase 01 como la clasificación de la Arena. | Renombrar a `SEGUIMIENTO ACTIVADO` o `PROTOCOLO 01`, y reservar "FASE 01" para el cap. 10. |
| B12 | `Capitulo 08:13` | `"SINCRONÍA EN OBSERVACIÓN."` — un término que no existe en la biblia (la biblia usa "sincronización"). | Homologar a `SINCRONIZACIÓN EN OBSERVACIÓN` o justificar el término. |
| B13 | `Capitulo 27:15` | "un lector portátil que había aparecerá de no sabía dónde" — sintaxis rota. | "un lector portátil que nadie sabe de dónde había salido" |
| B14 | `Capitulo 15` vs `08` | `08` dice Mika "17–18"; `03` dice "17-18"; no hay conflicto, pero Aoi y Ren tienen 18 y Mika 17 en la práctica. | Fijar Mika = 17 en la biblia para evitar ambigüedad. |
| B15 | `Capitulo 11:115` y `:199` | **Dos "Al mediodía"** en el mismo capítulo, con 84 líneas de contenido entre medias. | Unificar: el primero → "Esa mañana"; el segundo → "Al mediodía". |
| B16 | `Capitulo 14:237` | Haru (17 años) "va a mi clase" junto a Aoi (18 años). | "Va a mi año." |
| B17 | `Capitulo 15:163-167` | "Aoi apareció… en una zona lateral de luz azul" / `PROXIMIDAD: NIVEL 4`, mientras Ren es `proximidad nivel 2`. No queda claro si **menor número = más cerca del centro**. | Fijar la regla en `04` §FASES: *nivel 1 = el más cercano a la plataforma central; nivel 4 = el más alejado*. Y aplicarla en `12`, `15`, `25` y `30`. |
| B18 | `Capitulo 13:277` | "—Lo sabemos." queda **sin hablante** tras el "—Todavía no lo sé." de Daichi. | Anclar a la figura enmascarada ("—Lo sabemos —dijo la figura enmascarada—") o al sistema. |
| B19 | `Capitulo 10:135` vs `11:117`, `11:247` | En el cap. 10 se corta internet; en el 11 hay "memes", "redes" e "influencers" sin explicar el regreso. | Una línea: "Las redes volvían a ratos, como un pulso." |
| B20 | `Capitulo 16` (título) | "La Primera Derrota Humana" es engañoso: la primera derrota ya fue la de Daichi (cap. 13). El propio texto lo reconoce (`16:9-13`). | **Renombrar el cap. 16** → "La Derrota que Duele de Verdad" (o "La Primera Derrota Real") y actualizar `05`, `06`, `09`, `AGENTS.md`. Alternativa: renombrar el 13 a "El Primer Combatiente Humano" (ya lo es) y el 16 a "Lo Que No Se Perdona". |
| B21 | `Capitulo 17:322` | "Tardó dos segundos en **enviarse**" — un mensaje no se envía a sí mismo. | "Tardó dos segundos en salir." |
| B22 | `Capitulo 17:204` | "…teorías sobre el sistema de compatibilidad anunciado **después de la derrota de Mateo**" — "después de la derrota de Mateo" aparece **dos veces en la misma oración**. | Reescribir la frase. |
| B23 | `Capitulo 17:320` | **Tercer formato de chat**: `Ren: "Estoy arriba."` — el resto de la saga usa `**Ren:** _texto_` (arcos 1 y 4). | Homologar al formato `**Ren:** _texto_`. |
| B24 | `Capitulo 19:25` y `:63` + `18:331` | El cigarrillo se le quita a Lyra **tres veces** en la misma secuencia sin que se documente que se lo devuelve. | Una línea puente ("Lyra lo recuperó" / "Ren se lo devolvió"). |
| B25 | `Capitulo 22:315` | Yui dice "**¡Esa fue mi hermana! ¡Y mi hermano!**" — se lee como si **Aoi fuera hermana de Yui** y **Haru hermano suyo**. Ninguno lo es. | Reformular: "¡Esa fue mi hermana! ¡Y mi hermano!" → "¡Esa es de mi curso! ¡Y el de al lado!" (o(names equivalentes)). |
| B26 | `Capitulo 23:149` vs `:243-245` | La pantalla anuncia **"SINCRONÍA: 97 %"** y luego el contador sube a 98/99 sin cambiar de etiqueta. En el índice la cifra se llama **compatibilidad**. | Homologar la etiqueta a `COMPATIBILIDAD: 97 %` (o dejar "sincronía" y aclararlo en `04`). |
| B27 | `Capitulo 23:265` | El sistema registra **"COMUNICACIÓN VERBAL: INFRACCIÓN"** y **no hay consecuencia**: la prueba continúa y la sala se abre. | Una línea en `23:275-281`: la infracción no descalifica porque el resultado laDnInteresting; o un castigo menor (pérdida de puntos). |
| B28 | `Capitulo 24:129`, `:313`, `:551` | La advertencia "**Si este individuo despierta, la Arena dejará de existir**" se reproduce **3 veces textuales** en el mismo capítulo. La tercera no aporta nada. | Dejar la primera (`129`) y la segunda (`313`, como insistencia de Lyra). **Cortar la tercera** y sustituirla por una acción (Lyra cierra los ojos / apaga la pantalla). |
| B29 | `Capitulo 24:169-185` | Salto lógico: de "FECHA DE ELIMINACIÓN: ANTERIOR AL REGISTRO TERRESTRE" el texto salta a "alguien había decidido **eliminarlo** antes de que existiera" → "¿Cómo pudieron eliminarlo antes de que existiera?". No se puede eliminar a alguien que no ha nacido; se puede eliminar **el registro**. Además la pantalla dice "ESTADO ELIMINADO" y aun así Lyra lee el expediente completo (y en el cap. 27 vuelve a leerlo). | Reescribir el salto: eliminaron **el expediente**, no a la persona. Y añadir una línea en `24` que explique por qué el expediente puede leerse si figura "eliminado". |
| B30 | `Capitulo 24:19`, `:339` | Ren **dormido en la grada de la Arena** sin que ningún capítulo establezca que pernocta allí (en los caps. 21–22 siempre está en casa). | Una línea en `17` o `19`: el primer día que se queda a dormir, o un cambio a "se había quedado dormido en la grada". |
| B31 | `Capitulo 20:89-91` vs `:495` | **Geografía vertical contradictoria**: Aoi "bajó hasta la zona intermedia" pero en la línea 495 está "**Arriba**, Aoi los miraba desde la barrera". Y en el cap. 19 el "fondo" de Ren es **arriba** (`17:320` "Estoy arriba", `19:285` "Lyra ya estaba arriba"). El lector no puede construir el espacio. | Definir el plano **una vez** (arriba = grada alta/fondo; medio = zona intermedia y barrera; abajo = suelo de la Arena) y aplicarlo en `17`, `19`, `20`, `21`, `23`. |
| B32 | `Capitulo 21:357-359` vs `23:505-507` | "Aoi llegó al fondo antes de que terminara la jornada" se repite con la misma estructura (misma frase + el matiz de la barrera). | Reescribir la del cap. 23. |

---

### C. DUPLICACIÓN LITERAL (P1)

**Auditoría automática de bloques de diálogo (N = 3 y 4 líneas) y de líneas
individuales repetidas entre capítulos.** Los 20 casos de bloque compuesto
(ordenados por gravedad):

| # | Ubicaciones | Contenido duplicado | Acción |
|---|---|---|---|
| C1 | `06:159-169` ↔ `20:181-191` | "Al menos eres honesto / Eso dicen / No, no lo dicen / Entonces tú lo dices / Sí —dijo—. Yo lo digo." | Reescribir 20 |
| C2 | `18:341-355` ↔ `19:85-97` | "Puedo aprender / No es una habilidad que debas aprender / Los humanos aprenden muchas habilidades inútiles / … es verdad —dijo Mika / Sigues sin ayudar." | Reescribir 19 |
| C3 | `14:71-81` ↔ `22:235-245` | `"PREDICCIÓN CORRECTA."` + "—No quiero puntos." + "—Lo sé. Por eso lo digo." (además "Lo sé. Por eso lo digo." reaparece en `14:81` y `22:245`) | Reescribir 22 |
| C4 | `16:365-369` ↔ `23:467-471` ↔ `24:453` | "—No lo sé. / —Eso no me tranquiliza. / —A mí tampoco." (**3 veces**) | Reescribir 23 y 24 |
| C5 | `25:411-415` ↔ `32:427-431` | "—No lo sé. / —¿Eso es un no? / —Es un 'no lo sé'." | Reescribir 32 |
| C6 | `25:151` ↔ `27:89` | "—Es como negocio yo." | Reescribir 27 |
| C7 | `13:381` ↔ `29:421` | "—Entonces lo sabremos juntos." | Reescribir 29 |
| C8 | `28:473` ↔ `31:477` | "—No me des las gracias." | Reescribir 31 |
| C9 | `23:487` ↔ `32:521` | "—No. / —Mentira. / —Sí." | Reescribir 32 |
| C10 | `29:405-407` ↔ `31:465` ↔ `32:497-499` | "—Estoy bien. / —Mientes. / —Sí." (**3 veces**) | Reescribir 31 y 32 |
| C11 | `20:325` ↔ `21:497` | "—¿Estás bien? / —Sí. / —Mientes." | Reescribir 21 |
| C12 | `25:215` ↔ `31:311` | "—¿Estás bien? / —No. / —Gracias por la honestidad." | Reescribir 31 |
| C13 | `19:477` ↔ `27:337` | "—De la Arena." | Reescribir 27 |
| C14 | `25:369` ↔ `27:171` | "—Desde antes de que llegaras a la Arena." | Reescribir 27 |
| C15 | `19:257` ↔ `27:195` | "—Es lo mismo." | Reescribir 27 |
| C16 | `13:27` ↔ `24:347` | "—No me llames así." | Reescribir 24 |
| C17 | `18:471` ↔ `20:99` | "—No la llames así." | Reescribir 20 |
| C18 | `12:95` ↔ `19:517` | "—No me conoces." | Reescribir 19 |
| C19 | `19:337` ↔ `21:633` | "—Eso es lo más humano que has dicho." | Reescribir 21 |
| C20 | `13:205` ↔ `31:535` | "—Eso es cruel." | Reescribir 31 |

Además, **lineas sueltas repetidas** con alta frecuencia que conviene variar
(selección; el listado completo de ~140 coincidencias está en el
inventario de duplicados):

`—Lo sé.` (37×) · `—¿Por qué?` (26×) · `—No lo sé.` (20×) · `—Mentira.` (16×)
· `—¿Estás bien?` (12×) · `—A mí tampoco.` (11×) · `—Gracias.` (11×)
· `—Probablemente.` (10×) · `—Eso no me tranquiliza.` (9×) · `—Mientes.` (8×)
· `—¿Cómo lo sabes?` (8×) · `—Exacto.` (5×) · `—Lo siento.` (3×)
· `—Lo prometo.` (3×) · `—Control antes que fuerza.` (2×, cap. 1 y 17 — **debe
repetirse**, es un motivo)

---

### D. ESTRUCTURA (P1)

#### D1. Arco 1: el cap. 2 y el cap. 1 comparten día — **revisado: NO hace falta reescribirlo**

> **Corrección posterior a la Fase 0.** En la primera versión de este plan
> afirmé que "el 37 % del cap. 2 es material ya visto" y propuse reescribirlo.
> **Era una afirmación sin medir, y es falsa.** Al cotejar los dos capítulos
> línea a línea, el solapamiento real es de **un solo episodio**.

Los caps. 1 y 2 pasan **el mismo día (lunes, Día 1)** con dos puntos de vista:
Ren en el cap. 1, Aoi en el cap. 2. Eso ya está fijado en el canon (`08` §9.2)
y es una decisión de estructura, no un descuido.

**Cotejo de los cinco episodios compartidos:**

| Episodio | cap. 1 | cap. 2 | Cómo lo trata el cap. 2 | Veredicto |
|---|---:|---:|---|---|
| Mañana en casa | 25–135 | 105–110 | **resumido en 5 líneas** ("no repitió el discurso de siempre") | ✅ |
| Camino con Mika | 139–157 | 113–181 | 45 líneas **nuevas**: "vigilancia", el pelo, "¿y si no siento nada?" | ✅ |
| Examen y estuche | 201–227 | 251–271 | la observación de Aoi + "ya la había visto temblar así una vez. La noche del accidente" | ✅ **correcto** |
| Comedor: el profesor | 231–241 | 339–361 | el mismo hecho contado dos veces | ⚠️ **el único problema** |
| Cruce de las 7:15 p.m. | 361–399 | 455–479 | complementario: ella duda, él conversa | ✅ |

**El estuche es el ejemplo de cómo se hace bien.** El cap. 1 da el interior de
Ren ("La mano le temblaba. No por el esfuerzo. Por el recuerdo."). El cap. 2
da el exterior de Aoi ("Vio lo que nadie más vio: la mano de Ren temblando un
segundo antes de cerrarse sobre el estuche") y su recuerdo ("La noche del
accidente"). El lector ve el mismo hecho desde dos conciencia distintas y
gana información en las dos direcciones. **No se toca.**

**La regla general, y por qué funciona:** en un capítulo en doble punto de
vista, un episodio compartido se cuenta una vez a fondo y la segunda vez se
corta al ángulo del otro personaje. Cuando la segunda versión **vuelve a
contar el hecho**, el lector lee dos veces.

**El único arreglo que necesita el cap. 2** (35 líneas → 4):

- `2:339-361` — el profesor que entra al comedor. En el cap. 1 son 11 líneas
  (`1:231-241`); en el cap. 2 son 23 para el mismo hecho.
  **Cortar a una línea desde el ángulo de Aoi:**
  > También lo oyó. Y esta vez no fue el único que se quedó quieto.

  Se conservan las reacciones que aportan algo (Haru, Mika, Aoi viendo a Ren
  al otro lado del comedor) y se elimina la renarración.

**Lo que sí hay que revisar en el cap. 2**, por calidad y no por repetición:

- `2:105` — "no repitió el discurso de siempre" funciona, pero el cap. 1 ya
  cuenta el discurso entero. Una línea más bastaría.
- `2:253-261` — las tres primeras líneas del examen re-describen lo que el
  cap. 1 ya mostró. Se pueden comprimir a una.
- `2:339-361` — el corte indicado arriba.
- Longitud: **no importa**. El cap. 2 tiene arco propio (el sobresalto de Aoi)
  y puede bajar o subir según lo que la escena necesite.

#### D2. Arco 2: 7 capítulos demasiado cortos y con una estructura repetitiva

El Arco 2 tiene que carregar: la espera, la clasificación planetaria, la
selección, Daichi, Haru, Aoi y Mateo = **7 revelaciones en 7 capítulos**.
Los caps. 14 y 22 (Haru) y 15 (Aoi) resuelven en 1.268 y 1.088 palabras.

**Fix estructural (recomendado):**
- **Añadir una escena nueva en el cap. 12**: Ren asiste a su **primera prueba
  de observación** (no sólo "PATRÓN DE ANÁLISIS DETECTADO" en un panel): una
  prueba de *resistencia al miedo* o de *elección moral* en la que Ren rechaza
  deliberadamente destacar. Da un motivo a su evasión y una razón por la que el
  sistema lo marca. (+400–600 palabras, cierra el hueco entre cap. 12 y 13).
- **Añadir un POV alienígena breve en el cap. 13**: el observador que evalúa a
  Daichi explica en 150 palabras por qué los humanos son "interesantes". Da
  textura al enemigo, absorbe el peso del cap. 13 y justifica la clasificación
  de la Tierra. (+300–400 palabras).
- **Subir el cap. 15** (Aoi) a ~1.600 con la escena de la simulación de Ren
  ampliased: hoy se resuelve en un párrafo; merece una escena.
- **Subir el cap. 11** (clasificación planetaria) a ~1.500: hoy expone el
  sistema en 2 bloques de explicación; conviene repartir la información entre
  el diálogo familiar y una escena callejera.

**Nota de título:** el cap. 14 y el cap. 22 comparten estructura exacta
(prueba → `PREDICCIÓN CORRECTA.` → "No quiero puntos" → 91 %/87 %). Si se
reescribe el 22, el 14 queda como el original y el 22 como la **evolución**:
Haru ya no improvisa, ahora compite contra una civilización.

#### D3. Arco 3: los caps. 19 y 24 repiten el mismo dispositivo

Ambos son "Lyra interroga / el consejo debate el expediente de Ren".
Recomendación: **cap. 19** = interrogación personal (Lyra y Ren, a solas,
humana) · **cap. 24** = escena de infiltración (Lyra sola, fría, técnica).
Diferenciar el tono radicalmente.

#### D4. Arco 4: dos escenas de terminal casi idénticas

- `26:209-267` + `26:331-391` (descarga con barra 12 %→100 %)
- `29:91-170` + `29:445-465` (`PURGA EN 20 SEGUNDOS` + cuenta atrás)

Es el mismo set piece a 3 capítulos de distancia. **Fix:** en el cap. 29
eliminar la barra de estados y dramatizar **una sola entrada** de la lista
(un niño de 9 años). Mucho más potente y 200 palabras más cortas.

#### D5. Arco 2: tres capítulos cierran con el **mismo dispositivo** (P1)

| Cap. | Cierre |
|---|---|
| 13 | "La Arena, sobre la ciudad, brilló una vez. / Como si hubiera tomado nota de la conversación." |
| 15 | "Desde arriba, la Arena brilló otra vez. / Como si hubiera registrado también esa promesa." |
| 16 | "La Arena sobre la ciudad brilló como si acabara de sonreír." |

Y un cuarto caso gemelo en `12:387` ("como si hubiera escuchado") y
`11:327` ("La columna de luz… pulsó una vez"). **Cinco aperturas/cierres
antropomórficos con el mismo mecanismo en un arco de 7 capítulos.**

**Fix:** el motif "la Arena reacciona" es bueno, pero sólo puede_closed
1–2 veces por arco. Dejarlo en el cap. 16 (cierre de arco, el más visible) y
reescribir los cierres de 12, 13 y 15 con material específico del capítulo.

#### D6. Arco 2: el esquema "combatiente humano que pierde" se repite (P2)

El cap. 13 (Daichi) y el cap. 16 (Mateo) usan la misma estructura:
*el alien no ataca, espera → la gente commenta → Ren lee el fallo →
el combate termina igual*. Además, en ambos se intercalan comentários de
Ren/Mika **cada 10–15 líneas**, lo que corta la tensión en el peor momento
(combate del cap. 16, `109-129`).

**Fix:** el cap. 16 debe tener **1–2回合 largos sin interrupción** antes del
cierre emocional. Y el cap. 13 necesita el **POV alienígena** (§3.D2) para que
no sea el mismo esquema con otro nombre.

#### D7. Arco 2: falta espacio físico en las peleas (P2)

En los caps. 13 y 16 no se describe el círculo de combate: ni superficie, ni
altura, ni sonido, ni spectators' posición. El cap. 16 es el capítulo con más
acción de la saga 1 y el que menos espacio físico tiene.
**Fix:** describir el terreno en el cap. 13 (que establece el espacio) y
reutilizar esa descripción en el 16 con una variación (distinto alienígena,
distinta altura, distinto plano).

#### D8. Arco 3: el cap. 18 **reabre** con la misma línea de sistema del 17 (P2)

- `17:456-458` → "La pantalla sobre su cabeza se encendió. / **"UBICACIÓN REGISTRADA."**"
- `18:7-9` → "La pantalla sobre el asiento de Ren seguía encendida. / **"UBICACIÓN REGISTRADA."**"

El cap. 18 vuelve a imprimir la misma línea como si fuera información nueva.
**Fix:** el cap. 18 debe abrir con la **consecuencia** de esa línea (Ren ya no
puede cambiar de asiento; Lyra lo encuentra ahí), no con su repetición.

Además `17:460-462` acumula dos "acababa de" en dos líneas seguidas
("acabar de convertirse en una broma cósmica" / "acababa de dejar de ser
invisible"). Reescribir el segundo.

#### D9. Arco 3: el cap. 19 es un calco del 18 (P0, ya detallado en §A2)

`18:341-355` ↔ `19:85-97`: el mismo bloque de 6 líneas, con la narración
incluida. El cap. 19 es el capítulo que presenta la **pregunta central**
("¿Por qué eres diferente?") y repite el chiste de Lyra sobre las
habilidades inútiles. Es el capítulo con más información nueva del arco
(la lectura bloqueada, "alguien te escondió") y el que menos texto propio
tiene.

**Fix:** reescribir el cap. 19 entero sobre su premisa (Lyra interroga a Ren
sobre cómo pelea; la lectura devuelve una pantalla vacía; Lyra dice "alguien
te escondió"). El bloque del cap. 18 se queda como está.

#### D10. Arco 3: el cap. 24 rompe la regla de POV de la biblia (P2)

`01` fija: *"Tercera persona centrada principalmente en Ren"* y `AGENTS.md`:
*"Cambios de POV solo si aportan"*. El cap. 24 entero está en Lyra y en los
observadores, y además salta al consejo.

**Decisión a tomar (recomendada):** el cap. 24 es **el único capítulo del saga 1
en otro POV** y **debe quedar registrado como excepción explícita** en `04` y
`08`, porque aporta (la infiltración de Lyra es la única forma de que el
lector vea el expediente sin que Ren esté presente). Pero hay que **anclarlo**:
abrir el capítulo con la voz de Lyra desde el primer párrafo (no con un
recapítulo de la escena anterior, que es el arranque actual en `24:15-19`) y
marcar el corte con `***` (como ya se hace en `27:93`).

#### D11. Arco 3: la "sala del consejo" aparece tres veces con la misma estructura (P1)

`23:293-383` (el consejo debate si estudiarlo o eliminarlo) · `24:215-290`
(el consejo ve lo que Lyra abre) · `22` (el consejo investiga el "sujeto R").
Tres escenas consecutive de gente mirando pantallas y deliberando con el mismo
vocabulario ("¿Qué hacemos? / Nada por ahora / Todavía no").

**Fix:** dejar **una** escena de consejo (la del cap. 23, que es la que sube las
tension). En el cap. 24, el consejo se ve **en un solo corte** y la tensión la
pone la **decisión de Lyra**. En el cap. 22, sustituir la escena de consejo por
un rumor o un mensaje interceptado.

---

### E. PROSA (P2)

| # | Problema | Dónde | Fix |
|---|---|---|---|
| E1 | **"Como si…"** 4,7 veces por capítulo | todos | Sustituir 1 de cada 3 por una construcción directa ("parecía", "como un X", o_description). Objetivo ≤ 2,5/cap |
| E2 | **"Demasiado + adjetivo"** 56× | todos | Reserve "demasiado" para los 8 momentos clave del arco |
| E3 | **"por primera vez"** en 27 de 32 capítulos | todos | Objetivo ≤ 12 usos en el total de la saga 1 |
| E4 | **"…en el pecho"** 30× — el motivo "presión en el pecho" se vuelve tic | todos | Reservarlo para 1, 9, 24, 27, 32 (escaladas reales) |
| E5 | **"Ren no respondió"** 15+ | todos | Variar el silencio (el gesto, la evasión, el cambio de tema) |
| E6 | Cadena de frases cortas idéntica | `25:189-195`, `26:141-145`, `32:223-231` | "La primera:… / La segunda:… / La tercera:…" 3 veces en el mismo arco. Dejar **una** |
| E7 | Info-dump de interfaz | arcos 2 y 4 | Regla: **un** bloque de sistema por capítulo; el resto en la reacción de un personaje |
| E8 | Paleta sensorial plana en el arco 4 | 25–32 | Todo es "blanco + pantallas + Luna". Añadir textura (ozono, polvo, temperatura, sonido de la respiración de la Arena) |
| E9 | Cierre flojo | `30:445` ("Vamos a averiguarlo"), `28:587` ("algo al otro lado estaba mirando hacia él") | El gancho fuerte del 30 era el movimiento del asiento (313-319): moverlo al final |
| E10 | Reparto de roles plano | `31:143-199` | "Tú conoces la Arena / —Sí. / ¿Puedes llevarnos…?" ×5. Que la fricción haga el reparto (Aoi no acepta, Haru negocia, Lyra impone) |
| E11 | El tic de la garganta de Lyra | ~10× en 26–32, siempre igual | Diversificar: garganta / sien / mano / espalda. Dejar **una** como firma |
| E12 | Lyra suena demasiado humana | arcos 3–4 | Su extrañeza se reduce a "L-07". El canon exige torpeza social: darle 1 comportamiento no humano por capítulo (el Sommersquash, cómo duerme, una palabra de su idioma, el cansancio físico) |
| E13 | Aoi y Lyra comparten registro | arcos 3–4 | Ambas son secas y correctoras. Darle a Lyra una cadencia distinta: frases más largas, más Observations, menos Muletillas afectivas |
| E14 | "Es como negocio yo." / "No me des las gracias" / "¿Eso es un no?" | 25, 27, 31, 32 | Ver §C |
| E15 | Mika repite su gag "Traje provisiones para…" | `29:249`, `30:175` | Variar |
| E16 | Yui nunca está en la Arena | arcos 2–4 | Es correcto (tiene 13 años), pero su voz desaparece tras el cap. 11. Que siga llegando datos por mensaje (coste 1 línea) |
| E17 | Relleno por apilamiento | `10:13`, `10:187-191` | "No hubo fuego… ni ciudades… ni rayos" / "No con explosiones. / No con amenazas. / No con una nave descendiendo…" — el mismo recurso 4 veces en 30 líneas. Dejar **una** |
| E18 | "Miyako sonrió con preocupación" | `14:419` | Frase no visualizable. Sustituir por una acción concreta |
| E19 | Escena familiar de apertura repetida | `10:197` ("nadie había dormido bien"), `12:17` ("un funeral silencioso"), `16:17` ("nadie había dormido más de tres horas") | Tres aperturas con el mismo gesto. Variar el tono de entrada |
| E20 | Repetición del gesto Ren/Mika | `11:107-109`, `12:285-289`, `14:191-195`, `15:301-303` | "—No. / —Ni dije nada. / —Lo ibas a decir." 4 veces. Es el tic más visible del Arco 2 |
| E21 | Escena de combate sin espacio | caps. 13 y 16 | Ver §D7 |
| E22 | Interrupciones durante el combate | `16:109-129` | El diálogo Ren/Mika corta la pelea en el peor momento |
| E23 | Cliche romántico-divulgativo | `15:361-363` | "—Esto es más grande que nosotros. / —Entonces somos dos idiotas pequeños contra algo grande." Reescribir con voz propia de Aoi |
| E24 | Aoi explica de más | `15:319` | "Se iría porque cree que así duele menos. Y eso es precisamente lo que lo hace un idiota." — el "precisamente" explica lo que la escena ya dijo |
| E25 | **Barra de cereal de Mika repetida dentro del cap. 21** | `21:327-339` y `21:611-619` | "Mika le ofreció una barra de cereal. / —¿Quieres? / —No. / —Te va a hacer falta. / … / Ren la aceptó. / —Gracias." — dos veces en el mismo capítulo, casi literal. Reescribir la segunda |
| E26 | "—No prometo nada." dos veces en el cap. 21 | `21:533` y `21:631` | Reescribir la segunda |
| E27 | "—Bueno —dijo Mika—. Eso fue ominoso." idéntico | `19:491` y `22:163` | Reescribir el del cap. 22 |
| E28 | "Eso es lo más humano que has dicho" | `19:337` y `21:633` | Reescribir el del cap. 21 |
| E29 | "El aire se volvió más pesado" / "pareció cambiar" | `19:359`, `21:589`, `22:523`, `22:571`, `27:113` | El mismo sensor en 5 capítulos. Variar |
| E30 | "Nadie respondió" ×6 y "—A mí tampoco" ×7 en el arco 3 | 17–24 | Reducir a ≤3 y ≤4 respectivamente |
| E31 | Tres capítulos seguidos con "sala del consejo" casi calcada | `23:293-383`, `24:215-290`, `22` | Y con el mismo remate ("¿Qué hacemos? / Nada por ahora / Todavía no"). Unificar en un solo capítulo y que los otros dos se resuelvan por otras vías |
| E32 | Info-dump de 40 líneas del consejo | `23:293-383` | Romper con acciones, reacciones de Ren y una decisión visible |
| E33 | "El mundo entero cambió de tono" | `17:19-29` | Decirlo es un cliché; mostrarlo. |
| E34 | Frases cortas encadenadas | `17:35-38` ("Pesada. / Molesta. / Necesaria."), `17:84-90` | Reducir a una ráfaga, no dos |
| E35 | Predicciones siempre confirmadas | `22:141-157`, `22:207-231`, `19:199-245` | Se anuncia el resultado antes de verlo: el lector pierde la sorpresa. Dar alguna predicción **fallida** de Ren |
| E36 | Lyra demasiado elocuente | `18`, `19` | La voz del cap. 19 es humana y reflexiva ("Lo más humano que has dicho"). Una alienígena observadora debería expresarse con una gramática distinta, no con aparente TORPEZA |

---

### F. FORMATO Y METADOCUMENTACIÓN (P1–P3)

| # | Ubicación | Problema | Fix |
|---|---|---|---|
| F1 | 17, 18, 25–32 | Falta el separador `---` tras el encabezado | Añadir (regla: 3 líneas de encabezado + `---` + cuerpo) |
| F2 | `Capitulo 03` | Cierra con `**Continuará…**` (negrita) | Igualar a `Continuará…` plano |
| F3 | 1–32 | Comillas: `"` / `“ ”` / mixtas | **Unificar a comillas rectas `"`** (mayoría de capítulos, 1–3 y 5–24). Requiere script con emparejado |
| F4 | 4, 26, 27 | `%` con punto decimal (`0.9 %`, `2.3 %`) | Coma decimal española: `0,9 %`, `2,3 %` (como ya usa la biblia) |
| F5 | `14:395` | `87%` sin espacio | `87 %` (como el 91 % del cap. 22) |
| F6 | `3:183-185`, `3:273-275`, `3:343-345`, `4:373-375` | Diálogo partido en párrafos separados sin guion (p. ej. `—Oigan.` / `/` `¿No ibas a prestarnos algo?`) | Unir en un solo párrafo con raya |
| F7 | `6:315` | `—No es un mensaje —escribió Aoi—.` — la atribución corta el diálogo | `Aoi escribió: / —No es un mensaje. Es una cuenta.` |
| F8 | `9:135-139` | Takumi aparece dos veces seguidas ("Takumi se puso delante de su familia" / "Takumi buscó la mano de Miyako") | Fusionar |
| F9 | `31:585`, `32:233,335,339` | Texto de sistema en negrita **dentro** del diálogo con raya, mientras en el resto del libro va en bloque suelto | Unificar: bloque suelto en negrita, sin raya |
| F10 | `27:277`, `31:585` | Espacio tras la raya (`— Ese archivo…`) | Quitar el espacio |
| F11 | Nombres de archivo | "Por Que Eres Diferente.md", "El Ultimo Asiento.md" — sin tildes, mientras el título interno sí las tiene | Renombrar a la forma con tildes. Script `git mv` |
| F12 | `BIBLIA/00,01,02,03` | Sin tildes ("Ultimo", "anos", "enseno", "Civilizacion"), a diferencia de 04–09 | Corregir tildes |
| F13 | `06:14-16` | Encabezado doble contradictorio: "# SAGA 1…" seguido de "# VERSIÓN VIGENTE — ARCOS 1 A 10" | Dejar un único H1 y un H2 de estado |
| F14 | `ARCO 4 .../_prompts/` | 8 prompts ya ejecutados (fuente de los capítulos escritos) | Archivar en `_prompts/ejecutados/` o borrar (queda en git) |
| F15 | `Registro de Continuidad/` | La biblia (`00:14`) y `AGENTS.md` lo recomiendan, pero **no existe** | Crear la carpeta con una ficha por capítulo |
| F16 | `08` §9 | Cronología contradictoria | Ver A5 |
| F17 | `08` §5 "Secretos que conoce el lector" | "✔ Ren es el heredero" — correcto tras el cap. 32, pero la lista dice "Secreto que conoce el lector"; conviene separar *lo que el lector sabe* de *lo que los personajes saben* | Renombrar la sección a "Lo que el lector sabe (spoilers)" |
| F18 | Chat en 3 formatos | `**Aoi:** _texto_` (arcos 1 y 4) · `Ren: "Estoy arriba."` (cap. 17) · `**Ren:** _…_` con cursiva vs negrita mixta | Homologar **todo** el chat a `**Nombre:** _texto_` (negrita + cursiva), que es el formato mayoritario |
| F19 | Separador de escena | `***` (caps. 17, 18, 27, 32) vs `---` (caps. 19–24) | Homologar: `---` para corte de capítulo, `***` para corte de escena dentro del capítulo. Regla a escribir en `07` |
| F20 | Paréntesis con raya y espacios | `24:19` "miró a Ren -dormido en la grada, con la chaqueta doblada bajo la cabeza-" | Usar `—` sin espacios, como en el resto del libro |
| F21 | `06:14-16` doble encabezado | ya listado como F13 | — |
| F22 | Línea de capítulo | caps. 25–32 usan `## Capítulo NN — Título` (raya); caps. 1–24 usan `## Capítulo NN - Título` (guion) | Homologar al guion (mayoría) |
| F23 | Nombres de archivo sin tildes | caps. 17, 18, 19, 21, 27, 30, 31 | `git mv` a la forma con tildes (ver F11) |

---

## 4. PLAN DE IMPLEMENTACIÓN

### FASE 0 — Congelar el canon (sin tocar el texto) · 1 sesión · **COMPLETADA**

> **Estado: cerrada.** Decisiones tomadas por el autor el 11/12/2026 y escritas
> ya en `08` §8, `04`, `07`, `AGENTS.md`, `06` y `09`. El detalle completo está
> en `08 - Guía para la Continuidad y pendientes.md` §8 y §9.

**Objetivo:** decidir las ambigüedades antes de reescribir, para no rehacer
trabajo.

0.1. **Llavero (A4)** — DECIDIDO: Aoi conserva el gato, Ren la estrella, desde
     el cap. 7. Traspaso explícito en página en el cap. 31. Corregir el
     cap. 27.
0.2. **Plano de la Arena (B7, B31)** — DECIDIDO: "anillo N" para las gradas
     (menor = más cerca del centro) y "piso N" para la estructura bajo las
     gradas. Eje vertical documentado. Escrito en `04` §EL PLANO DE LA ARENA.
0.3. **Calendario oficial (A6)** — DECIDIDO: Día absoluto 1 = lunes;
     Arena Día 1 = sábado; `Arena Día N = Día absoluto N + 12`. Escrito en
     `08` §9 y `04` §EL CALENDARIO DE LA ARENA. Valida cinco datos internos
     que ya estaban escritos en el texto (ver `08` §9.6).
0.4. **Formato (F3, F4, F18, F19, F22)** — DECIDIDO: comillas rectas, coma
     decimal, chat único `**Nombre:** _texto_`, `---` entre capítulos y `***`
     entre escenas, guion corto en los encabezados. Escrito en `07`
     §FORMATO DEL TEXO.
0.5. **Título del cap. 16 (B20)** — DECIDIDO: "La Derrota que Duele de
     Verdad". Archivo renombrado con `git mv`; actualizado en `05`, `06`,
     `09` y `AGENTS.md`.
0.6. **POV del cap. 24 (D10)** — DECIDIDO: se documenta como **excepción
     explícita** a la regla de tercera persona limitada. Escrito en `04`
     §EXCEPCIONES DE POV REGISTRADAS, `07` §ESTILO DE NARRACIÓN y `08` §8.
0.7. **Densidad de estilo (E1–E5)** — DECIDIDO: techos medibles escritos en
     `07` §DENSIDAD DE ESTILO.
0.8. **Nombres de archivo (F11, F23)** — HECHO: los 7 archivos sin tildes se
     renombraron con `git mv` (caps. 17, 18, 19, 21, 27, 30, 31).

**Comprobaciones ejecutadas al cerrar la fase:**

```
git mv  × 8 archivos (7 por tildes + 1 por el título del cap. 16)
auditar-duplicados.ps1  →  32 capítulos, 13 bloques duplicados, 21 problemas
                           de formato (cifra base para la Fase 2 y la Fase 5)
contar-palabras.ps1     →  51.813 palabras, 09 sincronizado
```

---

### FASE 1 — P0: correcciones de máximo impacto · 1 sesión · **COMPLETADA**

> **Estado: cerrada.** Los 21 puntos pendientes están aplicados en los
> capítulos. El punto 1.22 (cronología de `08`) ya se había cerrado en la
> Fase 0.

**Objetivo:** eliminar lo que rompe la lectura en ver. Cambios quirúrgicos,
sin reescribir capítulos.

| Orden | Acción | Estado | Archivo |
|---|---|---|---|
| 1.1 | Ruptura de cuarta pared (A1) | ✅ | `27` → "una de las pruebas antiguas" / "En las antiguas podíamos fingir" |
| 1.2 | Bloque duplicado del cap. 12 (A5) | ✅ | `12` → montaje único (roca, luces, anciano, niño de diez años) |
| 1.3 | Diálogo roto (B6) | ✅ | `27` → "¿Por qué? / Porque no es humano." |
| 1.4 | Voseo (B5) | ✅ | `29` → "Mira." |
| 1.5 | Lógica de Yui (B4) | ✅ | `28` → "esta vez no hay partida que se pueda repetir" |
| 1.6 | Sintaxis rota (B13) | ✅ | `27` → "un lector portátil que nadie sabía de dónde había salido" |
| 1.7 | Takumi duplicado (F8) | ✅ | `9` → un solo párrafo |
| 1.8 | Diálogo partido sin guion (F6) | ✅ | `3` (4 sitios), `4` (1 sitio) |
| 1.9 | Atribución rota (F7) | ✅ | `6` → "Aoi escribió:" + diálogo aparte |
| 1.10 | `OBSERVADOR DETECTADO` (B1) | ✅ | `30` → "SUJETO R — ASIGNACIÓN DE ASIENTO" |
| 1.11 | Presión prematura del símbolo (B2) | ✅ | `27` → "una presión en el pecho, como si algo le respondiera" |
| 1.12 | Doble cierre (B9) | ✅ | `32` → "¿Cuánto tiempo tenemos?" primero; el capítulo cierra en la imagen de la grieta de luz |
| 1.13 | Doble "Al mediodía" (B15) | ✅ | `11` → "Esa mañana" / "Al mediodía" |
| 1.14 | Hablante perdido (B18) | ✅ | `13` → "—Lo sabemos —dijo la figura enmascarada—." |
| 1.15 | Haru "va a mi clase" (B16) | ✅ | `14` → "Va a mi año." |
| 1.16 | Internet que regresa (B19) | ✅ | `11` → "internet —que volvía a ratos, con la señal cada vez más intermitente—" |
| 1.17 | Anillos y pisos (B17) | ✅ | `13`, `14`, `15`, `17`, `18`, `24`, `26`, `29`, `30`, `31`, `32` |
| 1.18 | "Tardó dos segundos en enviarse" (B21) | ✅ | `17` → "en salir" + chat homologado a `**Ren:** _…_` |
| 1.19 | "derrota de Mateo" ×2 (B22) | ✅ | `17` |
| 1.20 | Aoi como hermana de Yui (B25) | ✅ | `22` → "¡Esa ha sido Haru! ¡Pero la idea fue de mi hermano!" |
| 1.21 | Advertencia citada 3 veces (B28) | ✅ | `24` → tercera cita eliminada |
| 1.22 | Cronología de `08` (A6) | ✅ | `08` §9 (cerrado en Fase 0) |

**Correcciones adicionales no listadas en el plan original**, detectadas al
ejecutar y resueltas en el mismo pase:

- `3` — el discurso "Si sigo atacando..." estaba partido en **cinco**
  párrafos sin raya. Reunido en uno.
- `4` — la enumeración de Takumi tenía el mismo problema.
- `6` — la atribución iba incrustada en mitad del diálogo.
- `12` — el montaje de observaciones tenía dos versiones encimadas; además
  "chica" y "anciano" ahora tienen referente claro en las observaciones de Ren.
- `24` — "Nivel cuatro" / "Nivel tres" pasaron a "Piso cuatro" / "Piso tres"
  para no colisionar con los anillos.
- `30` — se corrigió una etiqueta duplicada que se había creado al cambiar
  "OBSERVADOR DETECTADO": ahora el aviso y la asignación son distintos
  ("ASIGNACIÓN DE ASIENTO" → "REUBICACIÓN AUTORIZADA: ANILLO 1").
- `09` — se añadió al script la actualización de los totales acumulados
  ("Total de los arcos 1-3" y "1-4"), que se habían quedado desfasados.

**Biblia actualizada por los cambios de esta fase:** `06` (cap. 30: etiquetas
y "anillo 1"), `08` (pista del cap. 30 y tabla de cronología), `09` (recuentos
y totales).

**Criterio de aceptación — verificado:**

```
✔ Ningún capítulo nombra un arco de la novela
✔ Ningún bloque duplicado dentro de un mismo capítulo
✔ Ningún "Observador" anunciado por el sistema antes del cap. 32
✔ El símbolo no se nombra bajo la piel antes del cap. 32
✔ Un solo "Al mediodía" por capítulo
✔ "Anillo" y "piso" ya no se confunden
✔ 09 sincronizado: 51.803 palabras
```

**Pendiente de la Fase 1 → Fase 2:** siguen 13 bloques de diálogo duplicados
entre capítulos y 22 problemas de formato (comillas, separador `---`, coma
decimal, espacio antes de `%`). Los bloques los resuelve la Fase 2; el
formato, la Fase 5.

---

### FASE 2 — Duplicación literal: los 20 casos de §C · 2 sesiones · **COMPLETADA**

> **Estado: cerrada.** El script de auditoría ya no reporta **ningún bloque
> de 3 o más líneas repetido entre dos capítulos**, y ningún bloque de 2
> líneas aparece 3 veces o más.

**Objetivo:** que ninguna página se sienta leída dos veces.

2.1. Aplicar los 20 fixes de la tabla §C, **reescribiendo siempre el segundo
     bloque** (el más tardío), para preservar la primera aparición.
2.2. Ejecutar el **script de auditoría de duplicados** (§5) y exigir
     **cero coincidencias de 3+ líneas** entre capítulos distintos.
2.3. Revisar las 140 líneas sueltas repetidas: dejar las que sean
     **funcionales** (p. ej. "Control antes que fuerza") y reescribir el resto.

**Resultado por bloques (los 13 que quedaban tras la Fase 1):**

| Bloque | Ubicaciones | Resolución |
|---|---|---|
| "Al menos eres honesto / Eso dicen / No, no lo dicen…" | `6` ↔ `20` | `20` reescrito: "—¿Eso te molesta? / —Me tranquiliza. / —No debería. / —Y sin embargo." |
| "Puedo aprender / No es una habilidad…" | `18` ↔ `19` | `19` reescrito con material nuevo que sirve la premisa del capítulo |
| "PREDICCIÓN CORRECTA + No quiero puntos + Lo sé. Por eso lo digo" | `14` ↔ `22` | `22` reescrito: "—No estoy compitiendo. / —Nunca lo hacen —dijo Lyra—. Pero todos lo hacen." |
| "No lo sé / Eso no me tranquiliza / A mí tampoco" | `16` ↔ `23` ↔ `24` | `23` y `24` reescritos |
| "No lo sé / ¿Eso es un no? / Es un 'no lo sé'" | `25` ↔ `32` | `32` reescrito: "—Todavía no. / —Eso no es un 'no'. / —Es un 'todavía no'." |
| "Es como negocio yo." | `25` ↔ `27` | `27`: "Es la única forma que conozco." |
| "Entonces lo sabremos juntos." | `13` ↔ `29` | `29`: "Entonces nos enteramos por el camino." |
| "No me des las gracias." | `26` ↔ `28` ↔ `31` | `28` y `31` reescritos |
| "No. / Mentira. / Sí." | `23` ↔ `32` | `32`: "—Un poco. / —Mentira. / —Solo un poco." |
| "Estoy bien. / Mientes. / Sí." | `29` ↔ `31` ↔ `32` | `31` y `32` reescritos |
| "¿Estás bien? / Sí. / Mientes." | `20` ↔ `21` | `21`: "—¿Y? / —¿Y qué? / —Papá te ha dicho algo." |
| "¿Estás bien? / No. / Gracias por la honestidad." | `25` ↔ `31` | `31`: "—¿Quieres hablar? / —No. / —Pero lo harías." |
| "De la Arena." | `19` ↔ `27` | `27`: "De todo lo que la Arena guarda de ti." |
| "Desde antes de que llegaras a la Arena." | `25` ↔ `27` | `27`: "Antes de que entraras aquí." |
| "Es lo mismo." | `19` ↔ `27` | `27`: "Es una forma elegante de decirlo." |
| "No me llames así." | `13` ↔ `24` | `24`: "Ese nombre no es mío." |
| "No la llames así." | `18` ↔ `20` | `20` reescrito entero |
| "No me conoces." | `12` ↔ `19` | `19`: "Conozco a Aoi. Ella te lleva la cuenta desde los ocho años." |
| "Eso es lo más humano que has dicho." | `19` ↔ `21` | `21` reescrito |
| "Eso es cruel." | `13` ↔ `31` | `31`: "Eso es una falta de respeto." |

**Ritmo rítmico del protagonista (bloques de 2 líneas, ≥3 repeticiones):**

El "No" de Ren seguido de alguien llamándolo por su nombre aparecía hasta 5
veces. Se conservó la primera aparición de cada patrón y se reescribieron las
restantes (27 ediciones):

| Patrón | Apariciones | Resolución |
|---|---|---|
| "—No. / —¿Por qué?" | 5 | 4 reescritas ("¿Tan difícil es?", "¿Y si no subes?", "¿Por qué no?", "Dime por qué no.") |
| "—Eso no me tranquiliza. / —A mí tampoco." | 4 | 3 reescritas ("Ni a mí. Pero seguimos aquí.", "A mí tampoco. Pero alguien tiene que bajar ahí abajo.", "Genial.") |
| "—No. / —Aoi." | 4 | 3 reescritas |
| "—Ren. / —¿Sí?" | 4 | 3 reescritas ("¿Qué?", "Escucha.", "Una cosa más.") |
| "—¿Estás bien? / —No." | 4 | 3 reescritas ("¿Qué te pasa?", "¿Qué ha pasado?", "¿Sigues aquí?") |
| "—No. / —Mentira." | 3 | 2 reescritas ("—Seguro.", "—Lyra.") |
| "—Nada. / —Mentira." | 3 | 2 reescritas ("—Mika.") |
| "—Ren. / —No." | 3 | 2 reescritas ("—Obvio.", "—No he dicho nada.") |
| "—No. / —Ren." | 3 | 2 reescritas ("—No, Ren.", "—Ni lo pienses.") |
| "—No lo sé. / —Ren." | 3 | 2 reescritas |

**Desviación documentada de la regla "reescribir siempre el más tardío".**
El bloque "—No. / —¿No? / —No." aparecía en los caps. 18, 19 y 28. El del
cap. 28 es la **negativa de Ren a abandonar la Tierra** — el momento más
importante de ese capítulo — mientras que el del cap. 18 es un gag cómico
sobre un cigarrillo. Se invirtió la regla en ese caso: se conservó el cap. 28
y se reescribió el cap. 18. La regla existe para preservar lo que ya salió
bien, no para proteger el orden cronológico.

**Correcciones colaterales ejecutadas en el mismo pase:**

- `19` — el cigarrillo se le quitaba a Lyra dos veces seguidas sin puente
  (B24). Añadida la línea que explica que se lo quitó de vuelta.
- `20` — eliminada una repetición de "Lyra ladeó la cabeza" en dos párrafos
  consecutivos.
- `30` — "—Estoy bien." aparecía dos veces en el mismo capítulo.
- `23` — "—No lo sé, Aoi." aparecía 3 veces (caps. 23, 24 y 28).
- `28` — "—No me des las gracias." era la tercera copia (la segunda era la
  del cap. 26).

**Criterio de aceptación — verificado:**

```
✔ 0 bloques de 3+ líneas repetidos entre capítulos
✔ 0 bloques de 2 líneas repetidos 3 veces o más
✔ 51.995 palabras, 09 sincronizado
```

---

### FASE 3 — Reestructuración · 2–3 sesiones

> **Alcance revisado.** En la primera versión, esta fase era "ampliar el cap. 2
> y los caps. 11–15 hasta 1.500 palabras". Con la decisión del autor de que
> **el número de palabras no es un objetivo**, la fase deja de ser de relleno
> y pasa a ser **puramente estructural**: eliminar repeticiones de estructura
> y dar espacio a lo que hoy está comprimido.
>
> Los objetivos de palabras de abajo son **referencias**, no requisitos: si
> la escena crece o se recorta, la escena manda.

**Objetivo:** que la novela avance por escenas y no por resúmenes, sin
inflarla.

**3.1. Cap. 2 — un solo corte, no una reescritura (D1 revisado).**
Recortar `2:339-361` (el profesor en el comedor) a una línea desde el ángulo
de Aoi. Comprimir `2:253-261`. **El estuche y la escena de la abuela no se
tocan: están bien.**

**3.2. Arco 2 — desdoblar el esquema de las dos derrotas (D6).**
Los caps. 13 (Daichi) y 16 (Mateo) usan la misma estructura: el alien no
ataca, espera → el comentario de Ren/Mika cada 10–15 líneas → Ren lee el
fallo en voz alta. El cap. 16 debe respirar: **1–2 intercambios largos sin interrupción** antes
del cierre emocional, y el esquema del cap. 13 debe quedarse como el modelo.

**3.3. Arco 2 — espacio físico para las peleas (D7).**
Ninguno de los dos combates describe la superficie, la altura, el sonido ni
dónde está la grada. Describir el terreno en el cap. 13 (que establece el
espacio) y reutilizarlo en el 16 con una variación.

**3.4. Arco 2 — un solo cierre con el dispositivo de la Arena (D5).**
Los caps. 13, 15 y 16 cierran con "La Arena brilló como si…". Dejarlo en el 16
(cierre de arco) y reescribir los cierres de 13 y 15.

**3.5. Arco 2 — el POV alienígena (D2, opcional).**
Un breve corte desde el observador que evalúa a Daichi explica por qué los
humanos son "interesantes" y absorbe el peso del cap. 13. *Opcional: depende
de si se quiere abrir el enemigo antes del Arco 3.*

**3.6. Arco 3 — el cap. 19 deja de reescenar el cap. 18 (D9).**
El cap. 19 abre reproduciendo la escena del cigarrillo del cap. 18 (90
líneas del mismo gag). Es el calco real que queda en el texto. Reescribir el
cap. 19 sobre su premisa: Lyra interroga a Ren sobre cómo pelea, la lectura
devuelve una pantalla vacía, Lyra dice "alguien te escondió".

**3.7. Arco 3 — una sola escena de consejo (D11).**
Los caps. 22, 23 y 24 repiten la "sala del consejo" con la misma estructura.
Dejar una (la del cap. 23, que es la que sube la tensión). En el 24, el
consejo se ve en un solo corte y la tensión la pone la decisión de Lyra. En
el 22, sustituirla por un rumor o un mensaje interceptado.

**3.8. Arco 3 — el bloque de 40 líneas de info-dump del cap. 23 (E32).**
Romperlo con acciones y con una decisión visible del consejo.

**3.9. Arco 4 — un solo set piece de terminal (D4).**
El cap. 29 repite el dispositivo del cap. 26 (descarga + purga). En el 29,
eliminar la barra de estados y dramatizar **una sola entrada** de la lista.

**3.10. Arco 4 — el reparto de roles del cap. 31 (E10).**
"Tú conoces la Arena / —Sí. / ¿Puedes llevarnos…?" ×5. Que el reparto surja
de la fricción: Aoi no acepta, Haru negocia, Lyra impone.

**Criterio de aceptación:**

```
✔ Ningún episodio se cuenta dos veces a fondo (el cap. 2 es el caso piloto)
✔ El cap. 19 no reproduce la escena del cap. 18
✔ Una sola escena de consejo en el Arco 3
✔ Un solo dispositivo de terminal en el Arco 4
✔ Los dos combates tienen espacio físico descrito
✔ 09 sincronizado
```

**Fuera de alcance de esta fase:** padding. Si un capítulo queda corto porque
la escena lo exige, se queda corto. La biblia debe dejar de fijar un mínimo
de palabras como si fuera una meta (`07` §LONGITUD) y hablar de **ritmo**.

---

### FASE 3 — RESULTADO DE LA EJECUCIÓN

**3.1. Cap. 2 — un corte, no una reescritura.** ✅
`2:339-361` (el profesor en el comedor, 23 líneas) → 5 líneas desde el ángulo
de Aoi. Se conservan Haru, Mika y Aoi viendo a Ren al otro lado del comedor.
El estuche y la escena de la abuela, intactos. 2.169 → 2.110 palabras.

**3.2. Arco 2 — el cap. 16 respira.** ✅
El bloque de comentario de Ren/Mika que se repetía cada 10–15 líneas se
fusionó en una sola observación larga de Ren, y se eliminó la frase que decía
lo mismo dos veces ("el alien no atacaba, esperaba" / "no esquivaba por
reflejos, esquivaba por lectura").

**3.3. Arco 2 — espacio físico.** ✅
El cap. 13 ahora describe el círculo: treinta metros de plataforma de luz a la
altura de la grada, sin suelo debajo, veinte pisos de ciudad bajo los pies, las
gradas tan cerca que Daichi ve las caras de la primera fila, y una cúpula de
luz tenue que marca "dónde acababa el permiso". El cap. 16 reutiliza ese
espacio ("la misma plataforma de luz del día anterior"). Las dos peleas ya no
ocurren en un vacío.

**3.4. Arco 2 — un solo cierre con el dispositivo de la Arena.** ✅
El cap. 13 ya no cierra con "La Arena brilló como si…": cierra con Ren viendo
aún la cabeza del alienígena inclinándose y Miyako apagando la televisión. El
cap. 15 cierra con el teléfono del hospital sonando y Aoi **no** recogiéndolo.
El cap. 16 conserva el dispositivo, que es el cierre del arco.

**3.5. Arco 2 — POV alienígena.** ❌ DESCARTADO
Sería el primer cambio de POV de la saga 1 y rompería la regla fijada en la
Fase 0 (el cap. 24 es la única excepción registrada). El enemigo recibe
textura por la observación de Ren, no por un corte.

**3.6. Arco 3 — el cap. 19 deja de reescenar el cap. 18.** ✅
Las 90 líneas del gag del cigarrillo se sustituyen por la escena que el
capítulo siempre quiso: Lyra intenta leer a Ren con su lector portátil y la
pantalla sale **en blanco**. La premisa del capítulo ("Por qué eres
diferente") pasa de estar enterrada en la línea 371 a ser el gancho de
apertura. Además, Ren se equivoca **una vez** en la simulación: dice que el
tercero no saldrá hasta el final y sale el primero. Eso le quita la
infalibilidad y prepara "alguien te escondió".
1.532 → 1.701 palabras.

**3.7. Arco 3 — una sola escena de consejo.** ✅
- El cap. 22 pierde la sala del consejo: ahora la etiqueta "sujeto R" llega
  por un **rumor en el foro táctico** ("el sistema no está evaluando a los
  jugadores, sino a otro") y por la decisión de Ren de cerrar el foro.
- El cap. 23 conserva la escena, pero con cuatro acciones (la columna ámbar, el
  dedo del segundo observador, la pantalla partida en dos, el primer observador
  levantándose) y termina en una **decisión visible**: "estudiamos al sujeto o
  lo eliminamos" y "preparad la contención". Se eliminó la línea duplicada
  ("Eso es lo que quiero saber").
- El cap. 24 se reduce a **un solo corte** de 23 líneas (antes eran 75), y la
  tensión la pone la decisión de Lyra. Sus separadores internos pasan a `***`,
  como marca el corte de escena.

**3.8. Arco 3 — el info-dump del cap. 23.** ✅
Las 40 líneas de la sala del consejo se reescriben con acción y con una
decisión, en lugar de tres observadores hablando en estacato.

**3.9. Arco 4 — un solo set piece de terminal.** ✅
El cap. 29 ya no tiene cuenta atrás. Donde el cap. 26 descarga un archivo con
barra de progreso, el 29 descubre que **el sistema no tiene prisa**: "No hay
cuenta atrás. No la necesitan." Las luces se apagan una a una. Y la lista de
bajas se dramatiza con **una sola entrada** — un niño de nueve años con una
nota que dice que no debía haber sobrevivido — en lugar del listado.

**3.10. Arco 4 — el reparto de roles del cap. 31.** ✅
El interrogatorio "¿puedes llevarnos…? / —Sí. / ¿Puedes…? / —Sí." se
convierte en cuatro **fricciones** con voz propia: Lyra impone (solo ella sabe
cuál es la puerta y no acepta instrucciones), Haru negocia su puesto (pide
quedarse dentro), Mika se ofrece como camuflaje, y Aoi **no acepta que le
asignen nada** y se ofrece a avisar. 2.183 → 2.322 palabras.

**Cifras finales:**

```
52.317 palabras (antes de la Fase 3: 51.995)
0 bloques de 3+ líneas duplicados
0 bloques de 2 líneas repetidos 3+ veces
10 capítulos modificados
```

**Pendiente para la Fase 5** (formato, no estructura): convertir los
separadores internos `---` de los caps. 1–16 y 19–23 a `***`, unificar las
comillas a rectas, la coma decimal, el `---` que falta tras el encabezado en
10 capítulos, la raya de la línea de capítulo en 25–32 y el `**Continuará…**`
en negrita del cap. 3.


---

### FASE 4 — Estilo, sensorialidad y canon del Arco 4 · 2–3 sesiones

4.1. Aplicar el **plan de reducción de tics** (§E1–E5): el cap. 1–4 se
     reescriben al nivel de frase; 15–20 sustituciones por capítulo.
4.2. **Reescribir los cierres flojos** (E9): caps. 28 y 30.
4.3. **Reordenar el reparto de roles del cap. 31** (E10).
4.4. **Unificar los dos set pieces de terminal** (D4): el cap. 29 pierde la
     barra de estados y gana la entrada del niño de 9 años.
4.5. **Repartir la descripción del símbolo** (B3): una descripción literal
     (cap. 27), tres glifos vagos (26, 29, 31), el callback en 32.
4.6. **Dar a Lyra 1 rasgo no humano por capítulo** (E12) y diversificar el tic
     de la garganta (E11).
4.7. **Añadir textura sensorial** a los caps. 25, 26, 29, 31, 32 (E8).
4.8. **Unificar el tratamiento del texto de sistema** (F9).
4.9. **Arco 3**: aplicar el plan de tics (E25–E30, E35), unificar la escena del
     consejo (D11) y romper el bloque de 40 líneas de info-dump del cap. 23
     (E32).
4.10. **Dar una predicción fallida a Ren** en el cap. 19 o el 22 (E35).
4.11. **Anclar el POV del cap. 24** (D10) y registrar la excepción en `04`/`08`.
4.12. **Unificar el formato de chat** en todo el libro (F18) y el separador de
     escena (F19).

**Criterio de aceptación:** "Como si" ≤ 2,5/cap; "por primera vez" ≤ 12 en
toda la saga 1; el cap. 29 no repite el dispositivo del cap. 26.

---

### FASE 5 - Formato, normalización y biblia · 1–2 sesiones · **COMPLETADA**

**5.1. Script de normalización de formato.** ✅
`Utilidades/normalizar-formato.ps1`, con **modo simulación obligatorio** y
`-Apply` para escribir. Diez reglas: separador de encabezado, separadores
internos, raya del título, comillas, coma decimal, espacio antes de `%`,
cierre sin negrita, chat en dos variantes y formato del chat antiguo.

**5.2. Normalización de los 32 capítulos.** ✅

| Regla | Cambios |
|---|---|
| R1 separador `---` tras el encabezado | 10 |
| R2 separador interno `---` → `***` | 140 |
| R3 raya del título → guion | 8 |
| R4 comillas tipográficas → rectas | 72 |
| R5 decimal con punto → coma | 6 |
| R6 espacio antes de `%` | 1 |
| R7 cierre `**Continuará…**` → plano | 1 |
| R8/R9 chat `Nombre:` + `"texto"` → `**Nombre:** _texto_` | 14 |
| R10 chat `**Nombre:** "texto"` → `**Nombre:** _texto_` | 10 |

**5.3. Chat.** Los caps. 17 y 18 usaban un tercer formato (`Nombre:` en línea,
mensaje entrecomillado dos líneas después) y el cap. 4 usaba
`**Nombre:** "texto"`. Los **24 mensajes sueltos** quedan ahora en
`**Nombre:** _texto_`. Los 12 entrecomillados que **no** son chat (pantallas,
mensajes globales, la libreta de Ren) se conservan como texto entrecomillado.

**5.4. Tildes de la biblia.** ✅
Los archivos `00`, `01`, `02` y `03` estaban escritos sin tildes. Corregidos
el contenido **y los nombres de archivo**: ahora son `00 - Cómo usar esta
biblia.md`, `07 - Guía para generar capítulos con IA.md`,
`08 - Guía para la Continuidad y pendientes.md`,
`06 - Índice de capítulos.md` y `09 - Lista de capítulos vigente.md`. Las
**0 referencias rotas** se verificaron con un barrido de todos los archivos.

**5.5. Limpieza del índice `06`.** ✅
Eliminado el doble encabezado contradictorio ("# SAGA 1…" seguido de
"# VERSIÓN VIGENTE — ARCOS 1 A 10") y añadida la referencia a la bitácora.

**5.6. Archivado de los prompts ejecutados.** ✅
Los 8 prompts del Arco 4 ya ejecutados pasan a
`ARCO 4 - EL METEORITO DE LA LUNA/_prompts/ejecutados/`.

**5.7. `Registro de Continuidad/`.** ✅
La carpeta que la biblia recomienda desde el principio y que nunca existió:
**32 fichas** (una por capítulo) con función, resumen, personajes, secretos
ocultos, preguntas abiertas, pistas y estado del mundo, más un `README.md` con
la plantilla. Se genera con
`Utilidades/generar-registro-continuidad.ps1`.

**5.8. Sincronización de `05`, `06`, `08`, `09`.** ✅
`09` regenerado con el script (recuentos y totales). `08` actualizado con el
estado de formato, la bitácora y la decisión 11.

**5.9. `AGENTS.md`.** ✅
Actualizado con el canon congelado, la auditoría en verde y el estado real del
proyecto.

**Dos errores que cometí durante la fase, y que el propio script destapó:**

1. **`$Matches` sobrescrito.** En PowerShell, un segundo `-match` dentro de la
   misma condición pisa los grupos de captura. El script capturaba el nombre
   del chat desde el grupo equivocado y escribía `**¿El mensaje?:** _`. El
   auditor no lo detectaba porque no comprobaba el formato de chat.
2. **`$texto_` no es `$texto` + `_`.** El guion bajo es un carácter válido en
   un nombre de variable, así que `"**$nombre:** _$texto_"` interpolaba una
   variable inexistente. El texto del chat salía vacío.

Ambos quedaron corregidos, y **el auditor ahora comprueba el formato de chat**
(`**Nombre:** _texto_` con texto no vacío), que es lo que faltaba para
detectar esa clase de fallo.

**Criterio de aceptación — verificado:**

```
✔ 0 problemas de formato en los 32 capítulos
✔ 0 bloques de diálogo duplicados
✔ 0 referencias rotas entre archivos de la biblia
✔ 09 sincronizado (52.319 palabras)
✔ 32 fichas de continuidad generadas
✔ 4 utilidades de QA en Utilidades/
```

---

## ESTADO FINAL DE LA REVISIÓN

```
52.319 palabras   ·   32 capítulos   ·   0 errores de formato
0 bloques duplicados   ·   109 hallazgos resueltos   ·   6 fases cerradas
```

### Lo que queda para las siguientes fases de la novela

- **Fase 4 (estilo y sensorialidad)** quedó parcialmente absorbida por las fases
  2 y 3. Queda pendiente: reducir "Como si…" (149 usos), "Demasiado + adjetivo"
  (56) y "por primera vez" (27 en 32 capítulos); dar textura sensorial al
  Arco 4; y diversificar el tic de la garganta de Lyra.
- **Arcos 5–10**: los prompts están listos. Antes de escribir el cap. 33 hay
  que aplicar las reglas de formato y de densidad de estilo de `07`, y abrir la
  bitácora en `Registro de Continuidad/`.

---

## 5. HERRAMIENTAS DE APOYO

**Ya entregadas** en `Utilidades/` (verificar con `git status`):

| Script | Función | Estado |
|---|---|---|
| `Utilidades/auditar-duplicados.ps1` | Detecta bloques de N líneas de diálogo repetidos entre capítulos (N=3 por defecto), líneas individuales repetidas y 7 tipos de inconsistencia de formato. Devuelve código de salida 1 si hay hallazgos. | ✅ Funcionando |
| `Utilidades/contar-palabras.ps1` | Recalcula el recuento por capítulo y arco con la métrica de `09`, y **compara con lo anotado en `09`** para detectar desincronía. Flag `-Actualizar09` regenera la tabla. | ✅ Funcionando |

**Cifras que ya devuelve la auditoría** (línea base antes de corregir):

```
Capitulos auditados : 32
Bloques duplicados  : 13        (con ventana N=3)
Problemas de formato: 21
```

> **Regla del proyecto:** el script de duplicados es el guardián de la Fase 2
> y debe ejecutarse **antes** de dar por publicado cualquier capítulo.
> Objetivo: **0 bloques duplicados y 0 problemas de formato**.

---

## 6. BACKLOG POR CAPÍTULO (priorizado)

| Cap | P0 | P1 | P2 | Target palabras |
|---|---|---|---|---:|
| 1 | — | F3 | E1, E3, E4 | 2.313 ✓ |
| 2 | — | **D1 (un corte, no reescritura)** | E1 | 2.169 → ~2.100 (la escena manda) |
| 3 | — | F6 (3 diálogos partidos) | E1, E2 | 1.500–1.700 |
| 4 | — | F6, F3 | E1, E4 | 1.600–1.800 |
| 5 | — | F3 | E1 | 1.541 ✓ |
| 6 | — | F7 | E1, E2 | 1.500–1.700 |
| 7 | — | F3 | E1 | 1.497 ✓ |
| 8 | — | F3 | E1, E4 | 1.601 ✓ |
| 9 | F8 | — | E1, E3 | 1.156 ✓ |
| 10 | — | F3 | E1 | 1.315 ✓ |
| 11 | — | E7 (info-dump) | E1 | 1.145 ✓ |
| 12 | — | **D2 (nueva escena, opcional)**, B17 | E1, E7 | 1.304 ✓ |
| 13 | — | **D2 (POV alienígena, opcional)**, B18, **D6, D7** | E1 | 1.298 ✓ |
| 14 | — | C3 (origen del bloque), B16, D5 | E1, E18 | 1.268 ✓ |
| 15 | — | **D5 (cierre)**, B17 | E1, E23, E24 | 1.088 ✓ |
| 16 | — | C4, **D5, D6, D7**, B20 | E1, E22 | 1.271 ✓ |
| 17 | F1 | B21, B22, **B23**, B31 | E1, E30, E33, E34 | 1.688 ✓ |
| 18 | F1 | **C2 (origen del bloque)**, D8 | E1 | 1.520 ✓ |
| 19 | F1 | **C2, C13, C15, C18 (reescritura)**, B24, B31 | E1, E27, E35 | 1.532 ✓ |
| 20 | F1 | **C1, C17 (reescritura)**, B31 | E1 | 1.504 ✓ |
| 21 | F1 | C11, C19, **B32**, **E25, E26, E28** | E1, E29 | 1.526 ✓ |
| 22 | F1 | **C3, C20 (reescritura)**, **B25**, **E27, E31** | E1, E35 | 1.505 ✓ |
| 23 | F1 | C4, C9, **B26, B27, B32**, **D11, E31, E32** | E1, E29, E30 | 1.519 ✓ |
| 24 | F1 | C4, C9, **B28, B29, B30**, **D10, D11** | E1, E30 | 1.513 ✓ |
| 25 | F1 | C5, C12, C14 | E1, E6, E8 | 1.954 ✓ |
| 26 | F1 | **B3, B8, C6, C13-C15** | E1, E6, E8 | 1.989 ✓ |
| 27 | **A1, B6, B13** | **B2, B3, B8, C6, C13-C15** | E1 | 1.960 ✓ |
| 28 | F1 | B4 | E1, E9 | 1.897 ✓ |
| 29 | F1 | B5, **B3, C7** | E1, E8 | 2.080 ✓ |
| 30 | F1 | **B1, B7** | E1, E9 | 1.954 ✓ |
| 31 | F1 | **A4, B7, C8, C10, C12, C20** | E1, E10 | 2.162 ✓ |
| 32 | F1 | **B9, C5, C9, C10** | E1, E6, E8 | 2.659 ✓ |

---

## 7. CANON CERRADO — NO TOCAR

- La estructura de 88 capítulos, 4 sagas y 10 arcos.
- El orden de las revelaciones de los arcos 5–10 (ya revisados en la biblia).
- La muerte de Daichi (cap. 75), la supervivencia de Ryo (cap. 70).
- El rol del Administrador vs. el representante enmascarado.
- Que el símbolo **aparece** en el cap. 32 y queda como cicatriz en el 88.
- Que la compatibilidad 97–99 % es una pista, no un romance.
- Las frases guía de cada personaje (`02`/`03`).
- La Trilángulo se resuelve en el Arco 10, con Aoi.
- "Control antes que fuerza" puede y debe repetirse (es un motivo).
- El nombre de la madre y la abuela de Aoi (pendiente por decisión del autor).

---

## 8. CHECKLIST DE QA (por capítulo, tras la Fase 5)

```
[ ] Encabezado: 3 líneas + "---"
[ ] Cierre: "Continuará…" plano  (o "**FIN DEL ARCO N.**")
[ ] Sin comillas mixtas en el archivo
[ ] Chat siempre en "**Nombre:** _texto_"
[ ] Separadores: "---" entre capítulos, "***" entre escenas
[ ] Decimales con coma; % con espacio
[ ] Ningún "Arc N" ni nombre de arco en el texto
[ ] Ningún bloque de 3+ líneas duplicado con otro capítulo
[ ] Ningún "Observador" antes del cap. 32 (salvo "observadores" alienígenas)
[ ] El símbolo no aparece bajo la piel antes del cap. 32
[ ] Los horarios y días no se contradicen con la cronología de 08
[ ] La geografía vertical de la Arena es consistente (arriba/medio/abajo)
[ ] Todo lo que el personaje dice, lo sabe (§2 de 08)
[ ] >= 3 objetivos narrativos cumplidos (regla de la biblia)
[ ] El cierre deja gancho (no "Continuará" vacío)
```

> **Herramienta de QA:** antes de dar por bueno un capítulo, ejecutar
> `Utilidades/auditar-duplicados.ps1` (ver §5). Un capítulo no se publica si
> el script reporta un bloque de 3+ líneas repetido.

---

## 9. RIESGOS

| Riesgo | Mitigación |
|---|---|
| Reescribir el cap. 2 rompe las semillas del cap. 4 | El cap. 2 sólo pierde **escenas repetidas**; las semillas (abuela, "otra vez se sentó al final", la silla, los satélites, el glitch) se conservan |
| Ampliar el Arco 2 desbalancea los arcos 3–4 | Fijar el rango 1.500–2.000 y respetar el orden de revelaciones ya definido en `05`/`06` |
| Los scripts de formato corrompen texto | Modo `--dry-run` obligatorio + revisión del diff + commit por fase |
| Se "arregla" algo que era intencionado | Cada corrección de la Fase 1 está listada con su razón; el canon cerrado (§7) es intocable |
| La biblia se desincroniza otra vez | `09` se regenera con script; `08` se actualiza al final de cada fase, no al final del proyecto |

---

## 10. ORDEN RECOMENDADO DE EJECUCIÓN

```
Fase 0 (decisiones)          →  Fase 1 (P0)         →  Fase 2 (duplicados)
                            →  Fase 3 (estructura) →  Fase 4 (estilo)
                            →  Fase 5 (formato + biblia)
```

Cada fase termina con **commit** y actualización de `08`/`09`, de modo que el
repositorio nunca queda incoherente aunque se interrumpa el trabajo.
