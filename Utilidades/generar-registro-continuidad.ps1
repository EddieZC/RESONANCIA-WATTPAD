<#
    generar-registro-continuidad.ps1
    ---------------------------------------------------------------------------
    Genera una ficha por capítulo en `Registro de Continuidad/`, tomando:
      - Función, Resumen y Siembra  ->  06 - Índice de capítulos.md
      - Conteo de palabras          ->  09 - Lista de capítulos vigente.md
      - Día y fase                  ->  tabla de este script (canon de la Fase 0)
      - Personajes y secretos       ->  tabla de este script

    Se ejecuta una vez tras cada bloque de capítulos nuevos.
#>

[CmdletBinding()]
param(
    [string] $Raiz = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'
$enc = New-Object System.Text.UTF8Encoding($false)

# --- datos de canon ---------------------------------------------------------
# num | titulo | arco | dia | fase | POV | personajes | secretos | preguntas
$datos = @(
 @{n=1;  t='El Chico del Último Asiento';      a=1; d='Día 1 (lunes)'; f='Fase 01 — Clasificación (todavía no anunciada)'; p='Ren'; g=@('Ren','Aoi','Miyako','Takumi','Yui','Mika'); s=@('Qué es la Resonancia de Ren y por qué la mano le tiembla','Qué vio el sistema al detectarlo (la arena del sueño)','Qué sabe el profesor que entra en la sala de maestros'); q=@('¿Qué vio Ren en la luna?','¿Qué le abrió la mano?')},
 @{n=2;  t='La Idiota de la Casa de al Lado';  a=1; d='Día 1 (lunes) — mismo día que el cap. 1'; f='Fase 01 — Clasificación'; p='Aoi'; g=@('Aoi','Ren','Mika','Haru','la madre de Aoi','la abuela de Aoi'); s=@('Por qué la abuela dice "otra vez se sentó al final"','Qué sabe la familia Kanzaki que Aoi no','Que los tres satélites desaparecieron sobre la Luna'); q=@('¿Quién es "el chico de la ventana" para la abuela?','¿Qué le pasa a la abuela de verdad?')},
 @{n=3;  t='El Chico que Nunca Terminaba las Peleas'; a=1; d='Día 2 (martes)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Aoi','Mika','el chico de primer año','tres agresores','Takumi'); s=@('Que Ren sabe pelear y lo esconde','Qué le pasó a Ren dos años atrás en el callejón','Por qué Takumi repite "control antes que fuerza"'); q=@('¿Qué se le escapó a Ren hace dos años?','¿Quién grabó el video?')},
 @{n=4;  t='La Clasificación Invisible';        a=1; d='Día 3 (miércoles)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Aoi','Yui','Takumi','Miyako'); s=@('Que el sistema registra a Ren y lo clasifica como SIN CLASIFICAR','Qué son la tabla I.R. y la sincronización','Que los permisos que piden las apps no son normales'); q=@('¿Quién controla la tabla I.R.?','¿Qué significa "sujeto detectado"?')},
 @{n=5;  t='Lo Que Nunca Pudimos Decir';        a=1; d='Día 4-5 (jueves-viernes)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Aoi','Takumi','Miyako','Yui'); s=@('Que la familia se va del país y Aoi no se lo dice','Qué quería confesar Aoi y por qué se interrumpió','Qué son las alertas globales'); q=@('¿Qué iba a confesar Aoi?','¿A dónde se mudan y por qué?')},
 @{n=6;  t='Señales Sobre la Luna';             a=1; d='Día 6 (sábado)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Aoi','Haru','Yui','Takumi','Miyako'); s=@('Que los pulsos no vienen de la Luna sino de detrás','Que alguien está contando','Que la fila de Ren en la tabla parpadea'); q=@('¿Qué hay detrás de la Luna?','¿Qué cuenta la cuenta atrás?')},
 @{n=7;  t='El Día Más Normal del Mundo';        a=1; d='Día 7 (domingo)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Aoi','Yui','Miyako','Takumi'); s=@('Que la luz sobre el festival no es un fuego artificial','Que Aoi le pide una promesa con fecha'); q=@('¿Qué era la luz geométrica?','¿Qué le pasa a Yui con el juego?')},
 @{n=8;  t='Algo Se Está Acercando';            a=1; d='Día 8-9 (lunes-martes)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Aoi','Yui','Takumi','Miyako'); s=@('Que la empresa congela la mudanza','Que hay una sombra colosal sobre las nubes','Qué le pasa a la madre de Aoi'); q=@('¿Qué son las zonas que se apagan?','¿Por qué la madre de Aoi sigue en el hospital?')},
 @{n=9;  t='El Cielo Se Rompió';                a=1; d='Día 10 (miércoles)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Aoi','Yui','Takumi','Miyako'); s=@('Que la evaluación está dirigida a individuos','Que a Ren le reconoció el pecho','Que las naves no atacan: evalúan'); q=@('¿Qué significa "evaluación" exactamente?','¿Por qué a Ren?')},
 @{n=10; t='El Día Que el Mundo Se Detuvo';      a=2; d='Día 10-11 (miércoles-jueves)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Aoi','Yui','Takumi','Miyako'); s=@('Que el Protocolo de Arena es anterior a la humanidad','Que la Arena se está construyendo sobre las ciudades'); q=@('¿Quién evalúa a la Tierra?','¿Qué se construye en el cielo?')},
 @{n=11; t='La Clasificación del Planeta Tierra'; a=2; d='Día 12 (viernes)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Aoi','Yui','Takumi','Miyako'); s=@('Que la Tierra es una Civilización Emergente Nivel 0','Que Ren es PENDIENTE y Aoi es observación secundaria','Que el sistema elige anillos por prioridad de observación'); q=@('¿Por qué Ren es PENDIENTE?','¿Qué se hace con una civilización "descartada"?')},
 @{n=12; t='Error de Selección';                a=2; d='Arena Día 1 (sábado)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Mika','Aoi','Yui','la figura enmascarada'); s=@('Que Ren es un error de proximidad y el sistema no yerra','Que el sistema detecta que Ren analiza en silencio','Que el traslado a la Arena es a las 06:00'); q=@('¿Qué es un "error de proximidad"?','¿Qué va a evaluar la Arena?')},
 @{n=13; t='El Primer Combatiente Humano';       a=2; d='Arena Día 2 (domingo)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Daichi','Mika','Aoi','Yui','Takumi','la figura enmascarada','el alienígena'); s=@('Que Daichi tiene madre y hermana menor','Que el alien evalúa y no compite','Que el sistema registró la lectura táctica de Ren'); q=@('¿Cuánto resiste un humano?','¿Qué busca la Arena en la resistencia?')},
 @{n=14; t='No Todo Es Pelear';                 a=2; d='Arena Día 3 (lunes)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Haru','Mika','Aoi','Yui','Miyako','Takumi'); s=@('Que la fuerza es una variable menor','Que el patrón de Ren coincide en un 87 % con el de Haru','Que Ren es candidato a evaluación cognitiva'); q=@('¿Qué mide una evaluación cognitiva?','¿Qué es la "compatibilidad" que la Arena repite?')},
 @{n=15; t='Aoi También Fue Seleccionada';      a=2; d='Arena Día 4 (martes)'; f='Fase 02 — Compatibilidad (anunciada)'; p='Ren'; g=@('Ren','Aoi','Mika','Yui','Takumi','la figura enmascarada'); s=@('Que Aoi es seleccionada por Resonancia emocional','Que la lectura de intenciones detecta su miedo','Que Aoi guarda el llavero de gato'); q=@('¿Qué le preguntaron a Aoi?','¿Por qué lacompatibilidad llega hasta ella?')},
 @{n=16; t='La Derrota que Duele de Verdad';     a=2; d='Arena Día 5 (miércoles)'; f='Fase 02 — Compatibilidad (anunciada)'; p='Ren'; g=@('Ren','Mateo','Mika','Aoi','Yui','Takumi','la figura enmascarada'); s=@('Que la Arena usa a los suyos como arma','Que Mateo se rindió por amor','Que viene la fase de compatibilidad'); q=@('¿La Arena tiene derecho a usar a la familia?','¿Qué buscaban en Mateo?')},
 @{n=17; t='El Asiento Más Lejano';             a=3; d='Arena Día 8 (sábado)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Lyra','Mika','Aoi','Takumi','la figura enmascarada'); s=@('Que Lyra es una observadora alienígena','Que Lyra fue enviada al fondo por algo','Que el sistema no deja a Ren cambiar de asiento'); q=@('¿Qué busca Lyra exactamente?','¿Por qué el sistema insiste con su asiento?')},
 @{n=18; t='La Chica Que No Sabía Fumar';       a=3; d='Arena Día 8 (sábado)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Lyra','Mika','Aoi'); s=@('Que Lyra está aquí por él','Que Lyra no sabe fumar','Que Aoi la ve y no confía'); q=@('¿Por qué Lyra está enviada?','¿Qué sabe Lyra que Ren no?')},
 @{n=19; t='Por Qué Eres Diferente';            a=3; d='Arena Día 9 (domingo)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Lyra','Mika','Aoi'); s=@('Que la lectura de Ren sale en blanco','Que alguien lo escondió','Que Lyra reconoce el símbolo del expediente de Ren'); q=@('¿De qué lo escondieron?','¿Qué hace Lyra en su planeta?')},
 @{n=20; t='Celos Innecesarios';                a=3; d='Arena Día 10 (lunes)'; f='Fase 01 — Clasificación'; p='Aoi'; g=@('Aoi','Ren','Lyra','Mika','Yui'); s=@('Que Lyra llama a Aoi "vínculo emocional primario"','Que en el mundo de Lyra las promesas son deudas','Que Aoi tiene miedo de perder a Ren, no celos de orgullo'); q=@('¿Por qué Lyra insiste en observarlo?','¿Qué va a pasar cuando Ren se ausente?')},
 @{n=21; t='El Humano Más Cobarde';             a=3; d='Arena Día 11-12 (martes-miércoles)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Aoi','Mika','Lyra','Tomo','el alienígena menor','Takumi'); s=@('Que Ren rescató a Tomo y lo llamaron cobarde','Que Takumi también perdió algo y no supo recuperarlo','Que el sistema registró EVASIÓN ACTIVA'); q=@('¿Qué perdió Takumi?','¿Qué busca el sistema en quien evita el combate?')},
 @{n=22; t='La Competencia Gamer';              a=3; d='Arena Día 13 (jueves)'; f='Fase 01 — Clasificación'; p='Ren'; g=@('Ren','Haru','Mika','Lyra','Aoi','Yui','Miyako'); s=@('Que Ren anticipa el 91 % de las jugadas ganadoras','Que el sistema lo etiqueta como SUJETO R','Que Lyra ve a Ren leer a la gente, no la prueba'); q=@('¿Qué significa "sujeto R"?','¿Quién vigila a Haru?')},
 @{n=23; t='Compatibilidad Anormal';           a=3; d='Arena Día 14 (viernes)'; f='Fase 02 — Compatibilidad'; p='Ren'; g=@('Ren','Lyra','Mika','Aoi','Yui','la figura enmascarada','el consejo'); s=@('Que la compatibilidad de Ren y Lyra es del 97-99 %','Que el bloqueo del expediente es anterior a la Arena','Que el consejo debate eliminarlo'); q=@('¿Qué significa una compatibilidad fuera de rango?','¿Quién puso el bloqueo y por qué?')},
 @{n=24; t='Expediente Restringido';            a=3; d='Arena Día 15 (viernes)'; f='Fase 02 — Compatibilidad'; p='Lyra'; g=@('Lyra','Ren','Mika','Aoi','el consejo'); s=@('Que el expediente R-0001 se registró antes de que Ren naciera','Que "si este individuo despierta, la Arena dejará de existir"','Que Lyra es la observadora que la mandó a investigar'); q=@('¿Quién es el sujeto R?','¿Qué significa que el expediente esté "eliminado"?')},
 @{n=25; t='Zona Restringida';                 a=4; d='Arena Día 16 (sábado)'; f='Fase 02 — Compatibilidad (anticipada)'; p='Ren'; g=@('Ren','Lyra','Mika','Aoi','Haru','los observadores'); s=@('Que existe el Proyecto Luna','Que el consejo discute "contención"','Que el sistema llama "sujeto R" a Ren'); q=@('¿Qué es el Proyecto Luna?','¿Qué significa "el núcleo"?')},
 @{n=26; t='El Meteorito Fantasma';            a=4; d='Arena Día 17 (domingo)'; f='Fase 02 — Compatibilidad'; p='Ren'; g=@('Ren','Lyra','Aoi','Mika'); s=@('Que un meteorito dirigido impactó la Luna hace milenios','Que el Corazón del Meteorito amplifica, altera o bloquea la Resonancia','Que hay una civilización tachada en la lista'); q=@('¿Quién puso el meteorito?','¿Qué es el "Observador" tachado?')},
 @{n=27; t='El Humano de Resonancia Anómala';   a=4; d='Arena Día 18 (lunes)'; f='Fase 02 — Compatibilidad'; p='Ren'; g=@('Ren','Lyra','Aoi','Haru'); s=@('Que R-0001 dice "EL SUJETO NO FUE CREADO. FUE ESPERADO"','Que Lyra fue enviada por su familia a investigarlo','Que la vinculación está bloqueada'); q=@('¿Quién lo registró así?','¿Qué es la vinculación?')},
 @{n=28; t='Quiero Llevarte a Mi Planeta';       a=4; d='Arena Día 18 (lunes, noche)'; f='Fase 02 — Compatibilidad'; p='Ren'; g=@('Ren','Lyra','Aoi','Mika'); s=@('Que Lyra puede sacar a Ren de la Tierra','Que su bloqueo biológico la mata si intenta decir la verdad','Que solo pudo escribir "LUNA"'); q=@('¿Qué hay en el planeta de Lyra?','¿Qué es exactamente "LUNA"?')},
 @{n=29; t='Los Que Nunca Regresaron';          a=4; d='Arena Día 19 (miércoles)'; f='Fase 02 — Compatibilidad'; p='Ren'; g=@('Ren','Haru','Aoi','Mika','Lyra'); s=@('Que los participantes con Resonancia alta desaparecen cada doce años, tres meses y siete días','Que hay un niño de nueve años archivado que no debía sobrevivir','Que "EL TERCERO ESTÁ EN CAMINO"'); q=@('¿Quién es el primero, que "no regresó"?','¿Qué se hace con los desaparecidos?')},
 @{n=30; t='El Último Asiento';                 a=4; d='Arena Día 20 (miércoles)'; f='Fase 02 — Compatibilidad'; p='Ren'; g=@('Ren','Aoi','Mika','Haru','Lyra'); s=@('Que el sistema lleva registrando a Ren desde el primer día','Que la reubicación al anillo 1 es inevitable','Que el anillo 1 no es una grada sino una puerta'); q=@('¿Qué hay detrás de la puerta?','¿Por qué ahora?')},
 @{n=31; t='La Decisión';                      a=4; d='Arena Día 21 (jueves)'; f='Fase 02 — Compatibilidad'; p='Ren'; g=@('Ren','Aoi','Lyra','Mika','Haru'); s=@('Que Lyra solo puede abrir hasta la puerta','Que el grupo se forma sin secretos','Que Aoi entrega la estrella y se queda el gato'); q=@('¿Qué hay en la cámara de resonancia?','¿Qué decidirá Ren cuando llegue?')},
 @{n=32; t='La Puerta Prohibida';               a=4; d='Arena Día 21 (jueves, noche)'; f='Fase 02 — Compatibilidad'; p='Ren'; g=@('Ren','Aoi','Lyra','Mika','Haru','el representante','el consejo'); s=@('Que la Arena se creó para encontrar al Último Observador','Que el símbolo aparece en la mano de Ren','Que el consejo lo llama "el heredero"'); q=@('¿Quién es el Último Observador?','¿Qué va a pasar con la Luna?')}
)

