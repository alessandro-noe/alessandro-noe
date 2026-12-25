<#
  Ottimizzatore Gaming - Windows 10/11, PowerShell 5.1 o successivo.
  Analizza il PC, prepara Windows per giocare e rimette tutto a posto alla fine.
  Non tocca antivirus, aggiornamenti, servizi o file di paging.
  Del driver NVIDIA cambia solo il profilo di GTA IV, se lo chiedi, e lo sa ripristinare.
#>
param(
    [switch]$SoloFunzioni,
    # Uso interno: operazioni eseguite in una finestra da amministratore.
    [ValidateSet('', 'CpuCrea', 'CpuRimuovi', 'NvidiaApplica', 'NvidiaRipristina', 'Gta4Applica', 'Gta4Ripristina')][string]$Operazione = ''
)

$CartellaDati = Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'OttimizzatoreGaming'
$FileStato = Join-Path $CartellaDati 'stato.json'
$PianoPrestazioni = '8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c'
$PianoBilanciato = '381b4222-f694-41f0-9685-ff5bb260df2e'
$PianoCpu = '6f747467-616d-4e67-8370-750000000001'   # creato da questo script
$FileNvidia = Join-Path ([Environment]::GetFolderPath('CommonApplicationData')) 'OttimizzatoreGaming\nvidia.json'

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
    elseif ((Esiste-Piano $PianoCpu) -and (Imposta-Piano $PianoCpu)) { Write-Host '  Piano energetico: Gaming massime prestazioni' -ForegroundColor Green }
    elseif ((Esiste-Piano $PianoPrestazioni) -and (Imposta-Piano $PianoPrestazioni)) { Write-Host '  Piano energetico: Prestazioni elevate' -ForegroundColor Green }
    else { Write-Host '  Piano energetico non cambiato. Puoi crearne uno con la voce 6.' -ForegroundColor Yellow }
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

# ---------- 5. Profilo CPU ----------
function Esegui-Powercfg {
    & powercfg.exe @args 2>&1 | Out-Null
    return ($LASTEXITCODE -eq 0)
}
function Crea-PianoCpu {
    if (-not (Esiste-Piano $PianoCpu)) {
        # Copia "Prestazioni elevate"; se manca, "Bilanciato". I piani originali restano intatti.
        if (-not (Esegui-Powercfg /duplicatescheme $PianoPrestazioni $PianoCpu) -and
            -not (Esegui-Powercfg /duplicatescheme $PianoBilanciato $PianoCpu)) { throw 'Windows non ha permesso di creare il piano energetico.' }
    }
    [void](Esegui-Powercfg /changename $PianoCpu 'Gaming massime prestazioni' 'Creato da Ottimizzatore Gaming')
    $cpu = '54533251-82be-4824-96c1-47b60b740d00'
    # Valori applicati solo con l'alimentatore collegato.
    $voci = @(
        @('CPU minima al 100%', $cpu, '893dee8e-2bef-41e0-89c6-b55d0929964c', 100),
        @('CPU massima al 100%', $cpu, 'bc5038f7-23e0-4960-96da-33abaf5935ec', 100),
        @('Raffreddamento attivo (prima la ventola, poi il rallentamento)', $cpu, '94d3a615-a899-4ac5-ae2b-e4d8f634367f', 1),
        @('Turbo aggressivo, se la CPU lo ha', $cpu, 'be337238-0d82-4146-a960-4f3749d470c7', 2),
        @('Tutti i core sempre attivi', $cpu, '0cc5b647-c1df-4637-891a-dec35c318583', 100),
        @('Risparmio energetico PCI Express spento', '501a4d13-42af-4429-9fd1-a8218c268e20', 'ee12f906-d277-404b-b6da-e5fa1a576df5', 0)
    )
    foreach ($v in $voci) {
        if (Esegui-Powercfg /setacvalueindex $PianoCpu $v[1] $v[2] $v[3]) { Write-Host "  $($v[0])" -ForegroundColor Green }
        else { Write-Host "  Non disponibile su questo PC: $($v[0])" -ForegroundColor Yellow }
    }
    # A batteria la CPU deve poter rallentare.
    [void](Esegui-Powercfg /setdcvalueindex $PianoCpu $cpu '893dee8e-2bef-41e0-89c6-b55d0929964c' 5)
    Write-Host 'Profilo creato. La modalità gioco (voce 2) lo attiva e lo toglie da sola.' -ForegroundColor Green
    Write-Host 'Su un portatile vecchio controlla il calore: se si surriscalda, la CPU rallenta e il profilo peggiora le cose.' -ForegroundColor Yellow
}
function Rimuovi-PianoCpu {
    if (-not (Esiste-Piano $PianoCpu)) { Write-Host 'Il profilo CPU non c''è.'; return }
    if ((Leggi-PianoAttivo) -eq $PianoCpu -and -not (Imposta-Piano $PianoBilanciato)) { throw 'Il profilo è in uso e non riesco a cambiarlo.' }
    if (Esegui-Powercfg /delete $PianoCpu) { Write-Host 'Profilo CPU rimosso.' -ForegroundColor Green }
    else { throw 'Windows non ha permesso di rimuovere il profilo.' }
}

