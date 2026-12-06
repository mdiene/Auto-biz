#Requires -Version 7
<#
.SYNOPSIS
  Installe auto-biz dans l'environnement Mozaïc du poste de Moussa (trousse Tabax 0.19 avec Xamxam).
  À lancer par Moussa, depuis le dépôt cloné dans C:\IT-Mozaic\auto-biz. Chaque étape est confirmée.
    0. vérifie la trousse (VERSION >= 0.19), git et le premier commit ;
    1. scratch.ps1 init -Criticality 3 (argent, données personnelles) ;
    2. maj-depot.ps1 : .xamxam\, réglages et crochets, seuils, REVIEW.md, .scratch\skills.md, scellé, validation (taper OUI).
       REVIEW.md et .scratch\skills.md propres au projet sont sauvegardés avant et comparés après ;
    3. copie Bëkk-néeg vers C:\IT-Mozaic\jaraaf\auto-biz\ et affiche les trois ajouts à faire dans jaraaf.config.json (aucune écriture) ;
    4. installe les agents, propose d'envoyer les fiches BK à Jaraaf, affiche les commandes de démarrage.
  Aucun push, aucune action en ligne.
#>
param(
    [string]$Depot = (Split-Path -Parent $PSScriptRoot),
    [string]$Racine = 'C:\IT-Mozaic',
    [ValidateRange(1,3)][int]$Criticality = 3,
    # Mode sans question (lancé par Jaraaf) : fait 0, 1, la copie Bëkk-néeg et les agents ; laisse à Moussa maj-depot (OUI), jaraaf.config.json et l'envoi des fiches.
    [switch]$SansQuestion
)
$ErrorActionPreference = 'Stop'
function Confirmer([string]$q, [switch]$ReserveMoussa) {
    if ($SansQuestion) { if ($ReserveMoussa) { Write-Host "réservé à Moussa : $q"; return $false } ; Write-Host "oui (sans question) : $q"; return $true }
    (Read-Host "$q (o/n)") -match '^[oOyY]'
}
$kit = Join-Path $Racine 'scratch-kit'

# 0. Prérequis
$version = Join-Path $kit 'VERSION'
if (-not (Test-Path $version)) { throw "Trousse Tabax absente : $version" }
$v = (Get-Content $version -Raw).Trim()
if ($v -match 'kit=(\d+(\.\d+)+)') { $v = $Matches[1] }   # format 0.20 : kit=0.20 method=3.1 ...
if ([version]$v -lt [version]'0.19') { throw "Tabax $v trop ancienne (0.19 au moins, version avec Xamxam)." }
Write-Host "Tabax $v trouvée."
git -C $Depot rev-parse HEAD *> $null
if ($LASTEXITCODE -ne 0) { throw "$Depot n'est pas un dépôt git avec au moins un commit." }

# 1. Tabax sur le dépôt
if (Confirmer "1. scratch.ps1 init -HostRepo $Depot -Criticality $Criticality ?") {
    pwsh -File (Join-Path $kit 'scratch.ps1') init -HostRepo $Depot -Criticality $Criticality
}

