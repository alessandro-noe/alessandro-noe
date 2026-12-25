<#
  Ottimizzatore Gaming - Windows 10/11, PowerShell 5.1 o successivo.
  Analizza il PC, prepara Windows per giocare e rimette tutto a posto alla fine.
  Non tocca antivirus, aggiornamenti, servizi, file di paging o driver.
#>
param([switch]$SoloFunzioni)

$CartellaDati = Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'OttimizzatoreGaming'
$FileStato = Join-Path $CartellaDati 'stato.json'
$PianoPrestazioni = '8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c'

# Programmi che si possono chiudere mentre si gioca. Aggiungi o togli nomi qui (senza .exe).
$ProgrammiChiudibili = @('chrome','msedge','firefox','opera','brave','Discord','Teams','ms-teams',
    'Spotify','OneDrive','Dropbox','GoogleDriveFS','Skype','WhatsApp','Telegram','Cortana','YourPhone','PhoneExperienceHost')

# Impostazioni di Windows cambiate dalla modalita gioco (solo utente corrente).
$ImpostazioniGioco = @(
    @{ Percorso = 'HKCU:\Software\Microsoft\GameBar'; Nome = 'AutoGameModeEnabled'; Valore = 1; Testo = 'Modalità gioco di Windows attiva' },
    @{ Percorso = 'HKCU:\System\GameConfigStore'; Nome = 'GameDVR_Enabled'; Valore = 0; Testo = 'Registrazione giochi in background spenta' },
    @{ Percorso = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR'; Nome = 'AppCaptureEnabled'; Valore = 0; Testo = 'Cattura schermo di Xbox Game Bar spenta' }
)

# ---------- Utilita ----------
function Scrivi-Titolo($Testo) { Write-Host ''; Write-Host "=== $Testo ===" -ForegroundColor Cyan }
function Chiedi-Conferma($Domanda) { return ((Read-Host "$Domanda (S/N)").Trim() -match '^[sS]') }

function Leggi-Registro($Percorso, $Nome) {
    try { return (Get-ItemProperty -Path $Percorso -Name $Nome -ErrorAction Stop).$Nome } catch { return $null }
}
function Scrivi-Registro($Percorso, $Nome, $Valore) {
    if (-not (Test-Path $Percorso)) { New-Item -Path $Percorso -Force -ErrorAction Stop | Out-Null }
    New-ItemProperty -Path $Percorso -Name $Nome -Value $Valore -PropertyType DWord -Force -ErrorAction Stop | Out-Null
}
function Togli-Registro($Percorso, $Nome) {
    if ($null -ne (Leggi-Registro $Percorso $Nome)) { Remove-ItemProperty -Path $Percorso -Name $Nome -ErrorAction Stop }
}

function Leggi-PianoAttivo {
    $testo = (& powercfg.exe /getactivescheme) -join ' '
    if ($testo -match '[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}') { return $Matches[0] }
    return $null
}
function Esiste-Piano($Guid) { return (((& powercfg.exe /list) -join ' ') -match $Guid) }
function Imposta-Piano($Guid) {
    & powercfg.exe /setactive $Guid | Out-Null
    return ($LASTEXITCODE -eq 0)
}
function Leggi-SuBatteria {
    try {
        Add-Type -AssemblyName System.Windows.Forms -ErrorAction Stop
        return ([System.Windows.Forms.SystemInformation]::PowerStatus.PowerLineStatus.ToString() -eq 'Offline')
    } catch { return $false }
}
function Leggi-RamLiberaMB {
    return [int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1024)
}

# ---------- 1. Analisi ----------
function Leggi-Componenti {
    $so = Get-CimInstance Win32_OperatingSystem
    $sistema = Get-CimInstance Win32_ComputerSystem
    $cpu = @(Get-CimInstance Win32_Processor)[0]
    $moduli = @(Get-CimInstance Win32_PhysicalMemory -ErrorAction SilentlyContinue)
    $slot = (Get-CimInstance Win32_PhysicalMemoryArray -ErrorAction SilentlyContinue | Measure-Object MemoryDevices -Sum).Sum

    # Windows riporta male la memoria video sopra i 4 GB: il valore giusto sta nel registro.
    $memorieVideo = @{}
    $classe = 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}'
    foreach ($chiave in @(Get-ChildItem $classe -ErrorAction SilentlyContinue)) {
        $v = Get-ItemProperty $chiave.PSPath -ErrorAction SilentlyContinue
        if ($v.DriverDesc -and $v.'HardwareInformation.qwMemorySize') {
            $memorieVideo[$v.DriverDesc] = [double]$v.'HardwareInformation.qwMemorySize'
        }
    }
    $schede = @(foreach ($g in @(Get-CimInstance Win32_VideoController)) {
        $byte = [double]$g.AdapterRAM
        if ($g.Name -and $memorieVideo.ContainsKey($g.Name)) { $byte = $memorieVideo[$g.Name] }
        [pscustomobject]@{ Nome = $g.Name; MemoriaGB = [math]::Round($byte / 1GB, 1); Driver = $g.DriverVersion }
    })
    $dischi = @(Get-PhysicalDisk -ErrorAction SilentlyContinue | ForEach-Object {
        [pscustomobject]@{ Nome = $_.FriendlyName; Tipo = "$($_.MediaType)"; GB = [math]::Round($_.Size / 1GB) }
    })
    $c = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='$($env:SystemDrive)'"
    $paging = [bool]$sistema.AutomaticManagedPagefile -or (@(Get-CimInstance Win32_PageFileUsage -ErrorAction SilentlyContinue).Count -gt 0)

    return [pscustomobject]@{
        Windows = "$($so.Caption) ($($so.OSArchitecture), build $($so.BuildNumber))"
        Bit64 = [Environment]::Is64BitOperatingSystem
        Cpu = "$($cpu.Name)".Trim(); Core = $cpu.NumberOfCores; Thread = $cpu.NumberOfLogicalProcessors
        RamGB = [math]::Round($sistema.TotalPhysicalMemory / 1GB, 1)
        RamLiberaMB = [int]($so.FreePhysicalMemory / 1024)
        Moduli = $moduli.Count; Slot = [int]$slot
        Schede = $schede; Dischi = $dischi
        LiberiGB = [math]::Round($c.FreeSpace / 1GB); Paging = $paging
        SuBatteria = (Leggi-SuBatteria)
        Avvio = @(Get-CimInstance Win32_StartupCommand -ErrorAction SilentlyContinue).Count
    }
}