# --- leer 06 ----------------------------------------------------------------
$ruta06 = Join-Path $Raiz 'BIBLIA DE LA NOVELA\06 - Índice de capítulos.md'
$texto06 = Get-Content $ruta06 -Raw -Encoding UTF8
function Get-Campo([int]$num, [string]$campo) {
    $m = [regex]::Match($texto06, "(?ms)^###\s*$num\.\s*(.+?)\r?\n(.*?)(?=^###\s|\z)")
    if (-not $m.Success) { return '' }
    $c = [regex]::Match($m.Groups[2].Value, "(?ms)^\*\*${campo}:\*\*\s*(.+?)\r?\n\r?\n")
    if ($c.Success) { return ($c.Groups[1].Value -replace '\s+', ' ').Trim() }
    return ''
}

# --- leer 09 (conteo) --------------------------------------------------------
$ruta09 = Join-Path $Raiz 'BIBLIA DE LA NOVELA\09 - Lista de capítulos vigente.md'
$texto09 = Get-Content $ruta09 -Raw -Encoding UTF8
function Get-Palabras([int]$num) {
    $m = [regex]::Match($texto09, "(?m)^\|\s*$num\s*\|[^|]*\|\s*([\d\.]+)\s*\|")
    if ($m.Success) { return $m.Groups[1].Value }
    return '—'
}