# 2. Niveau complet de la trousse (Xamxam, crochets, scellé)
$sauve = Join-Path $env:TEMP ("auto-biz-avant-maj-" + (Get-Date -Format 'yyyyMMdd-HHmmss'))
if (Confirmer -ReserveMoussa "2. maj-depot.ps1 (crée .xamxam\, remplace REVIEW.md et .scratch\skills.md ; sauvegarde dans $sauve) ?") {
    New-Item -ItemType Directory -Force -Path $sauve | Out-Null
    foreach ($f in 'REVIEW.md', '.scratch\skills.md') {
        $src = Join-Path $Depot $f
        if (Test-Path $src) { Copy-Item $src (Join-Path $sauve ($f -replace '[\\/]', '_')) }
    }
    pwsh -File (Join-Path $kit 'outils\maj-depot.ps1') -HostRepo $Depot
    foreach ($f in 'REVIEW.md', '.scratch\skills.md') {
        $avant = Join-Path $sauve ($f -replace '[\\/]', '_')
        $apres = Join-Path $Depot $f
        if ((Test-Path $avant) -and (Test-Path $apres) -and ((Get-FileHash $avant).Hash -ne (Get-FileHash $apres).Hash)) {
            Write-Warning "$f a changé. Les règles propres à auto-biz (R-01 à R-33, skills par étape) sont dans $avant : les reporter dans la version de la trousse, puis commiter."
        }
    }
    if (Test-Path (Join-Path $Depot '.xamxam')) { Write-Host "Xamxam installé : $Depot\.xamxam" }
    else { Write-Warning "Dossier .xamxam absent après maj-depot : vérifier la trousse." }
    Write-Host "À faire : compléter .scratch\host-profile.md (piles, vérifications, invariants) ; vérifier que .worktreeinclude ne copie aucun .env."
}

# 3. Bëkk-néeg et déclaration à Jaraaf
$srcJaraaf = Join-Path $Depot 'jaraaf\auto-biz'
$dstJaraaf = Join-Path $Racine 'jaraaf\auto-biz'
if (Confirmer "3. Copier Bëkk-néeg ($srcJaraaf) vers $dstJaraaf (fichiers existants conservés) ?") {
    New-Item -ItemType Directory -Force -Path $dstJaraaf | Out-Null
    Get-ChildItem $srcJaraaf -Recurse -File | ForEach-Object {
        $rel  = $_.FullName.Substring($srcJaraaf.Length).TrimStart('\','/')
        $dest = Join-Path $dstJaraaf $rel
        if (Test-Path $dest) { Write-Host "conservé  $rel"; return }
        New-Item -ItemType Directory -Force -Path (Split-Path $dest) | Out-Null
        Copy-Item $_.FullName $dest
        Write-Host "copié     $rel"
    }
}
Write-Host "`nTrois ajouts à faire à la main dans $Racine\jaraaf\jaraaf.config.json (depots, alias, projets) :"
Get-Content (Join-Path $srcJaraaf 'jaraaf.config.extrait.json')
if (-not $SansQuestion) { Read-Host "Entrée quand c'est fait" }

# 4. Agents, fiches, démarrage
if (Confirmer "4. Installer les agents dans .claude\agents ?") {
    & (Join-Path $PSScriptRoot 'installer-agents.ps1') -Depot $Depot
}
$jaraafPs1 = Join-Path $kit 'jaraaf\jaraaf.ps1'
$fiches = Get-ChildItem (Join-Path $dstJaraaf 'bekneeg\idees') -Filter 'BK-*.md' -ErrorAction SilentlyContinue | Sort-Object Name
if ((Test-Path $jaraafPs1) -and $fiches -and (Confirmer -ReserveMoussa "Proposer à Jaraaf les $($fiches.Count) fiches Bëkk-néeg (jaraaf.ps1 proposer) ?")) {
    foreach ($f in $fiches) { pwsh -File $jaraafPs1 proposer -Projet auto-biz -Ticket $f.BaseName }
}
if ($SansQuestion) { Write-Host "`nReste à Moussa : pwsh -File $Depot\outils\installer-auto-biz.ps1 (étapes 2, 3 et envoi des fiches ; répondre n aux étapes déjà faites)." }
Write-Host @"

Démarrage :
  Fenêtre Claude Code dans $Racine\jaraaf :
    /jaraaf start auto-biz "Plateforme de gestion pour concessionnaire automobile (vente, location, import), réplicable"
    /bekneeg start auto-biz
  Puis dans le dépôt :
    cd $Depot
    claude --permission-mode auto
    « Charge mozaic-dev-method : reprise du cadrage auto-biz (portes G0-G1 livrées en brouillon, voir docs/agents/TABLEAU_DE_BORD.md) »
"@