# Schede NVIDIA "Fermi": niente Vulkan, quindi niente DXVK.
function Test-Fermi($Nome) {
    return ($Nome -match 'GeForce' -and $Nome -match '\b(4\d\dM?|5\d\dM?|610M|620M|630M|635M|670M|675M|705M|710M|720M|810M|820M)\b')
}

function Ottieni-Consigli($Pc) {
    $c = @()
    if ($Pc.SuBatteria) { $c += 'Collega l''alimentatore: a batteria CPU e scheda video rallentano.' }
    if (-not $Pc.Bit64) { $c += 'Windows è a 32 bit: GTA 4 Complete Edition richiede la versione a 64 bit.' }
    if ($Pc.RamGB -le 4.5) {
        $testo = "Solo $($Pc.RamGB) GB di RAM: passare a 8 GB è l'aggiornamento più utile."
        if ($Pc.Slot -gt $Pc.Moduli -and $Pc.Moduli -gt 0) { $testo += ' Risulta uno slot libero (da controllare aprendo il PC).' }
        $c += $testo
    }
    if (-not $Pc.Paging) { $c += 'Il file di paging sembra spento: riattivalo, altrimenti i giochi possono chiudersi.' }
    if ($Pc.LiberiGB -lt 25) { $c += "Solo $($Pc.LiberiGB) GB liberi sul disco di sistema: fai spazio." }
    $tipi = @($Pc.Dischi | ForEach-Object { $_.Tipo })
    if ($tipi -contains 'HDD' -and $tipi -contains 'SSD') { $c += 'Hai sia SSD sia hard disk: installa i giochi sull''SSD.' }
    elseif ($tipi -contains 'HDD') { $c += 'C''è solo un hard disk: un SSD ridurrebbe caricamenti e scatti.' }
    if ($Pc.Avvio -gt 8) { $c += "$($Pc.Avvio) programmi partono con Windows: spegni quelli inutili da Gestione attività > Avvio." }
    if (@($Pc.Schede).Count -gt 1) { $c += 'Ci sono due schede video: nel pannello di controllo della scheda dedicata assegna il gioco a quella.' }
    if (@($Pc.Schede | Where-Object { Test-Fermi $_.Nome }).Count -gt 0) {
        $c += 'La scheda NVIDIA è probabilmente Fermi: non usare DXVK/Vulkan, lascia FusionFix su DirectX 9.'
    }
    if ($c.Count -eq 0) { $c += 'Nessun problema evidente.' }
    return $c
}

