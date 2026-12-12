<#
    auditar-duplicados.ps1
    ---------------------------------------------------------------------------
    Audita los capítulos escritos de RESONANCIA buscando:

      1. Bloques de N líneas de diálogo repetidos entre capítulos distintos
         (por defecto N = 3). Es el detector de "calcos" (copy-paste).
      2. Líneas de diálogo individuales repetidas entre capítulos.
      3. Inconsistencias de formato:
         - encabezado sin separador "---"
         - cierre distinto de "Continuará…" / "**FIN DEL ARCO N.**"
         - comillas rectas y tipográficas mezcladas en el mismo archivo
         - decimales con punto en vez de coma
         - porcentajes sin espacio antes de %
         - nombre de capítulo sin tildes en el encabezado

    Uso:
        pwsh -File .\Utilidades\auditar-duplicados.ps1
        pwsh -File .\Utilidades\auditar-duplicados.ps1 -N 4
        pwsh -File .\Utilidades\auditar-duplicados.ps1 -SoloArcos 2,3

    Salida: informe por consola. Devuelve código de salida 1 si hay hallazgos
    de nivel "ERROR" (bloques duplicados o formato roto), 0 si todo está bien.
#>

[CmdletBinding()]
param(
    [int]    $N = 3,
    [int]    $NLinea = 1,
    [string] $SoloArcos = '',
    [string] $Raiz = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'
$encoding = [System.Text.Encoding]::UTF8

# --- Localizar capítulos -----------------------------------------------------
$patronCap = 'Capitulo\s+(\d+)\s+-\s+(.+)\.md$'
$capítulos = Get-ChildItem -Path $Raiz -Recurse -File -Filter '*.md' |
    Where-Object { $_.FullName -notmatch '\\.obsidian' -and $_.FullName -notmatch '\\BIBLIA' -and $_.FullName -notmatch '\\_prompts' } |
    Where-Object { $_.Name -match $patronCap } |
    ForEach-Object {
        $num = [int]([regex]::Match($_.Name, $patronCap).Groups[1].Value)
        $arco = if ($_.FullName -match 'ARCO\s+(\d+)') { [int]$Matches[1] } else { 0 }
        [pscustomobject]@{
            Num = $num; Arco = $arco
            Archivo = $_.FullName
            Nombre = $_.Name
        }
    } | Sort-Object Num

if (-not $capítulos) { Write-Host "No se encontraron capítulos." -ForegroundColor Red; exit 2 }

if ($SoloArcos) {
    $arcosPedidos = $SoloArcos -split ',' | ForEach-Object { [int]$_.Trim() }
    $capítulos = $capítulos | Where-Object { $arcosPedidos -contains $_.Arco }
}

Write-Host ""
Write-Host ("=== AUDITORÍA DE DUPLICADOS — {0} capítulos (ventana N={1}) ===" -f $capítulos.Count, $N) -ForegroundColor Cyan
Write-Host ""

# --- Recolectar líneas de diálogo --------------------------------------------
$patronLinea = '^—|^"|^\*\*[A-Z]'
$flat = New-Object System.Collections.Generic.List[object]
foreach ($cap in $capítulos) {
    $lineas = Get-Content $cap.Archivo -Encoding UTF8
    for ($i = 0; $i -lt $lineas.Count; $i++) {
        $t = $lineas[$i].Trim()
        if ($t -match $patronLinea) {
            $flat.Add([pscustomobject]@{ T = $t; Cap = $cap.Num; Linea = $i + 1 })
        }
    }
}

# --- 1. Bloques duplicados ----------------------------------------------------
$bloques = @{}
for ($i = 0; $i -le $flat.Count - $N; $i++) {
    $clave = (0..($N - 1) | ForEach-Object { $flat[$i + $_].T }) -join "`u{241F}"
    if (-not $bloques.ContainsKey($clave)) { $bloques[$clave] = New-Object System.Collections.Generic.List[int] }
    $bloques[$clave].Add($i)
}

$errores = 0
$vistos = @{}
foreach ($clave in $bloques.Keys) {
    $pos = $bloques[$clave]
    if ($pos.Count -lt 2) { continue }
    $caps = $pos | ForEach-Object { $flat[$_].Cap } | Sort-Object -Unique
    if ($caps.Count -lt 2) { continue }        # sólo entre capítulos distintos
    if ($vistos.ContainsKey($clave)) { continue }
    $vistos[$clave] = $true

    $posiciones = ($pos | ForEach-Object { "cap.{0}:{1}" -f $flat[$_].Cap, $flat[$_].Linea }) -join '  |  '
    $cabecera = "[BLOQUE x{0}] {1}" -f $pos.Count, $posiciones
    Write-Host $cabecera -ForegroundColor Yellow
    Write-Host ("            " + ($clave -replace "`u{241F}", ' / '))
    $errores++
}

if ($errores -eq 0) {
    Write-Host "[OK] Ningun bloque de $N+ lineas repetido entre capítulos." -ForegroundColor Green
} else {
    Write-Host ("[!] {0} bloques duplicados." -f $errores) -ForegroundColor Red
}

# --- 2. Lineas individuales repetidas ----------------------------------------
if ($NLinea -gt 0) {
    Write-Host ""
    $lineasRep = $flat | Group-Object T | Where-Object { $_.Count -ge $NLinea }
    $lineasRep = $lineasRep | Sort-Object Count -Descending
    if ($lineasRep) {
        Write-Host "--- Lineas de dialogo repetidas (>= $NLinea veces) ---" -ForegroundColor Cyan
        foreach ($g in $lineasRep) {
            $caps = $g.Group.Cap | Sort-Object -Unique
            if ($caps.Count -lt 2) { continue }
            $pos = ($g.Group | ForEach-Object { "cap.{0}:{1}" -f $_.Cap, $_.Linea }) -join ', '
            Write-Host ("  x{0,-3} {1}" -f $g.Count, $g.Name) -ForegroundColor DarkGray
            Write-Host ("        {0}" -f $pos) -ForegroundColor DarkGray
        }
    }
}

# --- 3. Formato ---------------------------------------------------------------
Write-Host ""
Write-Host "--- Formato ---" -ForegroundColor Cyan
$problemas = @()
$guiones = @()
$sinTildes = @()
foreach ($cap in $capítulos) {
    $lineas = Get-Content $cap.Archivo -Encoding UTF8
    $texto  = ($lineas -join "`n")

    # encabezado: se espera '# RESONANCIA' + '## ARCO' + '## Capítulo' + '---'
    if ($lineas.Count -lt 8 -or ($lineas[0..6] -notcontains '---')) {
        $problemas += "cap.{0}: falta el separador '---' tras el encabezado" -f $cap.Num
    }
    # cierre
    $noVacias = $lineas | Where-Object { $_.Trim() -ne '' }
    $cierre = $noVacias[-1].Trim()
    if ($cierre -ne 'Continuará…' -and $cierre -notmatch '^\*\*FIN DEL ARCO \d+\.\*\*$') {
        $problemas += "cap.{0}: cierre inesperado -> '{1}'" -f $cap.Num, $cierre
    }
    # comillas mezcladas
    $rectas = ([regex]::Matches($texto, '"')).Count
    $tipog  = ([regex]::Matches($texto, '[“”]')).Count
    if ($rectas -gt 0 -and $tipog -gt 0) {
        $problemas += "cap.{0}: comillas mezcladas (rectas {1} / tipograficas {2})" -f $cap.Num, $rectas, $tipog
    }
    # decimal con punto
    if ($texto -match '\d\.\d+\s*%') {
        $problemas += "cap.{0}: decimal con punto en porcentaje (usar coma)" -f $cap.Num
    }
    # porcentaje sin espacio
    if ($texto -match '\d%') {
        $problemas += "cap.{0}: porcentaje sin espacio antes de %% (ej. '87 %%')" -f $cap.Num
    }
    # formato de chat: **Nombre:** _texto_
    $nChat = 0
    for ($i = 0; $i -lt $l.Count; $i++) {
        if ($l[$i] -match '^\*\*[^*]+:\*\*') {
            $nChat++
            # el mensaje debe ir en cursiva y no puede estar vacio
            if ($l[$i] -notmatch '_\S.*_\s*$') {
                $problemas += "cap.{0}: chat mal formado -> '{1}'" -f $cap.Num, $l[$i].Trim()
            }
        }
        # lineas sueltas con formato de chat antiguo: 'Nombre:' o '**Nombre:** "texto"'
        if ($l[$i] -match '^\s*(?:\*\*)?[A-Z\u00C0-\u00DC][\w\u00C0-\u00DC]*(?:\*\*)?\s*:\s*$' -or $l[$i] -match '^\*\*[^*]+:\*\*\s+"') {
            if ($l[$i] -notmatch '^\*\*[^*]+:\*\*\s+_') {
                $problemas += "cap.{0}: chat con formato antiguo -> '{1}'" -f $cap.Num, $l[$i].Trim()
            }
        }
    }

    # titulo: el archivo debe coincidir con el H2 (salvo acentos y mayusculas)
    $h2 = $lineas | Where-Object { $_ -match '^##\s*Cap' } | Select-Object -First 1
    if ($h2) {
        $tituloH2 = ($h2 -replace '^##\s*Cap.tulo\s+\d+\s*[\u2010-\u2015-]\s*', '').Trim()
        $tituloArchivo = [regex]::Match($cap.Nombre, $patronCap).Groups[2].Value
        $sinAcentos = { param($s) ($s -replace '[\u00E1\u00E0\u00E4]', 'a' -replace '[\u00E9\u00E8\u00EB]', 'e' -replace '[\u00ED\u00EC\u00EF]', 'i' -replace '[\u00F3\u00F2\u00F6]', 'o' -replace '[\u00FA\u00F9\u00FC]', 'u' -replace '[\u00F1]', 'n' -replace '[\u00C1\u00C0\u00C4]', 'A' -replace '[\u00C9\u00C8\u00CB]', 'E' -replace '[\u00CD\u00CC\u00CF]', 'I' -replace '[\u00D3\u00D2\u00D6]', 'O' -replace '[\u00DA\u00D9\u00DC]', 'U' -replace '[\u00D1]', 'N') }
        $a = & $sinAcentos $tituloH2
        $b = & $sinAcentos $tituloArchivo
        if ($a -ne $b) {
            $problemas += "cap.{0}: el nombre del archivo no coincide con el titulo del encabezado ('{1}' vs '{2}')" -f $cap.Num, $tituloArchivo, $tituloH2
        }
        # convencion del separador del titulo (guion vs raya)
        if ($h2 -match '\u2014') { $guiones += $cap.Num }
        # el archivo deberia llevar las tildes del titulo
        if ($tituloArchivo -cne $tituloH2) { $sinTildes += $cap.Num }
    }
}

if ($problemas.Count -eq 0) {
    Write-Host "[OK] Formato uniforme en todos los capítulos." -ForegroundColor Green
} else {
    $problemas | ForEach-Object { Write-Host "  $_" -ForegroundColor Yellow }
}

# convencion del separador del titulo de capítulo
if ($guiones.Count -gt 0 -and $guiones.Count -lt $capítulos.Count) {
    $guionesTxt = ($guiones | ForEach-Object { "cap.{0}" -f $_ }) -join ', '
    Write-Host ("  [nota] separador del titulo con raya en: {0} - unificar con guion (-)" -f $guionesTxt) -ForegroundColor Yellow
}

# nombres de archivo sin tildes
if ($sinTildes.Count -gt 0) {
    $tTxt = ($sinTildes | ForEach-Object { "cap.{0}" -f $_ }) -join ', '
    Write-Host ("  [nota] nombre de archivo sin tildes (renombrar con git mv): {0}" -f $tTxt) -ForegroundColor Yellow
}

# --- Resumen ------------------------------------------------------------------
Write-Host ""
Write-Host "=== RESUMEN ===" -ForegroundColor Cyan
Write-Host ("  Capitulos auditados : {0}" -f $capítulos.Count)
Write-Host ("  Bloques duplicados  : {0}" -f $errores)
Write-Host ("  Problemas de formato: {0}" -f $problemas.Count)

if ($errores -gt 0 -or $problemas.Count -gt 0) { exit 1 } else { exit 0 }
