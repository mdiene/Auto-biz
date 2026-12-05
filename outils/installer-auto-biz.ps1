#Requires -Version 7
<#
.SYNOPSIS
  Installe auto-biz dans l'environnement Mozaïc du poste de Moussa (à lancer par Moussa, depuis le dépôt cloné).
  Étapes, chacune confirmée :
    1. vérifie la trousse Tabax (C:\IT-Mozaic\scratch-kit\VERSION >= 0.17) ;
    2. copie jaraaf\auto-biz\ (Bëkk-néeg : idées, prompts, benchmarks) vers C:\IT-Mozaic\jaraaf\auto-biz\ ;
    3. affiche l'extrait de configuration à fusionner dans jaraaf.config.json (aucune écriture automatique) ;
    4. installe les agents (.claude\agents) ;
    5. propose scratch.ps1 init sur le dépôt.
  Aucun push, aucune action en ligne.
#>
param(
    [string]$Depot = (Split-Path -Parent $PSScriptRoot),
    [string]$Racine = 'C:\IT-Mozaic'
)
$ErrorActionPreference = 'Stop'

function Confirmer([string]$q) { (Read-Host "$q (o/n)") -match '^[oOyY]' }

# 1. Trousse Tabax
$version = Join-Path $Racine 'scratch-kit\VERSION'
if (-not (Test-Path $version)) { throw "Trousse Tabax absente : $version" }
$v = (Get-Content $version -Raw).Trim()
if ([version]$v -lt [version]'0.17') { throw "Tabax $v trop ancienne (0.17 au moins)." }
Write-Host "Tabax $v trouvée."

# 2. Dossier Jaraaf / Bëkk-néeg
$srcJaraaf = Join-Path $Depot 'jaraaf\auto-biz'
$dstJaraaf = Join-Path $Racine 'jaraaf\auto-biz'
if (Confirmer "Copier $srcJaraaf vers $dstJaraaf (fichiers existants conservés) ?") {
    New-Item -ItemType Directory -Force -Path $dstJaraaf | Out-Null
    Get-ChildItem $srcJaraaf -Recurse -File | ForEach-Object {
        $rel  = $_.FullName.Substring($srcJaraaf.Length).TrimStart('\','/')
        $dest = Join-Path $dstJaraaf $rel
        if (Test-Path $dest) { Write-Host "conservé  $rel" ; return }
        New-Item -ItemType Directory -Force -Path (Split-Path $dest) | Out-Null
        Copy-Item $_.FullName $dest
        Write-Host "copié     $rel"
    }
}

# 3. Configuration Jaraaf : affichage seulement
Write-Host "`nExtrait à fusionner dans $Racine\jaraaf\jaraaf.config.json :"
Get-Content (Join-Path $srcJaraaf 'jaraaf.config.extrait.json')
Write-Host "Puis : pwsh -File $Racine\scratch-kit\jaraaf\jaraaf.ps1 isoler -Projet auto-biz"

# 4. Agents
if (Confirmer "Installer les agents dans .claude\agents ?") {
    & (Join-Path $PSScriptRoot 'installer-agents.ps1') -Depot $Depot
}

# 5. Tabax
if (Confirmer "Lancer scratch.ps1 init sur $Depot ?") {
    pwsh -File (Join-Path $Racine 'scratch-kit\scratch.ps1') init -HostRepo $Depot
}
Write-Host "Terminé. Ouvrir /jaraaf start auto-biz et /bekneeg start auto-biz."