# Profilo di partenza per GTA 4: stime da provare, non misure.
function Ottieni-ProfiloGta4($Pc) {
    $video = 0
    foreach ($s in @($Pc.Schede)) { if ($s.MemoriaGB -gt $video) { $video = $s.MemoriaGB } }
    if ($Pc.RamGB -le 4.5 -or $video -le 2 -or $Pc.Core -le 2) {
        return [pscustomobject]@{ Nome = 'Leggero (stile PS3)'; Voci = @('Risoluzione 1280x720, limite 30 fps',
            'Texture, riflessi e acqua medi; ombre basse','Distanza visiva 21, dettagli 10, traffico 15-20',
            'Ombre notturne, antialiasing e sfocature spenti') }
    }
    if ($video -le 4) {
        return [pscustomobject]@{ Nome = 'Medio'; Voci = @('Risoluzione 1920x1080, limite 30 o 60 fps',
            'Texture alte; riflessi, acqua e ombre medi','Distanza visiva 30, dettagli 40, traffico 30') }
    }
    return [pscustomobject]@{ Nome = 'Alto'; Voci = @('Risoluzione dello schermo, limite 60 fps',
        'Texture, riflessi, acqua e ombre alti','Distanza visiva 50, dettagli 70, traffico 50') }
}

function Mostra-Analisi {
    Scrivi-Titolo 'Analisi del PC'
    $pc = Leggi-Componenti
    $r = @("Windows:  $($pc.Windows)",
        "CPU:      $($pc.Cpu) - $($pc.Core) core, $($pc.Thread) thread",
        "RAM:      $($pc.RamGB) GB, liberi $($pc.RamLiberaMB) MB - moduli $($pc.Moduli) su $($pc.Slot) slot")
    foreach ($s in $pc.Schede) { $r += "Video:    $($s.Nome) - $($s.MemoriaGB) GB - driver $($s.Driver)" }
    foreach ($d in $pc.Dischi) { $r += "Disco:    $($d.Nome) - $($d.Tipo) - $($d.GB) GB" }
    $r += "Spazio:   $($pc.LiberiGB) GB liberi su $($env:SystemDrive)"
    $r += ''; $r += 'Programmi che usano più RAM:'
    $r += @(Get-Process | Group-Object ProcessName | ForEach-Object {
        [pscustomobject]@{ Nome = $_.Name; MB = [int](($_.Group | Measure-Object WorkingSet64 -Sum).Sum / 1MB) }
    } | Sort-Object MB -Descending | Select-Object -First 8 | ForEach-Object { "  {0,6} MB  {1}" -f $_.MB, $_.Nome })
    $r += ''; $r += 'Consigli:'
    $r += @(Ottieni-Consigli $pc | ForEach-Object { "  - $_" })
    $profilo = Ottieni-ProfiloGta4 $pc
    $r += ''; $r += "Profilo GTA 4 da provare: $($profilo.Nome)"
    $r += @($profilo.Voci | ForEach-Object { "  - $_" })
    $r | ForEach-Object { Write-Host $_ }

    New-Item -ItemType Directory -Path $CartellaDati -Force | Out-Null
    $file = Join-Path $CartellaDati 'analisi.txt'
    $r | Set-Content -Path $file -Encoding UTF8
    Write-Host ''; Write-Host "Salvato in: $file" -ForegroundColor DarkGray
}

