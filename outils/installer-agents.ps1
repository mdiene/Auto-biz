#Requires -Version 7
<#
.SYNOPSIS
  Copie les définitions d'agents de docs/agents/definitions/ vers .claude/agents/ (à lancer par Moussa).
.EXAMPLE
  pwsh -File outils\installer-agents.ps1
#>
param([string]$Depot = (Split-Path -Parent $PSScriptRoot))

$source = Join-Path $Depot 'docs/agents/definitions'
$cible  = Join-Path $Depot '.claude/agents'
if (-not (Test-Path $source)) { throw "Définitions introuvables : $source" }
New-Item -ItemType Directory -Force -Path $cible | Out-Null

Get-ChildItem $source -Filter *.md | ForEach-Object {
    $dest = Join-Path $cible $_.Name
    if ((Test-Path $dest) -and ((Get-FileHash $dest).Hash -eq (Get-FileHash $_.FullName).Hash)) {
        Write-Host "inchangé  $($_.Name)"
    } else {
        Copy-Item $_.FullName $dest -Force
        Write-Host "installé  $($_.Name)"
    }
}
Write-Host "Agents installés dans $cible. Lancer : claude --agent orchestrateur"
