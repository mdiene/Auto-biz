#Requires -Version 7
<#
.SYNOPSIS
  Installe auto-biz dans l'environnement Mozaïc du poste de Moussa (à lancer par Moussa, depuis le dépôt cloné).
  Étapes, chacune confirmée :
    1. vérifie la trousse Tabax (C:\IT-Mozaic\scratch-kit\VERSION >= 0.17) ;
    2. copie jaraaf\auto-biz\ (Bëkk-néeg : idées, prompts, benchmarks) vers C:\IT-Mozaic\jaraaf\auto-biz\ ;
    3. affiche l'extrait de configuration à fusionner dans jaraaf.config.json (aucune écriture automatique) ;
    4. installe les agents (.claude\agents) ;
    5. propose scratch.ps1 init sur le dépôt ;
    6. vérifie la chaîne Jaraaf (jaraaf.ps1, Xamxam) et propose d'envoyer les fiches Bëkk-néeg BK-001 à BK-011 à Jaraaf.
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
# 6. Chaîne Jaraaf : jaraaf.ps1 et Xamxam doivent être présents
$jaraafPs1 = Join-Path $Racine 'scratch-kit\jaraaf\jaraaf.ps1'
if (-not (Test-Path $jaraafPs1)) { throw "jaraaf.ps1 absent : $jaraafPs1" }
$xamxam = Get-ChildItem -Path (Join-Path $Racine 'scratch-kit'), (Join-Path $Racine 'jaraaf') -Recurse -Depth 3 -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -match 'xamxam' } | Select-Object -First 1
if ($xamxam) { Write-Host "Xamxam trouvé : $($xamxam.FullName)" }
else { Write-Warning "Xamxam introuvable sous $Racine\scratch-kit ni $Racine\jaraaf : la chaîne Jaraaf est incomplète, à installer avant /jaraaf start." }

# Fiches Bëkk-néeg déjà rédigées : à proposer à Jaraaf (ticket par fiche)
$fiches = Get-ChildItem (Join-Path $dstJaraaf 'bekneeg\idees') -Filter 'BK-*.md' -ErrorAction SilentlyContinue | Sort-Object Name
if ($fiches -and (Confirmer "Proposer à Jaraaf les $($fiches.Count) fiches Bëkk-néeg (jaraaf.ps1 proposer) ?")) {
    foreach ($f in $fiches) {
        pwsh -File $jaraafPs1 proposer -Projet auto-biz -Ticket $f.BaseName
    }
}
Write-Host "Terminé. Ouvrir /jaraaf start auto-biz et /bekneeg start auto-biz."