# ---------- 2. Programmi e RAM ----------
function Chiudi-Programmi {
    $sessione = (Get-Process -Id $PID).SessionId
    $gruppi = @(Get-Process | Where-Object { $_.SessionId -eq $sessione -and $ProgrammiChiudibili -contains $_.ProcessName } | Group-Object ProcessName)
    if ($gruppi.Count -eq 0) { Write-Host 'Nessun programma superfluo aperto.'; return }
    Write-Host 'Programmi aperti che puoi chiudere (salva prima il tuo lavoro):'
    foreach ($g in $gruppi) { Write-Host ("  {0,6} MB  {1}" -f [int](($g.Group | Measure-Object WorkingSet64 -Sum).Sum / 1MB), $g.Name) }
    $scelta = (Read-Host 'Chiudo [T]utti, [U]no alla volta, [N]essuno?').Trim().ToUpper()
    if ($scelta -ne 'T' -and $scelta -ne 'U') { return }
    foreach ($g in $gruppi) {
        if ($scelta -eq 'U' -and -not (Chiedi-Conferma "Chiudo $($g.Name)?")) { continue }
        foreach ($p in $g.Group) { try { if ($p.MainWindowHandle -ne 0) { [void]$p.CloseMainWindow() } } catch { } }
        Start-Sleep -Seconds 3
        $rimasti = @(Get-Process -Name $g.Name -ErrorAction SilentlyContinue | Where-Object { $_.SessionId -eq $sessione })
        # Una finestra ancora aperta di solito chiede di salvare: non la forzo.
        if (@($rimasti | Where-Object { $_.MainWindowHandle -ne 0 }).Count -gt 0) {
            Write-Host "  $($g.Name): finestra ancora aperta, lo lascio stare." -ForegroundColor Yellow
            continue
        }
        $rimasti | Stop-Process -Force -ErrorAction SilentlyContinue
        Write-Host "  $($g.Name): chiuso." -ForegroundColor Green
    }
}

function Libera-Ram($Escludi) {
    if (-not ('OttGaming.Memoria' -as [type])) {
        Add-Type -Namespace OttGaming -Name Memoria -MemberDefinition '[DllImport("psapi.dll", SetLastError = true)] public static extern bool EmptyWorkingSet(IntPtr h);'
    }
    $intoccabili = @('explorer','dwm','csrss','winlogon','sihost','ctfmon','audiodg','fontdrvhost','ShellExperienceHost','StartMenuExperienceHost') + @($Escludi)
    $sessione = (Get-Process -Id $PID).SessionId
    $prima = Leggi-RamLiberaMB
    foreach ($p in Get-Process) {
        if ($p.SessionId -ne $sessione -or $p.Id -eq $PID -or $p.WorkingSet64 -lt 30MB -or $intoccabili -contains $p.ProcessName) { continue }
        try { [void][OttGaming.Memoria]::EmptyWorkingSet($p.Handle) } catch { }
    }
    Start-Sleep -Seconds 1
    $dopo = Leggi-RamLiberaMB
    Write-Host "RAM libera: $prima MB -> $dopo MB" -ForegroundColor Green
}

