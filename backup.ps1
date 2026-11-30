$ErrorActionPreference = 'Stop'

$source = $PSScriptRoot
$destination = 'C:\Users\sidne\OneDrive\Documentos\DOCS\paxtecumpaxtibi'

if (-not (Test-Path -LiteralPath $source -PathType Container)) {
    throw "Pasta de origem não encontrada: $source"
}

New-Item -ItemType Directory -Path $destination -Force | Out-Null

& robocopy $source $destination /E /COPY:DAT /DCOPY:DAT /R:2 /W:1
$robocopyExitCode = $LASTEXITCODE

# Robocopy codes below 8 indicate success, including when files were copied.
if ($robocopyExitCode -ge 8) {
    throw "Falha no backup. Código do Robocopy: $robocopyExitCode"
}

Write-Host "Backup concluído em: $destination"
