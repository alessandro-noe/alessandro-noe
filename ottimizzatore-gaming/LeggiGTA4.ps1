<#
  Legge i dati di GTA IV: benchmark, installazione, crash e consumi durante il gioco.
  Non modifica il gioco né Windows. Crea solo un rapporto di testo sul desktop.
#>
param([switch]$SoloFunzioni)

function Scrivi-Titolo($Testo) { Write-Host ''; Write-Host "=== $Testo ===" -ForegroundColor Cyan }

# Toglie il nome utente dai percorsi, cosi il rapporto si puo condividere.
function Nascondi-Utente($Testo) {
    if ($env:USERPROFILE) { $Testo = $Testo -replace [regex]::Escape($env:USERPROFILE), '%USERPROFILE%' }
    return $Testo
}

# ---------- Gioco ----------
function Trova-Gioco {
    $attivo = @(Get-Process -Name GTAIV -ErrorAction SilentlyContinue)[0]
    if ($attivo -and $attivo.Path) { return $attivo.Path }
    $radici = @()
    $steam = (Get-ItemProperty 'HKCU:\Software\Valve\Steam' -ErrorAction SilentlyContinue).SteamPath
    if ($steam) {
        $radici += $steam
        $vdf = Join-Path $steam 'steamapps\libraryfolders.vdf'
        if (Test-Path $vdf) {
            foreach ($m in [regex]::Matches((Get-Content $vdf -Raw), '"path"\s+"([^"]+)"')) { $radici += $m.Groups[1].Value.Replace('\\', '\') }
        }
    }
    $cartelle = @($radici | ForEach-Object { "$_\steamapps\common\Grand Theft Auto IV" })
    foreach ($k in 'HKLM:\SOFTWARE\WOW6432Node\Rockstar Games\Grand Theft Auto IV', 'HKLM:\SOFTWARE\Rockstar Games\Grand Theft Auto IV') {
        $i = (Get-ItemProperty $k -ErrorAction SilentlyContinue).InstallFolder
        if ($i) { $cartelle += $i }
    }
    $cartelle += "$env:ProgramFiles\Rockstar Games\Grand Theft Auto IV", "${env:ProgramFiles(x86)}\Rockstar Games\Grand Theft Auto IV"
    foreach ($c in $cartelle) {
        foreach ($exe in "$c\GTAIV.exe", "$c\GTAIV\GTAIV.exe") { if (Test-Path -LiteralPath $exe) { return $exe } }
    }
    return $null
}
function Descrivi-Gioco($Exe) {
    if (-not $Exe) { return @('GTAIV.exe non trovato: avvia il gioco e riprova.') }
    $c = Split-Path $Exe
    $r = @("Percorso:   $Exe", "Versione:   $((Get-Item -LiteralPath $Exe).VersionInfo.ProductVersion)")
    $ff = @(Get-ChildItem -LiteralPath $c -Recurse -Depth 2 -Filter '*FusionFix*.asi' -ErrorAction SilentlyContinue)
    $r += "FusionFix:  $(if ($ff.Count) { 'installato' } else { 'non trovato' })"
    $extra = @(foreach ($f in 'd3d9.dll', 'vulkan.dll', 'dxvk.conf', 'commandline.txt') { if (Test-Path -LiteralPath (Join-Path $c $f)) { $f } })
    if ($extra.Count) { $r += "File extra: $($extra -join ', ')" }
    $cmd = Join-Path $c 'commandline.txt'
    if (Test-Path -LiteralPath $cmd) { $r += "commandline.txt: $((@(Get-Content -LiteralPath $cmd) -join ' ').Trim())" }
    return $r
}

# ---------- Benchmark ----------
function Trova-Benchmark($Exe) {
    $doc = [Environment]::GetFolderPath('MyDocuments')
    $cartelle = @(foreach ($n in 'GTAIV', 'GTA IV') { Join-Path $doc "Rockstar Games\$n\Benchmarks" })
    $file = @(foreach ($c in $cartelle) { Get-ChildItem -LiteralPath $c -Filter '*.txt' -Force -ErrorAction SilentlyContinue })
    if ($file.Count -eq 0 -and $Exe) {
        $file = @(Get-ChildItem -LiteralPath (Split-Path $Exe) -Recurse -Depth 5 -Filter 'Benchmark*.txt' -ErrorAction SilentlyContinue)
    }
    return @($file | Sort-Object LastWriteTime -Descending)
}

# Le etichette possono essere tradotte: per le percentuali conta l'ordine (CPU, RAM, memoria video).
function Leggi-Benchmark($Righe) {
    $inv = [Globalization.CultureInfo]::InvariantCulture
    $fps = $null; $perc = @(); $scheda = $null
    foreach ($r in $Righe) {
        if ($null -eq $fps -and $r -match 'FPS\D*?(\d+(?:[.,]\d+)?)') { $fps = [double]::Parse($Matches[1].Replace(',', '.'), $inv) }
        elseif ($r -match ':\s*(\d+(?:[.,]\d+)?)\s*%') { $perc += [double]::Parse($Matches[1].Replace(',', '.'), $inv) }
        elseif (-not $scheda -and $r -match 'GeForce|NVIDIA|Radeon|Intel.*(HD|Graphics|Iris)') { $scheda = ($r -replace '^[^:]*:\s*', '').Trim() }
    }
    if ($null -eq $fps) { return $null }
    return [pscustomobject]@{ Fps = $fps; Cpu = $perc[0]; Ram = $perc[1]; Video = $perc[2]; Scheda = $scheda }
}

function Ottieni-Diagnosi($B, $Schede) {
    $d = @()
    if ($B.Scheda -match 'Intel' -and (@($Schede) -match 'NVIDIA').Count) {
        $d += 'IMPORTANTE: il gioco usa la scheda Intel, non la NVIDIA. Applica la voce 7 dell''ottimizzatore o cambia scheda nel Pannello di controllo NVIDIA.'
    }
    if ($B.Cpu -ge 80) { $d += "CPU al $($B.Cpu)%: processore al limite. Traffico a 10-15, dettagli a 10, limite a 30 fps." }
    if ($B.Ram -ge 85) { $d += "RAM al $($B.Ram)%: quasi piena, causa tipica di scatti. Chiudi i programmi; 8 GB risolverebbero." }
    if ($B.Video -ge 90) { $d += "Memoria video al $($B.Video)%: abbassa le texture, poi la risoluzione." }
    if ($B.Fps -lt 25) { $d += "$($B.Fps) FPS medi: sotto l'obiettivo di 30, serve abbassare le impostazioni." }
    elseif ($B.Fps -lt 35) { $d += "$($B.Fps) FPS medi: vicino all'obiettivo. Un limite a 30 fps riduce gli sbalzi." }
    else { $d += "$($B.Fps) FPS medi: buoni. Se scatta, metti il limite a 30 fps." }
    return $d
}

# ---------- Crash ----------
function Leggi-Crash {
    $eventi = @(Get-WinEvent -FilterHashtable @{ LogName = 'Application'; ProviderName = 'Application Error', 'Application Hang'; StartTime = (Get-Date).AddDays(-7) } -ErrorAction SilentlyContinue |
        Where-Object { "$($_.Properties[0].Value)" -match '^(GTAIV|PlayGTAIV)' } | Select-Object -First 5)
    if ($eventi.Count -eq 0) { return @('Nessun crash di GTA IV registrato da Windows negli ultimi 7 giorni.') }
    return @(foreach ($e in $eventi) {
        $p = $e.Properties
        if ($e.Id -eq 1000 -and $p.Count -gt 6) { "$($e.TimeCreated.ToString('dd/MM HH:mm'))  modulo $($p[3].Value), codice $($p[6].Value)" }
        else { "$($e.TimeCreated.ToString('dd/MM HH:mm'))  il gioco si è bloccato e non rispondeva" }
    })
}

# ---------- Controllo durante il gioco ----------
function Riassumi-Campioni($C) {
    $C = @($C)
    if ($C.Count -eq 0) { return @('Nessun dato raccolto.') }
    $r = @("Durata: $([math]::Round(($C[-1].Ora - $C[0].Ora).TotalMinutes, 1)) minuti, $($C.Count) letture")
    foreach ($v in @('Cpu', 'CPU totale', '%'), @('Velocita', 'Velocità CPU rispetto alla base', '%'), @('RamLibera', 'RAM libera', ' MB'),
        @('Gioco', 'RAM usata dal gioco', ' MB'), @('Disco', 'Letture dal disco per mancanza di RAM', ' pagine/s'), @('Gradi', 'Temperatura scheda video', ' °C')) {
        $n = $v[0]; $m = @($C | Where-Object { $null -ne $_.$n } | Measure-Object $n -Average -Minimum -Maximum)[0]
        if ($m -and $m.Count) { $r += "{0}: media {1:N0}{4}, minimo {2:N0}{4}, massimo {3:N0}{4}" -f $v[1], $m.Average, $m.Minimum, $m.Maximum, $v[2] }
    }
    $meno = [math]::Floor($C.Count / 4)
    if ($meno -ge 10) {
        $inizio = ($C[0..($meno - 1)] | Measure-Object Velocita -Average).Average
        $fine = ($C[(-$meno)..-1] | Measure-Object Velocita -Average).Average
        if ($inizio -gt 0 -and $fine -lt $inizio * 0.85) { $r += 'ATTENZIONE: verso la fine la CPU ha rallentato. Possibile surriscaldamento.' }
    }
    if (@($C | Where-Object { $_.RamLibera -lt 300 }).Count -gt $C.Count / 5) { $r += 'ATTENZIONE: RAM quasi esaurita per buona parte del tempo. Spiega gli scatti.' }
    return $r
}
function Controlla-Gioco {
    Scrivi-Titolo 'Controllo durante il gioco'
    Write-Host 'Avvia GTA IV e gioca o fai il benchmark. Quando chiudi il gioco creo il rapporto.'
    $fine = (Get-Date).AddMinutes(10)
    while (-not ($g = @(Get-Process -Name GTAIV -ErrorAction SilentlyContinue)[0])) {
        if ((Get-Date) -gt $fine) { Write-Host 'GTAIV.exe non è partito.' -ForegroundColor Yellow; return @() }
        Start-Sleep -Seconds 2
    }
    Write-Host 'Gioco trovato: raccolgo i dati. Lascia aperta questa finestra.' -ForegroundColor Green
    $smi = @("$env:SystemRoot\System32\nvidia-smi.exe", "$env:ProgramFiles\NVIDIA Corporation\NVSMI\nvidia-smi.exe" | Where-Object { Test-Path $_ })[0]
    $campioni = New-Object Collections.ArrayList
    while (-not $g.HasExited) {
        $mem = Get-CimInstance Win32_PerfFormattedData_PerfOS_Memory -ErrorAction SilentlyContinue
        $cpu = Get-CimInstance Win32_PerfFormattedData_Counters_ProcessorInformation -Filter "Name='_Total'" -ErrorAction SilentlyContinue
        $gradi = $null
        if ($smi -and $campioni.Count % 5 -eq 0) {
            $t = "$(& $smi --query-gpu=temperature.gpu --format=csv,noheader 2>$null)"
            if ($t -match '^\s*(\d+)') { $gradi = [int]$Matches[1] }
        }
        $g.Refresh()
        try { $ws = [int]($g.WorkingSet64 / 1MB) } catch { break }
        [void]$campioni.Add([pscustomobject]@{ Ora = (Get-Date); Cpu = $cpu.PercentProcessorTime; Velocita = $cpu.PercentProcessorPerformance
            RamLibera = $mem.AvailableMBytes; Gioco = $ws; Disco = $mem.PagesInputPersec; Gradi = $gradi })
        Start-Sleep -Seconds 2
    }
    return @($campioni)
}

# ---------- Rapporto ----------
function Crea-Rapporto($Campioni) {
    $exe = Trova-Gioco
    $schede = @(Get-CimInstance Win32_VideoController -ErrorAction SilentlyContinue | ForEach-Object { $_.Name })
    $so = Get-CimInstance Win32_OperatingSystem
    $cpu = @(Get-CimInstance Win32_Processor)[0]
    $r = @("RAPPORTO GTA IV - $(Get-Date -Format 'dd/MM/yyyy HH:mm')", '',
        "CPU:    $("$($cpu.Name)".Trim()) ($($cpu.NumberOfCores) core, $($cpu.NumberOfLogicalProcessors) thread)",
        "RAM:    $([math]::Round($so.TotalVisibleMemorySize / 1MB, 1)) GB", "Video:  $($schede -join ' + ')", '', '[GIOCO]')
    $r += Descrivi-Gioco $exe
    $r += '', '[CRASH]'; $r += Leggi-Crash
    $r += '', '[BENCHMARK]'
    $file = @(Trova-Benchmark $exe)
    if ($file.Count -eq 0) { $r += 'Nessun benchmark trovato. Nel gioco: Pausa > Grafica > Benchmark.' }
    else {
        $testo = @(Get-Content -LiteralPath $file[0].FullName)
        $b = Leggi-Benchmark $testo
        $r += "Ultimo: $($file[0].LastWriteTime.ToString('dd/MM/yyyy HH:mm'))"
        if ($b) {
            $r += 'Diagnosi:'; $r += @(Ottieni-Diagnosi $b $schede | ForEach-Object { "  - $_" })
            $altri = @(foreach ($f in ($file | Select-Object -Skip 1 -First 4)) {
                $a = Leggi-Benchmark @(Get-Content -LiteralPath $f.FullName)
                if ($a) { "  $($f.LastWriteTime.ToString('dd/MM HH:mm'))  $($a.Fps) FPS, CPU $($a.Cpu)%, RAM $($a.Ram)%, video $($a.Video)%" }
            })
            if ($altri.Count) { $r += 'Prove precedenti:'; $r += $altri }
        } else { $r += 'Formato non riconosciuto: vedi il testo originale.' }
        $r += '', '[TESTO ORIGINALE]'; $r += $testo
    }
    if ($null -ne $Campioni) { $r += '', '[DURANTE IL GIOCO]'; $r += Riassumi-Campioni $Campioni }
    $r = @($r | ForEach-Object { Nascondi-Utente "$_" })
    Scrivi-Titolo 'Rapporto'
    $r | ForEach-Object { Write-Host $_ }
    $uscita = Join-Path ([Environment]::GetFolderPath('Desktop')) 'rapporto_gta4.txt'
    $r | Set-Content -LiteralPath $uscita -Encoding UTF8
    try { $r -join "`r`n" | Set-Clipboard; Write-Host ''; Write-Host 'Già copiato: incollalo in chat con Ctrl+V.' -ForegroundColor Green } catch { }
    Write-Host 'Salvato sul desktop: rapporto_gta4.txt' -ForegroundColor Green
}

if ($SoloFunzioni) { return }
Scrivi-Titolo 'LETTORE GTA IV'
Write-Host '1. Leggi subito benchmark e crash'
Write-Host '2. Controlla il PC mentre giochi, poi crea il rapporto'
try {
    switch ((Read-Host 'Scelta').Trim()) {
        '1' { Crea-Rapporto $null }
        '2' { $c = @(Controlla-Gioco); Crea-Rapporto $c }
        default { Write-Host 'Scegli 1 o 2.' }
    }
} catch { Write-Host "Errore: $($_.Exception.Message)" -ForegroundColor Red }
