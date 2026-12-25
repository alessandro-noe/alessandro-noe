# Prove della logica, con registro e piano energetico simulati. Uso: pwsh test/Test-Logica.ps1
. (Join-Path $PSScriptRoot '../OttimizzaGaming.ps1') -SoloFunzioni
$script:errori = 0
function Verifica($Nome, $Ok) { if ($Ok) { "ok   $Nome" } else { "ERR  $Nome"; $script:errori++ } }

$base = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid())
$CartellaDati = $base; $FileStato = Join-Path $base 'stato.json'
$script:reg = @{}; $script:piano = '381b4222-f694-41f0-9685-ff5bb260df2e'; $script:batteria = $false; $script:guasto = $false
function Leggi-Registro($Percorso, $Nome) { $script:reg["$Percorso|$Nome"] }
function Scrivi-Registro($Percorso, $Nome, $Valore) { if ($script:guasto) { throw 'x' }; $script:reg["$Percorso|$Nome"] = $Valore }
function Togli-Registro($Percorso, $Nome) { $script:reg.Remove("$Percorso|$Nome") }
function Leggi-PianoAttivo { $script:piano }
$script:piani = @($PianoPrestazioni)
function Esiste-Piano($Guid) { $script:piani -contains $Guid }
function Imposta-Piano($Guid) { $script:piano = $Guid; $true }
function Leggi-SuBatteria { $script:batteria }

$dvr = 'HKCU:\System\GameConfigStore|GameDVR_Enabled'
$script:reg[$dvr] = 1; $orig = $script:piano
Attiva-ModalitaGioco | Out-Null
Verifica 'attiva: registro e piano cambiati' ($script:reg[$dvr] -eq 0 -and $script:piano -eq $PianoPrestazioni)
Attiva-ModalitaGioco | Out-Null
$script:guasto = $true; Ripristina-Impostazioni | Out-Null
Verifica 'ripristino fallito: stato conservato' (Test-Path $FileStato)
$script:guasto = $false; Ripristina-Impostazioni | Out-Null
Verifica 'doppia attivazione: tornano i valori originali' ($script:reg[$dvr] -eq 1 -and $script:piano -eq $orig)
Verifica 'valori prima assenti rimossi' ($script:reg.Count -eq 1)
Verifica 'file di stato eliminato' (-not (Test-Path $FileStato))
$script:batteria = $true; Attiva-ModalitaGioco | Out-Null
Verifica 'a batteria: piano invariato' ($script:piano -eq $orig)
Ripristina-Impostazioni | Out-Null
$script:batteria = $false; $script:piani += $PianoCpu; Attiva-ModalitaGioco | Out-Null
Verifica 'modalita gioco: preferisce il profilo CPU' ($script:piano -eq $PianoCpu)
Ripristina-Impostazioni | Out-Null
Verifica 'profilo CPU: torna il piano originale' ($script:piano -eq $orig)

foreach ($n in 'NVIDIA GeForce GT 620M','NVIDIA GeForce 820M','NVIDIA GeForce GT 540M') { Verifica "Fermi: $n" (Test-Fermi $n) }
foreach ($n in 'NVIDIA GeForce RTX 4080 SUPER','NVIDIA GeForce MX550','NVIDIA GeForce 920M','NVIDIA GeForce GT 1030','Intel(R) HD Graphics 520') { Verifica "non Fermi: $n" (-not (Test-Fermi $n)) }

$debole = [pscustomobject]@{ Bit64=$true; Core=2; RamGB=3.9; Moduli=1; Slot=2; LiberiGB=300; Paging=$true; SuBatteria=$true; Avvio=12
    Schede=@([pscustomobject]@{Nome='Intel(R) HD Graphics 4000';MemoriaGB=1},[pscustomobject]@{Nome='NVIDIA GeForce GT 620M';MemoriaGB=1})
    Dischi=@([pscustomobject]@{Tipo='SSD'}) }
$forte = [pscustomobject]@{ Bit64=$true; Core=8; RamGB=31.2; Moduli=2; Slot=4; LiberiGB=500; Paging=$true; SuBatteria=$false; Avvio=3
    Schede=@([pscustomobject]@{Nome='NVIDIA GeForce RTX 4080 SUPER';MemoriaGB=16}); Dischi=@([pscustomobject]@{Tipo='SSD'}) }
Verifica 'PC debole: profilo leggero' ((Ottieni-ProfiloGta4 $debole).Nome -like 'Leggero*')
Verifica 'PC debole: consigli RAM, DXVK, batteria' ((@(Ottieni-Consigli $debole) -join ' ') -match 'alimentatore.*8 GB.*slot libero.*DXVK')
Verifica 'PC forte: profilo alto, nessun problema' ((Ottieni-ProfiloGta4 $forte).Nome -eq 'Alto' -and (Ottieni-Consigli $forte) -match 'Nessun problema')

$t = Join-Path $base 'temp'; $fuori = Join-Path $base 'fuori'
New-Item -ItemType Directory $t, (Join-Path $t 'sub'), $fuori -Force | Out-Null
foreach ($f in "$t/nuovo.txt","$t/sub/vecchio.txt","$fuori/importante.txt") { 'x' | Set-Content $f }
foreach ($f in "$t/sub/vecchio.txt","$fuori/importante.txt") { $i = Get-Item $f; $i.CreationTime = $i.LastWriteTime = (Get-Date).AddDays(-30) }
New-Item -ItemType SymbolicLink -Path "$t/link" -Target $fuori | Out-Null
$trovati = @(Trova-FileVecchi $t 7)
Verifica 'pulizia: solo file vecchi, collegamenti saltati' ($trovati.Count -eq 1 -and $trovati[0].Name -eq 'vecchio.txt')

$u = @(Unisci-Parametri @('-norestrictions -viewdistance 60', '-width 1920') @('-width 1280', '-viewdistance 20'))
Verifica 'GTA IV: parametri uniti senza doppioni' (($u -join '|') -eq '-norestrictions|-width 1280|-viewdistance 20')
$gioco = Join-Path $base 'gioco'; New-Item -ItemType Directory $gioco | Out-Null
function Ottieni-CartellaGta4 { $gioco }
$cl = Join-Path $gioco 'commandline.txt'
Applica-Gta4 | Out-Null; $scritto = (Get-Content $cl) -contains '-detailquality 10'; Applica-Gta4 | Out-Null; Ripristina-Gta4 | Out-Null
Verifica 'GTA IV: file nuovo creato e poi tolto' ($scritto -and @(Get-ChildItem $gioco).Count -eq 0)
'-norestrictions' | Set-Content $cl; Applica-Gta4 | Out-Null; Applica-Gta4 | Out-Null; Ripristina-Gta4 | Out-Null
Verifica 'GTA IV: file esistente ripristinato' ((Get-Content $cl) -eq '-norestrictions' -and @(Get-ChildItem $gioco).Count -eq 1)

Remove-Item $base -Recurse -Force
if ($script:errori) { "$($script:errori) prove fallite"; exit 1 } else { 'Tutte le prove superate' }
