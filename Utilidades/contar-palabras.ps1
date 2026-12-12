<#
    contar-palabras.ps1
    ---------------------------------------------------------------------------
    Recalcula el recuento de palabras de cada capítulo con la MISMA métrica
    que usa `09 - Lista de capitulos vigente.md` (tokens separados por
    espacios, incluyendo encabezados y marcas de formato).

    Devuelve:
      - el total por capítulo
      - el total por arco
      - la comparación con el valor anotado en `09` (para detectar desincronía)

    Uso:
        pwsh -File .\Utilidades\contar-palabras.ps1
        pwsh -File .\Utilidades\contar-palabras.ps1 -Actualizar09
#>

[CmdletBinding()]
param(
    [switch] $Actualizar09,
    [string] $Raiz = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = 'Stop'

$patronCap = 'Capitulo\s+(\d+)\s+-\s+(.+)\.md$'
$capitulos = Get-ChildItem -Path $Raiz -Recurse -File -Filter '*.md' |
    Where-Object { $_.FullName -notmatch '\\.obsidian' -and $_.FullName -notmatch '\\BIBLIA' -and $_.FullName -notmatch '\\_prompts' } |
    Where-Object { $_.Name -match $patronCap } |
    ForEach-Object {
        $num = [int]([regex]::Match($_.Name, $patronCap).Groups[1].Value)
        $arco = if ($_.FullName -match 'ARCO\s+(\d+)') { [int]$Matches[1] } else { 0 }
        [pscustomobject]@{ Num = $num; Arco = $arco; Archivo = $_.FullName; Nombre = $_.Name }
    } | Sort-Object Num

function Get-Palabras([string]$ruta) {
    $texto = Get-Content $ruta -Raw -Encoding UTF8
    return ([regex]::Matches($texto, '\S+')).Count
}

$filas = foreach ($cap in $capitulos) {
    [pscustomobject]@{
        Num = $cap.Num
        Arco = $cap.Arco
        Titulo = [regex]::Match($cap.Nombre, $patronCap).Groups[2].Value
        Palabras = Get-Palabras $cap.Archivo
    }
}

Write-Host ""
Write-Host ("=== CONTEO DE PALABRAS ({0} capitulos) ===" -f $filas.Count) -ForegroundColor Cyan
Write-Host ""
Write-Host ("  {0,-4} {1,-42} {2,7}" -f 'Cap', 'Titulo', 'Palabras') -ForegroundColor DarkGray

$porArco = @{}
foreach ($f in $filas) {
    Write-Host ("  {0,-4} {1,-42} {2,7}" -f $f.Num, $f.Titulo, $f.Palabras)
    if (-not $porArco.ContainsKey($f.Arco)) { $porArco[$f.Arco] = 0 }
    $porArco[$f.Arco] += $f.Palabras
}

Write-Host ""
Write-Host "--- Totales por arco ---" -ForegroundColor Cyan
$total = 0
foreach ($k in ($porArco.Keys | Sort-Object)) {
    Write-Host ("  Arco {0,-2} {1,8}" -f $k, $porArco[$k])
    $total += $porArco[$k]
}
Write-Host ("  {0,-8} {1,8}" -f 'TOTAL', $total) -ForegroundColor Green

# --- Comparar con lo anotado en 09 --------------------------------------------
$ruta09 = Join-Path $Raiz 'BIBLIA DE LA NOVELA\09 - Lista de capitulos vigente.md'
if (Test-Path $ruta09) {
    Write-Host ""
    Write-Host "--- Desincronia con 09 ---" -ForegroundColor Cyan
    $texto09 = Get-Content $ruta09 -Raw -Encoding UTF8
    $desincronia = @()
    foreach ($f in $filas) {
        # busca la fila del capítulo en la tabla de 09
        $patron = '(?m)^\|\s*' + $f.Num + '\s*\|[^|]*\|\s*([\d\.]+)\s*\|'
        $m = [regex]::Match($texto09, $patron)
        if ($m.Success) {
            $anotado = [int]($m.Groups[1].Value -replace '\.', '')
            if ($anotado -ne $f.Palabras) {
                $desincronia += ("  cap.{0,-3} 09 dice {1,6}  |  real {2,6}  |  dif {3,6}" -f $f.Num, $anotado, $f.Palabras, ($f.Palabras - $anotado))
            }
        }
    }
    if ($desincronia.Count -eq 0) {
        Write-Host "  [OK] 09 esta sincronizado." -ForegroundColor Green
    } else {
        $desincronia | ForEach-Object { Write-Host $_ -ForegroundColor Yellow }
        Write-Host ("  -> {0} capitulos desincronizados. Ejecuta con -Actualizar09 para regenerar la tabla." -f $desincronia.Count) -ForegroundColor Yellow
    }
}

# --- Actualizar 09 ------------------------------------------------------------
if ($Actualizar09 -and (Test-Path $ruta09)) {
    Write-Host ""
    Write-Host "Actualizando 09..." -ForegroundColor Cyan

    # formato es-ES: 2.313 (punto de millar), no 2313
    $culture = [System.Globalization.CultureInfo]::GetCultureInfo('es-ES')
    function Format-Num([int]$n) { return $n.ToString('N0', $culture) }

    $lineas09 = Get-Content $ruta09 -Encoding UTF8
    $nuevas = New-Object System.Collections.Generic.List[string]
    $arcoActual = 0
    foreach ($l in $lineas09) {
        # --- filas de tabla: | # | Titulo | Palabras | Funcion |
        if ($l -match '^\|\s*(\d+)\s*\|') {
            $n = [int]$Matches[1]
            $fila = $filas | Where-Object { $_.Num -eq $n } | Select-Object -First 1
            if ($fila) {
                $partes = $l -split '\|'
                if ($partes.Count -ge 5) {
                    $partes[3] = (' {0} ' -f (Format-Num $fila.Palabras))
                    $nuevas.Add(($partes -join '|'))
                    continue
                }
            }
        }
        # --- titulo de arco: ## Arco N - ...
        if ($l -match '^##\s*Arco\s+(\d+)') { $arcoActual = [int]$Matches[1] }
        # --- total por arco
        if ($l -match '^\*\*Total del arco:\*\*\s*[\d\.]+\s*palabras\.') {
            if ($porArco.ContainsKey($arcoActual)) {
                $nuevas.Add(('**Total del arco:** {0} palabras.' -f (Format-Num $porArco[$arcoActual])))
                continue
            }
        }
        # --- total acumulado de los arcos
        if ($l -match '^\*\*Total de los arcos\s+(\d+)[\u2010-\u2015-](\d+):\*\*\s*[\d\.]+\s*palabras\.') {
            $desde = [int]$Matches[1]; $hasta = [int]$Matches[2]
            $suma = 0
            foreach ($k in $porArco.Keys) { if ($k -ge $desde -and $k -le $hasta) { $suma += $porArco[$k] } }
            $nuevas.Add(('**Total de los arcos {0}-{1}:** {2} palabras.' -f $desde, $hasta, (Format-Num $suma)))
            continue
        }
        $nuevas.Add($l)
    }
    Set-Content -Path $ruta09 -Value $nuevas -Encoding UTF8
    Write-Host "  09 actualizado (formato es-ES)." -ForegroundColor Green
}
