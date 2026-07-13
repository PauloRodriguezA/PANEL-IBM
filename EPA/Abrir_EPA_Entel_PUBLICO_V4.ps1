param()

$ErrorActionPreference = "Stop"
$epaDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$rootDir = Split-Path -Parent $epaDir
$publicador = Join-Path $rootDir "publicar_epa_resiliente.ps1"

& $publicador `
    -Provider "IBM" `
    -Port 8080 `
    -EpaDir $epaDir `
    -DbName "epa_entel.sqlite3" `
    -CatalogName "IBM_2026.xlsx"
