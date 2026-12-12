<#
    normalizar-formato.ps1
    ---------------------------------------------------------------------------
    Normaliza el formato de los capítulos escritos de RESONANCIA según las
    reglas fijadas en la Fase 0 de revisión (ver `07` §FORMATO DEL TEXO).

    Reglas aplicadas:

      R1  Encabezado: 3 líneas + línea "---" + cuerpo. Si falta el "---",
          se inserta con una línea en blanco a cada lado.
      R2  Separadores internos: "---" pasa a "***" (corte de escena).
          El "---" del encabezado NO se toca.
      R3  Línea de capítulo: la raya (—) del título pasa a guion (-).
      R4  Comillas: las tipográficas ( " ) pasan a rectas ( " ).
      R5  Porcentajes: el decimal con punto pasa a coma (0.9 % -> 0,9 %).
      R6  Porcentajes: siempre un espacio antes de % (87% -> 87 %).
      R7  Cierre: "**Continuará…**" pasa a "Continuará…" (sin negrita).
      R8  Chat: "Nombre:" + línea en blanco + "texto"  ->  **Nombre:** _texto_
      R9  Chat: "X escribió:" + línea en blanco + "texto"  ->  **Nombre:** _texto_

    Uso:
        pwsh -File .\Utilidades\normalizar-formato.ps1            (simulación)
        pwsh -File .\Utilidades\normalizar-formato.ps1 -Apply    (escribe)

    El modo simulación NO modifica ningún archivo: solo informa.
#>