# --- generar ----------------------------------------------------------------
$destino = Join-Path $Raiz 'Registro de Continuidad'
New-Item -ItemType Directory -Force -Path $destino | Out-Null

foreach ($d in $datos) {
    $funcion = Get-Campo $d.n 'Función'
    $resumen = Get-Campo $d.n 'Resumen'
    $siembra = Get-Campo $d.n 'Siembra'
    $palabras = Get-Palabras $d.n

    $personajes = ($d.g | ForEach-Object { "- $_" }) -join "`n"
    $secretos = ($d.s | ForEach-Object { "- $_" }) -join "`n"
    $preguntas = ($d.q | ForEach-Object { "- $_" }) -join "`n"

    $md = @"
# CAPÍTULO $($d.n) — $($d.t)

**Arco:** $($d.a) · **Momento:** $($d.d) · **POV:** $($d.p) · **Extensión:** $palabras palabras

## Función

$funcion

## Resumen

$resumen

## Personajes que aparecen

$personajes

## Secretos que siguen ocultos

$secretos

## Preguntas abiertas

$preguntas

## Pistas sembradas

$siembra

## Estado del mundo

- **Momento del arco:** $($d.f)
- **Línea del arco:** $($d.d)

---
> Actualiza esta ficha si el capítulo se corrige. La fuente de verdad del
> estado global es ``08 - Guía para la Continuidad y pendientes.md``.
"@

    $nombre = '{0:D2} - {1}.md' -f $d.n, $d.t
    $nombre = $nombre -replace '[\\/:*?"<>|]', '-'
    [System.IO.File]::WriteAllText((Join-Path $destino $nombre), ($md -replace "`r`n", "`n") + "`n", $enc)
}

Write-Host ""
Write-Host "=== REGISTRO DE CONTINUIDAD ===" -ForegroundColor Cyan
Write-Host ("  Fichas generadas: {0}" -f $datos.Count) -ForegroundColor Green
Write-Host ("  Destino: {0}" -f $destino)