# ---------- 6. Profilo NVIDIA per GTA IV ----------
# Usa l'interfaccia ufficiale del driver (NVAPI), la stessa base dati del Pannello di controllo NVIDIA.
$CodiceNvidia = @"
using System;
using System.Runtime.InteropServices;
using System.Text;
namespace OttGaming {
public class ErroreNvidia : Exception {
    public int Codice;
    public ErroreNvidia(string f, int c) : base("NVIDIA " + f + ": errore " + c) { Codice = c; }
}
public class ProfiloNvidia : IDisposable {
    [DllImport("nvapi64.dll", EntryPoint = "nvapi_QueryInterface", CallingConvention = CallingConvention.Cdecl)]
    static extern IntPtr Cerca(uint id);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate int F0();
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate int F1(IntPtr a);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate int FOut(out IntPtr a);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate int F2(IntPtr a, IntPtr b);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate int FTrovaApp(IntPtr s, byte[] nome, out IntPtr p, byte[] app);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate int FTrovaProfilo(IntPtr s, byte[] nome, out IntPtr p);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate int FCrea(IntPtr s, byte[] info, out IntPtr p);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate int FStruttura(IntPtr s, IntPtr p, byte[] dati);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate int FLeggi(IntPtr s, IntPtr p, uint id, byte[] dati);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate int FId(IntPtr s, IntPtr p, uint id);

    // Dimensioni e posizioni prese da nvapi.h (NVDRS_*_V1).
    const int Testo = 4096, DimVoce = 12320, DimProfilo = 4116, DimApp = 12296;
    IntPtr sessione = IntPtr.Zero, profilo = IntPtr.Zero;

    static T Funzione<T>(uint id) where T : class {
        IntPtr p = Cerca(id);
        if (p == IntPtr.Zero) throw new ErroreNvidia("funzione assente " + id.ToString("X8"), -136);
        return (T)(object)Marshal.GetDelegateForFunctionPointer(p, typeof(T));
    }
    static void Ok(string f, int c) { if (c != 0) throw new ErroreNvidia(f, c); }
    static byte[] Nuova(int dim) { byte[] b = new byte[dim]; Metti(b, 0, (uint)(dim | (1 << 16))); return b; }
    static void Metti(byte[] b, int pos, uint v) { BitConverter.GetBytes(v).CopyTo(b, pos); }
    static void MettiTesto(byte[] b, int pos, string t) {
        byte[] x = Encoding.Unicode.GetBytes(t);
        if (x.Length > Testo - 2) throw new ArgumentException("Percorso troppo lungo");
        x.CopyTo(b, pos);
    }
    static byte[] SoloTesto(string t) { byte[] b = new byte[Testo]; MettiTesto(b, 0, t); return b; }