[CmdletBinding()]
param(
    [switch] $Apply,
    [string] $Raiz = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'

$dirs = Get-ChildItem -Path $Raiz -Directory | Where-Object { $_.Name -match '^ARCO \d+' -and $_.Name -notmatch '^\d+$' }
$archivos = @()
foreach ($d in $dirs) {
    $archivos += Get-ChildItem $d.FullName -File -Filter '*.md' | Where-Object { $_.Name -match '^Capitulo \d+ - .+\.md$' }
}
$archivos = $archivos | Sort-Object Name

Write-Host ""
Write-Host "=== NORMALIZACION DE FORMATO — $($archivos.Count) capítulos ===" -ForegroundColor Cyan
if (-not $Apply) { Write-Host "    MODO SIMULACION (no se escribe nada). Usa -Apply para aplicar." -ForegroundColor Yellow }
Write-Host ""

$resumen = @{}

function Registrar($clave, $n) {
    if (-not $resumen.ContainsKey($clave)) { $resumen[$clave] = 0 }
    $resumen[$clave] += $n
}

foreach ($f in $archivos) {
    $original = Get-Content $f.FullName -Encoding UTF8
    $l = New-Object System.Collections.Generic.List[string]
    foreach ($x in $original) { $l.Add($x) }

    # ---------- R1: encabezado + separador ----------
    $idxCap = -1
    for ($i = 0; $i -lt $l.Count; $i++) { if ($l[$i] -match '^##\s*Cap') { $idxCap = $i; break } }
    if ($idxCap -lt 0) { Write-Host "  $($f.Name): no se encuentra el encabezado '## Capítulo'. Se omite." -ForegroundColor Yellow; continue }

    # el separador de encabezado es el primer '---' posterior al título
    $sepIdx = -1
    for ($i = $idxCap + 1; $i -lt [Math]::Min($idxCap + 6, $l.Count); $i++) { if ($l[$i] -eq '---') { $sepIdx = $i; break } }
    if ($sepIdx -lt 0) {
        # insertar '---' con línea en blanco a cada lado
        $l.Insert($idxCap + 2, '---')
        $l.Insert($idxCap + 3, '')
        $sepIdx = $idxCap + 2
        Registrar 'R1 separador de encabezado añadido' 1
    }

    # ---------- R2: separadores internos -> ***
    for ($i = $sepIdx + 1; $i -lt $l.Count; $i++) {
        if ($l[$i] -eq '---') { $l[$i] = '***'; Registrar 'R2 separador interno --- -> ***' 1 }
    }

    # ---------- R3: raya del título de capítulo -> guion ----------
    for ($i = 0; $i -lt $l.Count; $i++) {
        if ($l[$i] -match '^##\s*Cap') {
            $nuevo = $l[$i] -replace '^(\##\s*Cap\S+\s+\d+)\s*[\u2010-\u2015-]\s*', '$1 - '
            if ($nuevo -ne $l[$i]) { $l[$i] = $nuevo; Registrar 'R3 raya del título -> guion' 1 }
            break
        }
    }

    # ---------- R8/R9: chat ----------
    $i = 0
    while ($i -lt $l.Count - 2) {
        $nombre = $null; $texto = $null; $inicio = $i; $fin = $i

        # caso R9: 'X escribió:' + blanco + '"texto"'
        # OJO: cada -match sobrescribe $Matches, así que el nombre se captura
        # ANTES de comprobar el texto, o se mezclan los grupos.
        if ($l[$i] -match '^([A-Z\u00C0-\u00DC][\w\u00C0-\u00DC]+)\s+escribió:\s*$') {
            $nombre = $Matches[1]
            if ($l[$i+1] -eq '' -and $l[$i+2] -match '^"(.+)"\s*$') { $texto = $Matches[1]; $fin = $i + 2 }
            else { $nombre = $null }
        }
        # caso R8: 'Nombre:' + blanco + '"texto"'
        elseif ($l[$i] -match '^([A-Z\u00C0-\u00DC][\w\u00C0-\u00DC]+):\s*$') {
            $nombre = $Matches[1]
            if ($l[$i+1] -eq '' -and $l[$i+2] -match '^"(.+)"\s*$') { $texto = $Matches[1]; $fin = $i + 2 }
            else { $nombre = $null }
        }

        if ($nombre) {
            # OJO: "$texto_" se interpretaria como la variable $texto_.
            # Hay que concatenar de forma explicita.
            $chat = '**' + $nombre + ':** _' + $texto + '_'
            $l.RemoveRange($inicio, $fin - $inicio + 1)
            $l.Insert($inicio, $chat)
            Registrar 'R8/R9 chat normalizado a **Nombre:** _texto_' 1
            $i = $inicio + 1
            continue
        }
        $i++
    }

    # ---------- R4/R5/R6/R7: texto ----------
    for ($i = 0; $i -lt $l.Count; $i++) {
        $t = $l[$i]
        $n = $t
        # R4 comillas tipográficas -> rectas
        if ($n -match '[\u201C\u201D]') { $n = $n -replace '\u201C', '"' -replace '\u201D', '"'; Registrar 'R4 comillas tipográficas -> rectas' 1 }
        # R5 decimal con punto antes de % -> coma
        if ($n -match '(\d)\.(\d+)(\s*%)') { $n = $n -replace '(\d)\.(\d+)(\s*%)', '$1,$2$3'; Registrar 'R5 decimal -> coma' 1 }
        # R6 espacio antes de % (solo si no lo hay)
        if ($n -match '(\d)%') { $n = $n -replace '(\d)%', '$1 %'; Registrar 'R6 espacio antes de %' 1 }
        # R10 chat con comillas rectas -> cursiva:  **Nombre:** "texto"  ->  **Nombre:** _texto_
        if ($n -match '^(\*\*[A-Z\u00C0-\u00DC][\w\u00C0-\u00DC]*:\*\*)\s+"(.*)"\s*$') {
            $n = $Matches[1] + ' _' + $Matches[2] + '_'
            Registrar 'R10 chat **Nombre:** "texto" -> _texto_' 1
        }
        # R7 cierre en negrita
        if ($n -eq '**Continuará…**') { $n = 'Continuará…'; Registrar 'R7 cierre sin negrita' 1 }
        $l[$i] = $n
    }

    $nuevoTexto = ($l -join "`n")
    $viejoTexto = ($original -join "`n")
    if ($nuevoTexto -ne $viejoTexto) {
        if ($Apply) {
            $utf8SinBOM = New-Object System.Text.UTF8Encoding($false)
            [System.IO.File]::WriteAllText($f.FullName, $nuevoTexto + "`n", $utf8SinBOM)
            Write-Host ("  OK  {0}" -f $f.Name) -ForegroundColor Green
        } else {
            Write-Host ("  --  {0}  (cambios pendientes)" -f $f.Name) -ForegroundColor DarkGray
        }
    }
}

Write-Host ""
Write-Host "=== RESUMEN DE CAMBIOS ===" -ForegroundColor Cyan
if ($resumen.Count -eq 0) { Write-Host "  Nada que normalizar." -ForegroundColor Green }
else { foreach ($k in ($resumen.Keys | Sort-Object)) { Write-Host ("  {0,-45} {1,4}" -f $k, $resumen[$k]) } }
Write-Host ""
if ($Apply) { Write-Host "  Modificado. Revisa el diff antes de hacer commit." -ForegroundColor Yellow }
else { Write-Host "  Simulación. Ejecuta con -Apply para escribir los cambios." -ForegroundColor Yellow }
