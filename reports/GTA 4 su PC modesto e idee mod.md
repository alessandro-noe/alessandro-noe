# GTA 4 regge, la famiglia mafiosa manca

**Sì, sul portatile GTA 4 dovrebbe essere giocabile, ma l'obiettivo realistico è 30 fotogrammi al secondo a 1366x768 o 1280x720, con cali in città.** È una stima: non ho trovato nessuna misura attendibile di GTA 4 con GeForce 820M, Core i3 e 4 GB di memoria, e nulla è stato provato nel gioco. FusionFix, la mod gratuita che corregge molti difetti della versione PC, conviene installarla, ma con gli effetti extra spenti e in modalità DirectX 9. L'opzione alternativa, DXVK/Vulkan, non è utilizzabile sulla 820M. Per le mod, il gioco contiene già quasi tutto il necessario: qui sotto ci sono **28 idee**, dal pizzo sui negozi all'albero di famiglia. Altri hanno già realizzato guerre tra bande, guardie del corpo e persino una gerarchia familiare, ma una mod che riproduca per intero le meccaniche del Padrino 2 su GTA 4 è **non trovata**. Lo spazio più libero è l'insieme di estorsione, racket con bonus e capi da eliminare in un modo preciso. Consiglio di lavorare in C# con ScriptHookDotNet, partendo da GTAIV-PaidBodyguards, che è riutilizzabile con licenza MIT. La prima cosa da fare è verificare che funzioni insieme a FusionFix 5.1.2.

**Come leggere le prove.** I link senza simbolo portano a pagine o file aperti e letti. Il simbolo **†** indica una fonte vista solo negli estratti del motore di ricerca, perché la pagina non era accessibile: va ricontrollata. "Stima" indica un mio giudizio. La ricerca è aggiornata al 25 dicembre 2026.

## Sul portatile l'obiettivo sensato è 30 fps