    public ProfiloNvidia() {
        Ok("Initialize", Funzione<F0>(0x0150e828)());
        Ok("CreateSession", Funzione<FOut>(0x0694d52e)(out sessione));
        try { Ok("LoadSettings", Funzione<F1>(0x375dbd6b)(sessione)); } catch { Dispose(); throw; }
    }
    // Profilo gia associato all'eseguibile. Falso se non esiste.
    public bool TrovaApp(string exe) {
        int c = Funzione<FTrovaApp>(0xeee566b2)(sessione, SoloTesto(exe), out profilo, Nuova(DimApp));
        if (c == -166) return false;
        Ok("FindApplicationByName", c); return true;
    }
    public bool TrovaProfilo(string nome) {
        int c = Funzione<FTrovaProfilo>(0x7e4a9a0b)(sessione, SoloTesto(nome), out profilo);
        if (c == -163) return false;
        Ok("FindProfileByName", c); return true;
    }
    public void Crea(string nome, string exe) {
        byte[] info = Nuova(DimProfilo); MettiTesto(info, 4, nome);
        Ok("CreateProfile", Funzione<FCrea>(0xcc176068)(sessione, info, out profilo));
        byte[] app = Nuova(DimApp); MettiTesto(app, 8, exe); MettiTesto(app, 8 + Testo, "Grand Theft Auto IV");
        Ok("CreateApplication", Funzione<FStruttura>(0x4347a9de)(sessione, profilo, app));
    }
    public void Elimina() { Ok("DeleteProfile", Funzione<F2>(0x17093206)(sessione, profilo)); }
    // Valore scelto dall'utente in questo profilo; -1 se vale quello predefinito.
    public long LeggiUtente(uint id) {
        byte[] b = Nuova(DimVoce);
        int c = Funzione<FLeggi>(0x73bf8338)(sessione, profilo, id, b);
        if (c == -160) return -1;
        Ok("GetSetting", c);
        bool qui = BitConverter.ToUInt32(b, 4108) == 0, predefinito = BitConverter.ToUInt32(b, 4112) != 0;
        return (qui && !predefinito) ? (long)BitConverter.ToUInt32(b, 8220) : -1;
    }
    public void Scrivi(uint id, uint valore) {
        byte[] b = Nuova(DimVoce); Metti(b, 4100, id); Metti(b, 8220, valore);
        Ok("SetSetting", Funzione<FStruttura>(0x577dd202)(sessione, profilo, b));
    }
    public void Predefinito(uint id) {
        int c = Funzione<FId>(0x53f0381e)(sessione, profilo, id);
        if (c != -160) Ok("RestoreProfileDefaultSetting", c);
    }
    // Finche non si chiama Salva, il driver non cambia nulla.
    public void Salva() { Ok("SaveSettings", Funzione<F1>(0xfcbc7e14)(sessione)); }
    public void Dispose() {
        if (sessione != IntPtr.Zero) { Funzione<F1>(0xdad9cff8)(sessione); sessione = IntPtr.Zero; }
    }
}}
"@
$NomeProfiloNvidia = 'GTA IV - Ottimizzatore Gaming'

function Apri-Nvidia {
    if (-not ('OttGaming.ProfiloNvidia' -as [type])) { Add-Type -TypeDefinition $CodiceNvidia }
    try { return (New-Object OttGaming.ProfiloNvidia) }
    catch {
        $e = $_.Exception.GetBaseException()
        if ($e -is [DllNotFoundException]) { throw 'Driver NVIDIA non trovato: installa prima il driver.' }
        throw $e
    }
}
function Ha-DueSchede { return (@(Get-CimInstance Win32_VideoController | Where-Object { $_.Name -match 'Intel|AMD|Radeon' }).Count -gt 0) }

