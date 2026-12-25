# Prove della lettura del benchmark. Uso: pwsh test/Test-Lettore.ps1
. (Join-Path $PSScriptRoot '../LeggiGTA4.ps1') -SoloFunzioni
$script:errori = 0
function Verifica($Nome, $Ok) { if ($Ok) { "ok   $Nome" } else { "ERR  $Nome"; $script:errori++ } }
$en = 'Statistics','Average FPS: 18.42','Duration: 37.20 sec','CPU Usage: 92%','System memory usage: 88%','Video memory usage: 95%','',
    'Graphics Settings','Video Mode: 1280 x 720 (60 Hz)','Texture Quality: Medium','View Distance: 21','','Hardware',
    'Video Adapter: Intel(R) HD Graphics 3000','Intel(R) Core(TM) i3-2350M CPU @ 2.30GHz'
$b = Leggi-Benchmark $en
Verifica 'inglese' ($b.Fps -eq 18.42 -and $b.Cpu -eq 92 -and $b.Ram -eq 88 -and $b.Video -eq 95 -and $b.Scheda -eq 'Intel(R) HD Graphics 3000')
$i = Leggi-Benchmark @('Statistiche','FPS medi: 31,50','Durata: 37,20 sec','Uso CPU: 70%','Uso memoria di sistema: 60%','Uso memoria video: 50%','Scheda video: NVIDIA GeForce GT 620M','Intel(R) Core(TM) i3')
Verifica 'etichette tradotte e virgola' ($i.Fps -eq 31.5 -and $i.Cpu -eq 70 -and $i.Video -eq 50 -and $i.Scheda -eq 'NVIDIA GeForce GT 620M')
Verifica 'file estraneo' ($null -eq (Leggi-Benchmark @('ciao')))
$d = (Ottieni-Diagnosi $b @('Intel(R) HD Graphics 3000','NVIDIA GeForce GT 620M')) -join ' '
Verifica 'diagnosi completa' ($d -match 'scheda Intel.*processore al limite.*RAM al.*Memoria video.*sotto')
Verifica 'nessun allarme scheda se corretta' (((Ottieni-Diagnosi $i @('NVIDIA GeForce GT 620M')) -join ' ') -notmatch 'IMPORTANTE')
$t = Get-Date
$c = 0..59 | ForEach-Object { [pscustomobject]@{ Ora=$t.AddSeconds(2*$_); Cpu=90; Velocita=$(if($_ -lt 30){100}else{60}); RamLibera=150; Gioco=1500; Disco=300; Gradi=$(if($_ % 5){$null}else{80}) } }
$s = (Riassumi-Campioni $c) -join "`n"
Verifica 'rallentamento e RAM segnalati' ($s -match 'CPU ha rallentato' -and $s -match 'RAM quasi esaurita' -and $s -match '80 °C')
Verifica 'nessun campione' ((Riassumi-Campioni @()) -eq 'Nessun dato raccolto.')
$s
if ($script:errori) { exit 1 } else { 'Tutte le prove superate' }