# ---------- 3. Modalita gioco e ripristino ----------
function Attiva-ModalitaGioco {
    if (Test-Path $FileStato) {
        Write-Host 'Le impostazioni originali sono già salvate: non le sovrascrivo.' -ForegroundColor DarkGray
    } else {
        $registro = @(foreach ($i in $ImpostazioniGioco) {
            [pscustomobject]@{ Percorso = $i.Percorso; Nome = $i.Nome; Valore = (Leggi-Registro $i.Percorso $i.Nome) }
        })
        New-Item -ItemType Directory -Path $CartellaDati -Force -ErrorAction Stop | Out-Null
        [pscustomobject]@{ Piano = (Leggi-PianoAttivo); Registro = $registro } |
            ConvertTo-Json -Depth 4 | Set-Content -Path $FileStato -Encoding UTF8 -ErrorAction Stop
    }
    foreach ($i in $ImpostazioniGioco) {
        try { Scrivi-Registro $i.Percorso $i.Nome $i.Valore; Write-Host "  $($i.Testo)" -ForegroundColor Green }
        catch { Write-Host "  Non riuscito: $($i.Testo)" -ForegroundColor Yellow }
    }
    if (Leggi-SuBatteria) { Write-Host '  Sei a batteria: non cambio il piano energetico. Collega l''alimentatore.' -ForegroundColor Yellow }
    elseif (-not (Esiste-Piano $PianoPrestazioni)) { Write-Host '  Piano "Prestazioni elevate" non presente: lascio quello attuale.' }
    elseif (Imposta-Piano $PianoPrestazioni) { Write-Host '  Piano energetico: Prestazioni elevate' -ForegroundColor Green }
    else { Write-Host '  Piano energetico non cambiato.' -ForegroundColor Yellow }
}

function Ripristina-Impostazioni {
    if (-not (Test-Path $FileStato)) { Write-Host 'Niente da ripristinare.'; return }
    $ok = $true
    try { $stato = Get-Content $FileStato -Raw -Encoding UTF8 | ConvertFrom-Json } catch { $stato = $null }
    if ($null -eq $stato) { Write-Host "File di ripristino illeggibile: $FileStato" -ForegroundColor Red; return }
    foreach ($v in @($stato.Registro)) {
        try {
            if ($null -eq $v.Valore) { Togli-Registro $v.Percorso $v.Nome } else { Scrivi-Registro $v.Percorso $v.Nome $v.Valore }
        } catch { $ok = $false; Write-Host "  Non ripristinato: $($v.Nome)" -ForegroundColor Yellow }
    }
    if ($stato.Piano -and -not (Imposta-Piano $stato.Piano)) { $ok = $false; Write-Host '  Piano energetico non ripristinato.' -ForegroundColor Yellow }
    if ($ok) { Remove-Item $FileStato; Write-Host 'Impostazioni originali ripristinate.' -ForegroundColor Green }
    else { Write-Host 'Ripristino incompleto: riprova con la voce 3.' -ForegroundColor Yellow }
}

function Avvia-Sessione {
    Scrivi-Titolo 'Modalità gioco'
    $nome = (Read-Host 'Nome del gioco senza .exe [Invio = GTAIV]').Trim() -replace '\.exe$', ''
    if (-not $nome) { $nome = 'GTAIV' }
    try {
        Attiva-ModalitaGioco
        Chiudi-Programmi
        Libera-Ram $nome
        Write-Host ''; Write-Host "Ora avvia il gioco. Aspetto $nome.exe (massimo 10 minuti)..." -ForegroundColor Cyan
        Write-Host 'Lascia aperta questa finestra: alla chiusura del gioco rimetto tutto a posto. Ctrl+C per annullare.'
        $limite = (Get-Date).AddMinutes(10); $visto = $false; $ultimoId = 0
        while ($true) {
            $gioco = @(Get-Process -Name $nome -ErrorAction SilentlyContinue)[0]
            if ($gioco) {
                $visto = $true
                if ($gioco.Id -ne $ultimoId) {
                    $ultimoId = $gioco.Id
                    try { $gioco.PriorityClass = 'AboveNormal'; Write-Host 'Gioco trovato: priorità alzata. Buon divertimento!' -ForegroundColor Green }
                    catch { Write-Host 'Gioco trovato, ma Windows non permette di cambiarne la priorità.' -ForegroundColor Yellow }
                }
                # Attende l'uscita, poi 15 secondi nel caso il gioco si riavvii da solo.
                Wait-Process -Id $gioco.Id -ErrorAction SilentlyContinue
                $limite = (Get-Date).AddSeconds(15)
            } elseif ((Get-Date) -gt $limite) {
                if (-not $visto) { Write-Host "$nome.exe non è partito." -ForegroundColor Yellow }
                break
            }
            Start-Sleep -Seconds 2
        }
    } finally { Ripristina-Impostazioni }
}