La GeForce 820M è una scheda video economica del 2014, quasi identica alle vecchie 710M e GT 720M ([Notebookcheck†](https://www.notebookcheck.net/NVIDIA-GeForce-820M.108477.0.html)). La memoria rientra nei requisiti minimi ufficiali, che chiedono 1,5 GB di RAM e 256 MB di memoria video ([Steam†](https://store.steampowered.com/app/12210/Grand_Theft_Auto_IV_The_Complete_Edition/)). Il dubbio è il processore: la pagina di Rockstar indica un modello a quattro core ([Rockstar†](https://support.rockstargames.com/articles/7BOteXZsOSvgaEsyzz743i/grand-theft-auto-iv-pc-system-requirements)), mentre gli i3 portatili di quegli anni ne hanno di norma due.

Le testimonianze più vicine danno solo un'idea dell'intervallo. Non sono test controllati.

| Computer | Risultato riferito | Quanto aiuta |
|---|---|---|
| 820M, processore a circa 1,7 GHz, 4 GB | Il gioco partiva a 800x600 con grafica bassa; nessun dato sugli fps ([Tom's Hardware†](https://forums.tomshardware.com/threads/why-is-gta-4-running-on-low-settings-on-my-nvidia-geforce-820m.2272473/)) | Stessa scheda, ma senza misura |
| Grafica integrata Intel HD 4000 | 15-30 fps, media 22 ([Steam†](https://steamcommunity.com/app/12210/discussions/0/558754259377708944/?l=english)) | Riferimento basso |
| i5-8250U, Radeon 530, 8 GB | 36 fps stabili, con limite a 36, a 1366x768 ([FusionFix, segnalazione 1486](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/issues/1486)) | Portatile nettamente più potente |

**La mia stima, a bassa affidabilità:** 30 fps in interni e zone tranquille; cali attorno ai 20, o anche sotto, guidando veloce ad Algonquin, di notte, con la pioggia o nelle sparatorie. I 60 fps stabili non sono realistici. In città il limite sarà probabilmente il processore, quindi abbassare soltanto la risoluzione può servire a poco.

### FusionFix aiuta, ma non è un acceleratore

L'ultima versione pubblicata trovata è la **5.1.2**, di ottobre 2026. Include un limitatore di fps e supporta pienamente solo la Complete Edition, cioè l'edizione venduta oggi ([README 5.1.2](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/blob/v5.1.2/readme.md)). Corregge anche il riconoscimento della memoria video, perciò il vecchio file `commandline.txt` in genere non serve più ([versioni pubblicate](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/releases)).

Gli effetti aggiuntivi però pesano. In una segnalazione del 2023 un utente misurava circa il 25% di lavoro in più per la scheda video, e un collaboratore consigliava ai PC deboli di spegnere sfocatura e antialiasing e di ridurre le ombre ([segnalazione 235](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/issues/235)). La pagina principale del progetto descrive inoltre miglioramenti alla memoria e agli scatti in auto che **non sono nella 5.1.2**. Quando usciranno, varrà la pena rifare la prova.

**DXVK va escluso.** È un componente che traduce la grafica del gioco verso Vulkan, un sistema grafico più moderno. La guida di riferimento della comunità nomina la 820M tra i modelli non supportati e richiede schede più recenti anche per la variante "legacy" ([guida di Gillian](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/optimization.md)). Con un i3 di sesta generazione potrebbe usarlo solo la grafica Intel integrata, non la 820M.

### Profilo intermedio da cui partire

Questa tabella è una **mia proposta non provata**. Segue le indicazioni della guida, che per guadagnare fluidità fa ridurre ombre, distanze, riflessi e sfocature ([risoluzione dei problemi](https://github.com/gillian-guide/gillian-guide.github.io/blob/main/docs/en/resources/troubleshooting.md)).

| Impostazione | Partenza | Se rallenta |
|---|---|---|
| Risoluzione | 1366x768 | 1280x720 |
| API grafica in FusionFix | DirectX 9 | DirectX 9 |
| Texture (le "pellicole" degli oggetti) | Medie; alte solo con 2 GB video | Medie |
| Riflessi e acqua | Medi | Bassi |
| Ombre / ombre notturne | Medie / spente | Basse / spente |
| Filtro ombre | Sharp | Sharp |
| Distanza visiva / dettagli | 22-25 / 25-30 | 15 / 15-20 |
| Densità veicoli | 20-25 | 10-15 |
| Antialiasing, nebbia, raggi solari, sfocature | Spenti | Spenti |
| Limite fps / VSync | 30 / spento | 30 / spento |
| File `FusionFix.ini` | `ExtraDynamicShadows = 0`, `HighResolutionShadows = 0` | Uguale |

Conviene giocare con l'alimentatore collegato, chiudere il browser, evitare pacchetti di texture HD e verificare che il gioco usi la scheda NVIDIA. Se si può migliorare un solo pezzo, un SSD riduce caricamenti e scatti, mentre altri 4 GB aiutano se restano aperti altri programmi. Per confrontare le impostazioni, fate lo stesso giro di 10 minuti di giorno e di notte, cambiando una voce per volta.

## Per la base scelgo C#, perché il pezzo più utile esiste già

Uno **script** è un piccolo programma che aggiunge regole al gioco. Per farlo funzionare serve uno **script hook**, cioè un "ponte" che lo carica. Le ricerche portavano a due scelte diverse: CLEO Redux, con linguaggio JavaScript, oppure ScriptHookDotNet (SHDN), con linguaggio C#.

| | CLEO Redux (JavaScript) | ScriptHookDotNet (C#) |
|---|---|---|
| Complete Edition 1.2.0.59 | Sì ([documentazione](https://github.com/cleolibrary/CLEO-Redux/blob/master/docs/en/introduction.md)) | Sì, con la variante di Tomasak ([guida](https://github.com/gillian-guide/gillian-guide.github.io/blob/master/docs/en/resources/mod-dependencies.md)) |
| Manutenzione | Attiva: versione 1.6.0 del 28 novembre 2026 ([modifiche](https://github.com/cleolibrary/CLEO-Redux/blob/master/CHANGELOG.md)) | Ferma: ultima modifica nell'agosto 2024 ([Tomasak](https://github.com/Tomasak/gta4_scripthookdotnet)) |
| Comodità | Ricarica gli script mentre il gioco è aperto ([documentazione](https://github.com/cleolibrary/CLEO-Redux/blob/master/docs/en/script-lifecycle.md)) | Può compilare da solo i file `.cs` all'avvio, come fa PaidBodyguards |
| Esempi per GTA 4 | Pochi | Molti, compresa quasi ogni mod affine trovata |
| Base mafiosa riutilizzabile | Non trovata | **PaidBodyguards, licenza MIT** |
| Con FusionFix 5.1.2 | Nessuna conferma trovata | Nessuna conferma per questa versione; indizi contrastanti |

**Raccomandazione unica: Complete Edition 1.2.0.59, FusionFix 5.1.2 e ScriptHookDotNet nella variante di Tomasak, con script in C#.** Per un progetto qualsiasi da principianti CLEO Redux sarebbe la scelta più comoda e meglio mantenuta. Per questo progetto conta di più non dover riscrivere da zero circa 8.000 righe già pronte.

[GTAIV-PaidBodyguards](https://github.com/Wismanu/GTAIV-PaidBodyguards) richiede proprio ScriptHookDotNet per la Complete Edition 1.2.0.59. Il suo README lo dice in modo esplicito e spiega che il file `PaidBodyguards.cs` viene compilato al caricamento del gioco. **Non specifica però quale variante di SHDN usare e non parla di FusionFix.** La licenza MIT permette di modificare e ridistribuire il codice conservando l'avviso di licenza.

**La compatibilità resta il rischio principale.** Una mod dichiara di essere stata provata con FusionFix usando SHDN 1.7.1.9 ([Nexus 1515†](https://www.nexusmods.com/gta4/mods/1515)). Esiste però una segnalazione di blocco al caricamento con SHDN e FusionFix dalla versione 3 in poi ([segnalazione 625†](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/issues/625)). Se la prova fallisce, il piano B è CLEO Redux: si riscrivono le idee in JavaScript e PaidBodyguards resta un modello da studiare.

Non serve quindi tornare a una versione vecchia del gioco. Il "downgrade" alla 1.0.8.0 ha senso solo per strumenti come IV-SDK .NET, che nella versione ufficiale funziona solo su 1.0.7.0 e 1.0.8.0 ([README](https://github.com/ClonkAndre/IV-SDK-DotNet)), e riduce il supporto di FusionFix.

## I 28 progetti usano pezzi già presenti

Rockstar ha già lasciato nel gioco guerre tra bande, rinforzi, autobombe, convogli e furti su commissione, visibili negli [script originali decompilati](https://github.com/0x52617665/GTAIVMissionScripts). Vanno studiati, non copiati, perché il codice resta di Rockstar. Ci sono anche modelli di mafiosi, russi, albanesi, irlandesi, triadi e altri gruppi ([elenco](https://github.com/David-Lor/GTAIV-SimpleGangWar/blob/HEAD/docs/PedModels.md)). L'obiettivo è ricreare **meccaniche**: nessuna idea richiede file, modelli o voci del Padrino 2.

**Difficoltà e carico sono stime, non misure.** "Basso" significa quasi solo calcoli e menu; "medio" fino a circa 8 personaggi o 2-3 veicoli in più; "alto" oltre. "PNG" indica i personaggi guidati dal computer.

### A. Famiglia mafiosa

| # | Mod | Cosa fa | Cosa riusa | Difficoltà | Carico |
|---|---|---|---|---|---|
| 1 | **Pizzo sui negozi** | Minacci il gestore: troppo poco non paga, troppo e scappa o chiama aiuto | Negozi, gestori, reazioni di paura | Media | Basso |
| 2 | **Riscossione quotidiana** | Le attività producono denaro da ritirare di persona o con un uomo | Orologio, denaro, icone mappa | Facile | Basso |
| 3 | **Racket con monopolio** | Possedere tutte le attività di un tipo dà un bonus | Giubbotti, armi, auto | Media | Basso |
| 4 | **Registro del Don** | Menu con territori, guardie, incassi e attacchi | Mappa di pausa, menu | Media in 2D, difficile in 3D | Basso |
| 5 | **Albero di famiglia** | Soldati, capi e vice con promozioni e abilità | Modelli mafiosi, file di dati | Media | Basso |
| 6 | **Squadra con specialità** | Tre uomini: medico, demolitore, picchiatore, incendiario | Gruppo del giocatore, fuoco, esplosioni | Media | Medio |
| 7 | **Guardie alle attività** | Paghi 2-4 guardie, create solo quando sei vicino | Comportamento di guardia | Media | Medio |
| 8 | **Attacchi rivali** | Avviso al telefono: difendi, mandi uomini o perdi l'attività | Telefono, convogli | Media-difficile | Alto da vicino, basso se simulato |
| 9 | **Condizioni di uccisione** | Il capo muore per sempre solo nel modo giusto | Controlli su arma e luogo | Media | Basso |
| 10 | **Attentato e ricostruzione** | L'attività colpita non incassa per giorni; l'edificio non crolla | Autobomba di Packie | Facile-media | Basso, con picco |
| 11 | **Funzionari corrotti** | Paghi per meno polizia, retate sui rivali o ricostruzioni | Livello di ricercato, telefono | Facile | Basso |
| 12 | **Favori dal telefono** | Lavori che danno denaro o informazioni sui capi | Telefoni pubblici, SMS | Media | Basso-medio |
| 13 | **Commissione e diplomazia** | Rispetto, tregue, tributi e guerra con le famiglie | Relazioni tra gruppi | Media | Basso |
| 14 | **Assalto alla villa del Don** | Finale con tre ondate e un boss | Ville e magazzini esterni | Difficile | Alto |

### B. Affari e criminalità

| # | Mod | Cosa fa | Cosa riusa | Difficoltà | Carico |
|---|---|---|---|---|---|
| 15 | **Guerre di quartiere** | Porta nel gioco base le guerre di The Lost and Damned | Modelli di gang | Media | Alto |
| 16 | **Convogli da assaltare** | Furgone scortato con carico da rubare | Schema dei convogli della droga | Media | Medio |
| 17 | **Rifugi e attività in vendita** | Compri proprietà | Interni, icone | Facile | Basso |
| 18 | **Gestione del club** | Incassi, buttafuori e problemi serali | Schema di The Ballad of Gay Tony | Media | Medio |
| 19 | **Officina di ricettazione** | Nuove liste di auto da rubare, senza fine | SMS, furti su commissione | Facile | Basso |
| 20 | **Spaccio con prezzi di zona** | Compri e rivendi dove conviene | Spacciatori, zone | Facile-media | Basso |
| 21 | **Contratti da sicario** | Bersagli casuali e bonus sul metodo | Schema dei ricercati | Facile | Basso-medio |
| 22 | **Banche e blindati** | Colpo, fuga e spartizione | Blindati, banca | Media | Medio-alto |
| 23 | **Debiti e strozzinaggio** | Presti denaro e cerchi chi non paga | Fuga e reazioni fisiche | Facile-media | Basso |

### C. Amici e città

| # | Mod | Cosa fa | Cosa riusa | Difficoltà | Carico |
|---|---|---|---|---|---|
| 24 | **Amici nel giro** | Jacob, Packie, Roman e Dwayne aiutano la famiglia | Abilità già presenti | Media | Basso |
| 25 | **Memoria e vendetta** | Parenti e bande tornano a cercarti | Relazioni, file di dati | Media | Medio |
| 26 | **Mafiya Work offline** | Incarichi a tempo in stile vecchio multigiocatore | Regole e modello del boss | Media | Medio |
| 27 | **Spese da boss** | Stipendi, affitto e benzina danno un uso ai soldi | Denaro, orologio | Facile | Basso |
| 28 | **Modalità leggera** | Riduce traffico e passanti durante gli scontri | Controlli di densità | Facile | **Alleggerisce** |

La numero 28 ha un precedente autorevole: negli script delle guerre tra bande la stessa Rockstar abbassa la densità delle auto con un moltiplicatore di 0,4 ([script originali](https://github.com/0x52617665/GTAIVMissionScripts)). Per questo portatile propongo un tetto di **3 compagni e 6-8 nemici vivi insieme**, con nemici a ondate. Tutto il resto dell'impero va simulato con numeri, senza creare personaggi lontani.

Tre punti restano da controllare nel gioco: quali interni di negozi e banche siano aperti fuori dalle missioni, se gli oggetti degli episodi si possano usare nel gioco base e come salvare i dati. Per i salvataggi c'è già un buon esempio: PaidBodyguards conserva la squadra in un file separato, scritto quando il gioco salva ([README](https://github.com/Wismanu/GTAIV-PaidBodyguards)).

## Altri ci hanno provato, ma manca il pezzo più "Padrino"

Nel Padrino 2 si intimidiscono i negozianti ([Wikipedia†](https://en.wikipedia.org/wiki/The_Godfather_II_(video_game))) e controllare tutte le attività di un tipo dà un bonus, che il rivale perde se gliene togli anche una sola ([Giant Bomb†](https://www.giantbomb.com/the-godfather-ii/3030-23346/)). La squadra conta fino a sette uomini, tre attivi insieme ([Giant Bomb†](https://www.giantbomb.com/games/3030-23346/)). Le mod trovate per GTA 4 coprono solo parti di questo schema.

| Mod per GTA 4 | Cosa offre già | Cosa manca rispetto al Padrino 2 | Per noi |
|---|---|---|---|
| [GTA IV Overhaul†](https://www.nexusmods.com/gta4/mods/1541) (novembre 2026) | Albero di famiglia, promozioni, quartieri, guardie, droga, vendette | Negli estratti non compaiono pizzo, monopoli e condizioni di uccisione | **Il più vicino**; da provare prima |
| [Gang War ispirata a GTA 2†](https://www.nexusmods.com/gta4/mods/1515) (circa novembre 2026) | Distretti, rispetto, tributi, gradi della squadra | Estorsione, specialità e monopoli non visti | Idee per la 13; il download poteva essere in revisione |
| [PaidBodyguards](https://github.com/Wismanu/GTAIV-PaidBodyguards) (dicembre 2026) | Ruoli, livelli, lealtà, stipendi, ordini | Territori, racket, famiglie rivali, mappa | **Base di codice consigliata**, MIT |
| [enRAGE IV†](https://www.nexusmods.com/gta4/mods/1709) (novembre 2026) | Vendette, pattuglie, retate | Gestione di famiglia e attività | Riferimento per la 25; l'autore ammette di non averla provata in gioco |
| [Farnsworth's Business Mod†](https://gtaforums.com/topic/478112-farnsworths-business-mod/) (circa 2013) | Attività, reddito, personale | Conquista, famiglie, guardie, monopoli | Riferimento per 2 e 17; versioni vecchie |
| [TurfWars†](https://www.gtagaming.com/turfwars-f17526.html) (2012) | Quattro bande, angoli da tenere, boss | Economia, gerarchia, strategia | Riferimento per la 8 |
| [DrugWars Beta†](https://gtaforums.com/topic/526901-drugwars-beta/) (2012) | Territori, spaccio, banda | Mafia italiana, racket, gerarchia | Riferimento per la 20 |
| [SimpleGangWar](https://github.com/David-Lor/GTAIV-SimpleGangWar) (gennaio 2024) | Battaglia tra due squadre | Tutta la gestione | Riutilizzabile, licenza ISC |
| [From The Ground Up†](https://gtaforums.com/topic/1003559-new-mod-wip-from-the-ground-up-gang-mod/) | Annunciati territori, locali e mappa | Non giudicabile | Nessuna uscita trovata |

**Non trovati per GTA 4:** una mod completa in stile Padrino 2, uno script dedicato al pizzo, racket a tema con bonus di monopolio e condizioni di uccisione dei capi. "Non trovato" **non significa che non esistano**, perché Nexus Mods e i forum principali erano leggibili solo attraverso gli estratti.

GTA IV Overhaul merita una prova, ma non come base per questo portatile: l'autore segnala memoria esaurita dopo oltre 25 minuti e consiglia di ridurre distanza visiva, texture e traffico ([Nexus†](https://www.nexusmods.com/gta4/mods/1541)). Inoltre non ho trovato i permessi per riutilizzarne il codice. Se vi piace già così, conviene creare solo i pezzi mancanti, cioè 1, 3, 9 e 10; la convivenza tra le due mod andrebbe comunque provata.

Tra i GTA diversi dal 4, [Faction Wars](https://github.com/ryan75195/gtav-factions) per GTA 5 ha 31 zone e rivali con personalità diverse, con licenza MIT. Non si installa su GTA 4, ma è un buon modello per il Registro del Don.

## Ordine di lavoro: prima la prova tecnica, poi il pizzo

| Passo | Cosa fare | Quando andare avanti |
|---|---|---|
| 1 | Raccogliere i dati del portatile (tabella sotto) | Modello e memoria sono noti |
| 2 | Copiare cartella del gioco e salvataggi; misurare gli fps senza mod | Il gioco è stabile |
| 3 | Installare FusionFix 5.1.2 con il profilo intermedio e rifare il giro | È almeno altrettanto fluido |
| 4 | Aggiungere SHDN di Tomasak e uno script che mostra una scritta | Nessun blocco dopo 30 minuti |
| 5 | Aggiungere PaidBodyguards con un solo uomo | Funziona e resta dopo il salvataggio; se no, piano B |
| 6 | Creare la prima versione: **28 + 1 + 2 + 11**, con un solo negozio | Pizzo, incasso e polizia funzionano |
| 7 | Aggiungere **3 + 4 + 5 + 6** | Il file dei dati sopravvive ai ricaricamenti |
| 8 | Aggiungere **7 + 8 + 9 + 13**, infine la **14** | Gli fps restano accettabili negli scontri |

**Dati da chiedere all'amico:**

| Dato | Dove trovarlo | Perché conta |
|---|---|---|
| Modello esatto dell'i3 | Gestione attività, scheda Prestazioni | Un i3 a basso consumo ("U") calerà di più in città |
| Memoria della 820M: 1 o 2 GB | Programma gratuito GPU-Z | Decide la qualità delle texture |
| Versione di Windows | Impostazioni, Sistema | Il Launcher di Rockstar non supporta più Windows 7 e 8 ([GameRant†](https://gamerant.com/rockstar-games-launcher-windows-78-support-end-update-1084-patch-notes/)) |
| Disco: HDD o SSD, e spazio libero | Gestione attività | Influenza caricamenti e scatti; servono 22 GB |
| RAM: uno o due moduli, slot libero | Gestione attività, Memoria | Dice se si può passare a 8 GB |
| Modello Asus e risoluzione dello schermo | Etichetta sotto il portatile, impostazioni schermo | Serve per aggiornamenti e profilo |
| Versione del gioco | Proprietà di `GTAIV.exe` | Deve essere 1.2.0.59 |
| Tastierino numerico presente | A occhio | PaidBodyguards usa quei tasti per molti comandi |

## Conclusione

Il limite del portatile favorisce l'idea più originale. Le parti che distinguono il Padrino 2, cioè estorsione, monopoli, gerarchia e diplomazia, sono soprattutto regole e numeri, quindi pesano poco. A costare sono le grandi sparatorie, che molte mod esistenti offrono già. Una mod più strategica e con scontri piccoli sarebbe insieme più adatta a questo PC e meno simile a ciò che esiste.

Per uso privato, il progetto può crescere un pezzo alla volta. Prima di pubblicarlo, invece, bisogna leggere le regole ufficiali. La tolleranza dichiarata da Take-Two riguarda mod gratuite e per giocatore singolo, ed esclude materiale di altri giochi e "nuovi giochi, storie, missioni o mappe" ([testo citato da FusionFix](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix)). Un sistema di attività libere sembra quindi più prudente di una nuova storia, e conviene evitare nomi e marchi del Padrino.