function Ottieni-VociNvidia($DueSchede) {
    $voci = @(
        @{ Id = 0x1057EB71; Valore = 1; Testo = 'Gestione alimentazione: prestazioni massime' },
        @{ Id = 0x00CE2691; Valore = 20; Testo = 'Filtro texture: prestazioni elevate' }
    )
    if ($DueSchede) {
        $voci += @{ Id = 0x10F9DC80; Valore = 1; Testo = 'Usa la scheda NVIDIA, non quella integrata (1/2)' }
        $voci += @{ Id = 0x10F9DC81; Valore = 1; Testo = 'Usa la scheda NVIDIA, non quella integrata (2/2)' }
    }
    return $voci
}
function Trova-ProfiloGta4($Nv) {
    try { return $Nv.TrovaApp('GTAIV.exe') }
    catch {
        if ($_.Exception.GetBaseException().Codice -ne -182) { throw }
        # Piu profili usano lo stesso nome: serve il percorso completo.
        $exe = (Read-Host 'Incolla il percorso completo di GTAIV.exe').Trim().Trim('"')
        if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) { throw 'File non trovato.' }
        return $Nv.TrovaApp($exe.Replace('\', '/'))
    }
}
function Applica-Nvidia {
    $nv = Apri-Nvidia
    try {
        $creato = -not (Trova-ProfiloGta4 $nv)
        if ($creato) { $nv.Crea($NomeProfiloNvidia, 'gtaiv.exe') }
        $voci = @(Ottieni-VociNvidia (Ha-DueSchede))
        # Prima si salvano i valori originali, poi si modifica.
        if (-not (Test-Path $FileNvidia)) {
            $originali = @(foreach ($v in $voci) { [pscustomobject]@{ Id = $v.Id; Valore = $nv.LeggiUtente($v.Id) } })
            New-Item -ItemType Directory -Path (Split-Path $FileNvidia) -Force -ErrorAction Stop | Out-Null
            [pscustomobject]@{ Creato = $creato; Valori = $originali } | ConvertTo-Json -Depth 4 |
                Set-Content -Path $FileNvidia -Encoding UTF8 -ErrorAction Stop
            $nuovoFile = $true
        }
        try {
            foreach ($v in $voci) { $nv.Scrivi($v.Id, $v.Valore) }
            $nv.Salva()
        } catch { if ($nuovoFile) { Remove-Item $FileNvidia }; throw }
        foreach ($v in $voci) { Write-Host "  $($v.Testo)" -ForegroundColor Green }
        Write-Host 'Profilo NVIDIA di GTA IV applicato. Vale solo per questo gioco.' -ForegroundColor Green
    } finally { $nv.Dispose() }
}
function Ripristina-Nvidia {
    if (-not (Test-Path $FileNvidia)) { Write-Host 'Nessun profilo NVIDIA da ripristinare.'; return }
    $stato = Get-Content $FileNvidia -Raw -Encoding UTF8 | ConvertFrom-Json
    $nv = Apri-Nvidia
    try {
        if ($stato.Creato) { if ($nv.TrovaProfilo($NomeProfiloNvidia)) { $nv.Elimina() } }
        elseif (Trova-ProfiloGta4 $nv) {
            foreach ($v in @($stato.Valori)) { if ($v.Valore -lt 0) { $nv.Predefinito($v.Id) } else { $nv.Scrivi($v.Id, $v.Valore) } }
        }
        $nv.Salva()
        Remove-Item $FileNvidia
        Write-Host 'Profilo NVIDIA riportato come prima.' -ForegroundColor Green
    } finally { $nv.Dispose() }
}

# ---------- 7. Impostazioni grafiche di GTA IV ----------
# SETTINGS.CFG e' cifrato: si usa commandline.txt, letto dal gioco all'avvio.
$ParametriGta4 = @('-width 1280', '-height 720', '-texturequality 1', '-shadowquality 1', '-shadowdensity 0',
    '-viewdistance 20', '-detailquality 10', '-minspecaudio')

function Unisci-Parametri($Esistenti, $Nuovi) {
    $nomi = @($Nuovi | ForEach-Object { ($_ -split '\s+')[0] })
    # I parametri possono stare tutti su una riga: li separo a ogni "-lettera".
    $vecchi = @([regex]::Split((@($Esistenti) -join ' '), '\s+(?=-[A-Za-z])') | ForEach-Object { $_.Trim() } | Where-Object { $_ })
    return @($vecchi | Where-Object { $nomi -notcontains ($_ -split '\s+')[0] }) + @($Nuovi)
}
function Ottieni-CartellaGta4 {
    if (Get-Process -Name GTAIV -ErrorAction SilentlyContinue) { throw 'Chiudi prima GTA IV.' }
    . (Join-Path $PSScriptRoot 'LeggiGTA4.ps1') -SoloFunzioni
    $exe = Trova-Gioco
    if (-not $exe) { $exe = (Read-Host 'Gioco non trovato. Incolla il percorso completo di GTAIV.exe').Trim().Trim('"') }
    if (-not $exe -or -not (Test-Path -LiteralPath $exe -PathType Leaf)) { throw 'GTAIV.exe non trovato.' }
    return (Split-Path $exe)
}
function Applica-Gta4 {
    $file = Join-Path (Ottieni-CartellaGta4) 'commandline.txt'
    $copia = "$file.originale"
    $esistenti = @()
    if (Test-Path -LiteralPath $file) { $esistenti = @(Get-Content -LiteralPath $file) }
    # La copia si fa una volta sola. Vuota significa che prima il file non c'era.
    if (-not (Test-Path -LiteralPath $copia)) {
        if (Test-Path -LiteralPath $file) { Copy-Item -LiteralPath $file $copia -ErrorAction Stop }
        else { New-Item -ItemType File -Path $copia -ErrorAction Stop | Out-Null }
    }
    $tutti = @(Unisci-Parametri $esistenti $ParametriGta4)
    $tutti | Set-Content -LiteralPath $file -Encoding ASCII -ErrorAction Stop
    $tutti | ForEach-Object { Write-Host "  $_" -ForegroundColor Green }
    Write-Host 'Impostazioni di GTA IV scritte.' -ForegroundColor Green
    Write-Host 'Da mettere a mano nel gioco: traffico 10, riflessi e acqua bassi, limite 30 fps.' -ForegroundColor Yellow
    try {
        $tutti -join ' ' | Set-Clipboard
        Write-Host 'Se il gioco le ignora, incollale (Ctrl+V) nei parametri di avvio di Steam o del Launcher Rockstar.'
    } catch { }
}
function Ripristina-Gta4 {
    $file = Join-Path (Ottieni-CartellaGta4) 'commandline.txt'
    $copia = "$file.originale"
    if (-not (Test-Path -LiteralPath $copia)) { Write-Host 'Niente da ripristinare.'; return }
    if ((Get-Item -LiteralPath $copia).Length -eq 0) {
        Remove-Item -LiteralPath $file -ErrorAction SilentlyContinue
        Remove-Item -LiteralPath $copia -ErrorAction Stop
    } else { Move-Item -LiteralPath $copia $file -Force -ErrorAction Stop }
    Write-Host 'commandline.txt riportato come prima. Il gioco può aver già salvato i valori: controllali nel menu.' -ForegroundColor Green
}

# ---------- Operazioni da amministratore ----------
function Esegui-Operazione($Nome) {
    switch ($Nome) {
        'CpuCrea' { Crea-PianoCpu }
        'CpuRimuovi' { Rimuovi-PianoCpu }
        'NvidiaApplica' { Applica-Nvidia }
        'NvidiaRipristina' { Ripristina-Nvidia }
        'Gta4Applica' { Applica-Gta4 }
        'Gta4Ripristina' { Ripristina-Gta4 }
    }
}
function Avvia-ComeAdmin($Nome) {
    $io = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
    if ($io.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { Esegui-Operazione $Nome; return }
    Write-Host 'Windows chiederà il permesso di amministratore: il risultato appare in una seconda finestra.'
    try {
        Start-Process powershell.exe -Verb RunAs -Wait -ErrorAction Stop -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`" -Operazione $Nome"
    } catch { Write-Host 'Permesso negato: non ho cambiato nulla.' -ForegroundColor Yellow }
}
function Scegli-Azione($Titolo, $Applica, $Togli) {
    Scrivi-Titolo $Titolo
    switch ((Read-Host '[A]pplica, [R]ipristina, Invio per tornare indietro').Trim().ToUpper()) {
        'A' { Avvia-ComeAdmin $Applica }
        'R' { Avvia-ComeAdmin $Togli }
    }
}

# ---------- Menu ----------
if ($SoloFunzioni) { return }
if ($Operazione) {
    try { Esegui-Operazione $Operazione } catch { Write-Host "Errore: $($_.Exception.GetBaseException().Message)" -ForegroundColor Red }
    Read-Host 'Premi Invio per chiudere' | Out-Null
    exit
}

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
    Write-Host '6. Profilo CPU massime prestazioni'
    Write-Host '7. Profilo NVIDIA per GTA IV'
    Write-Host '8. Impostazioni leggere di GTA IV'
    Write-Host '0. Esci'
    try {
        switch ((Read-Host 'Scelta').Trim()) {
            '1' { Mostra-Analisi }
            '2' { Avvia-Sessione }
            '3' { Ripristina-Impostazioni }
            '4' { Chiudi-Programmi; Libera-Ram @() }
            '5' { Pulisci-Temporanei }
            '6' { Scegli-Azione 'Profilo CPU massime prestazioni' 'CpuCrea' 'CpuRimuovi' }
            '7' { Scegli-Azione 'Profilo NVIDIA per GTA IV' 'NvidiaApplica' 'NvidiaRipristina' }
            '8' { Scegli-Azione 'Impostazioni leggere di GTA IV' 'Gta4Applica' 'Gta4Ripristina' }
            '0' { exit }
            default { Write-Host 'Scegli un numero da 0 a 8.' }
        }
    } catch { Write-Host "Errore: $($_.Exception.Message)" -ForegroundColor Red }
}