# ---------- 4. File temporanei ----------
function Trova-FileVecchi($Cartella, $Giorni) {
    $limite = (Get-Date).AddDays(-$Giorni)
    foreach ($e in @(Get-ChildItem -LiteralPath $Cartella -Force -ErrorAction SilentlyContinue)) {
        # I collegamenti possono portare fuori dalla cartella: li salto.
        if ($e.Attributes -band [IO.FileAttributes]::ReparsePoint) { continue }
        if ($e.PSIsContainer) { Trova-FileVecchi $e.FullName $Giorni }
        elseif ($e.LastWriteTime -lt $limite -and $e.CreationTime -lt $limite) { $e }
    }
}
function Pulisci-Temporanei {
    Scrivi-Titolo 'Pulizia file temporanei'
    $cartella = Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'Temp'
    if (-not (Test-Path -LiteralPath $cartella)) { Write-Host 'Cartella temporanea non trovata.'; return }
    $lista = @(Trova-FileVecchi $cartella 7)
    if ($lista.Count -eq 0) { Write-Host 'Niente da pulire.'; return }
    $mb = [int](($lista | Measure-Object Length -Sum).Sum / 1MB)
    Write-Host "$($lista.Count) file più vecchi di 7 giorni, $mb MB, in $cartella"
    if (-not (Chiedi-Conferma 'Li elimino definitivamente?')) { return }
    $fatti = 0
    foreach ($f in $lista) { try { Remove-Item -LiteralPath $f.FullName -Force -ErrorAction Stop; $fatti++ } catch { } }
    Write-Host "Eliminati $fatti file; $($lista.Count - $fatti) erano in uso o protetti." -ForegroundColor Green
}

# ---------- Menu ----------
if ($SoloFunzioni) { return }

if (Test-Path $FileStato) {
    Write-Host 'L''ultima sessione non è stata chiusa correttamente.' -ForegroundColor Yellow
    if (Chiedi-Conferma 'Ripristino le impostazioni originali?') { Ripristina-Impostazioni }
}
while ($true) {
    Scrivi-Titolo 'OTTIMIZZATORE GAMING'
    Write-Host '1. Analizza il PC'
    Write-Host '2. Modalità gioco (prepara, aspetta il gioco, ripristina)'
    Write-Host '3. Ripristina le impostazioni originali'
    Write-Host '4. Chiudi programmi e libera RAM'
    Write-Host '5. Pulisci file temporanei vecchi'
    Write-Host '0. Esci'
    try {
        switch ((Read-Host 'Scelta').Trim()) {
            '1' { Mostra-Analisi }
            '2' { Avvia-Sessione }
            '3' { Ripristina-Impostazioni }
            '4' { Chiudi-Programmi; Libera-Ram @() }
            '5' { Pulisci-Temporanei }
            '0' { exit }
            default { Write-Host 'Scegli un numero da 0 a 5.' }
        }
    } catch { Write-Host "Errore: $($_.Exception.Message)" -ForegroundColor Red }
}
