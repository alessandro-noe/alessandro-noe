# Idee di mod per GTA IV con contenuti già presenti nel gioco (focus: famiglie mafiose alla Godfather II)

**Come leggere le prove** (ricerca del 25-12-2026)
- **[LETTO]** = file o README aperto davvero su GitHub (codice, README, script decompilati).
- **[SNIPPET]** = visto solo negli estratti/riassunti del motore di ricerca. La pagina NON è stata aperta: il proxy blocca nexusmods, gtaforums, gta.fandom, gta.wiki, gamepressure, giantbomb, wikipedia, pcgamer, moddb, libertycity.net, gtainside, lcpdfr, gtamods, web.archive.org. Scaricabilità, permessi e funzioni vanno ricontrollati sulla pagina.
- **[STIMA]** = giudizio mio (difficoltà e carico), non una fonte. Nessuna mod è stata provata in gioco.
- Nessuna idea richiede file, modelli o voci presi da The Godfather II: si ricreano solo le meccaniche.

## 1. Mod simili già esistenti

### Takeaway
Non ho trovato una mod per GTA IV che riproduca per intero The Godfather II. Esistono però due progetti del 2026 molto vicini (**GTA IV Overhaul** di NellyD1 e **GTA 2 inspired Gang War Mod**), una vecchia mod di attività commerciali (circa 2013) e una mod di guardie del corpo con licenza MIT aggiornata oggi. Lo spazio libero è la combinazione estorsione dei negozi + racket tematici con bonus + mappa strategica + specialità della squadra.

### Mod per GTA IV

| Mod | Autore | Data / ultimo agg. | Versione gioco | Scaricabile? | Codice / licenza | Cosa fa | Cosa manca rispetto a Godfather II | Prova |
|---|---|---|---|---|---|---|---|---|
| [GTA IV Overhaul - Family Tree, Nemesis System, Career, Drug Dealing and Gang Empire](https://www.nexusmods.com/gta4/mods/1541) (anche su [GTAinside](https://www.gtainside.com/gta4/mods/script-mods-e-g-lua-and-asi/222700-gta-iv-overhaul-mod)) | NellyD1 / NellyD_ | v2.0, 17-11-2026; changelog cita 2.1 | CE 1.2.0.59; file separato per 1.0.8.0 | Pagina elencata; download non verificato | Script C# per ScriptHookDotNet; permessi non trovati | Albero di famiglia per ogni gang (boss, luogotenenti, capi, made men, soldati, associati), promozioni, quartieri conquistabili, migliorabili e presidiabili con guardie, 6 droghe, colpi, nemesi | Negli estratti non compaiono: estorsione dei negozi, racket per tipo con bonus di monopolio, condizioni di uccisione, attentati con ricostruzione, favori di funzionari. L'autore segnala **memoria esaurita dopo 25+ minuti** e consiglia di abbassare distanza visiva, texture e traffico | [SNIPPET] |
| [Grand Theft Auto 2 inspired Gang War Mod](https://www.nexusmods.com/gta4/mods/1515) | non trovato | v15, circa nov. 2026 | CE 1.2.0.59, provata con FusionFix; ScriptHook + SHDN 1.7.1.9 | La pagina diceva "in attesa di revisione manuale": il file poteva non essere visibile | Non trovati | Guerre per i distretti, misuratore di rispetto da -1000 a +1000, tributi, telefoni pubblici, squadra con gradi da Recruit a Right Hand; un estratto cita dieci gang (incluse Ancelotti e Pegorino), attività criminale e "made man" (un'altra ricerca non ha riconfermato questi ultimi punti) | Estorsione, specialità, monopoli, condizioni di uccisione: non visti | [SNIPPET] |
| [enRAGE IV - Living City and Nemesis System](https://www.nexusmods.com/gta4/mods/1709) | mcchickenwingg | nov. 2026 | CE 1.2.0.59, 1.0.7, 1.0.8; SHDN | Dato per disponibile | File .cs + .ini, quindi leggibile; licenza non trovata | I PNG ricordano minacce e rapine, i parenti si vendicano, pattuglie di gang, funerali, retate | Nessuna gestione di famiglia o attività. La pagina ammette che **non era stata provata in gioco** | [SNIPPET] |
| [GTAIV-PaidBodyguards](https://github.com/Wismanu/GTAIV-PaidBodyguards) | Wismanu | 25-12-2026 | CE 1.2.0.59, SHDN | Sì, repository aperto | **MIT**, circa 8.000 righe C# | Reclutamento, ruoli (medico, pesante, cecchino, élite), livelli 1-10, lealtà, stipendi, agenda persistente, ordini, memoriale | Solo squadra: niente territori, racket, famiglie rivali o mappa. **Migliore base riutilizzabile trovata** | [LETTO] README, ini, licenza |
| [Farnsworth's Business Mod V2](https://gtaforums.com/topic/478112-farnsworths-business-mod/) ([archivio](https://www.gtagaming.com/farnsworths-business-mod-complete-v2-f21460.html)) | Farnsworth | ripubblicata nel [2013](https://gta-modificationss.blogspot.com/2013/08/farnsworths-business-mod.html); sembra abbandonata | 1.0.4 e 1.0.7, SHDN | Vari mirror | Non trovati | Compra attività, reddito, assumi/licenzia personale, rapine alle attività redditizie | Acquisto e non conquista; niente famiglie, guardie o monopoli; non si può rivendere | [SNIPPET] |
| [TurfWars](https://www.gtagaming.com/turfwars-f17526.html) ([gamepressure](https://www.gamepressure.com/download/grand-theft-auto-iv-turfwars-mod/zbb243), citata da [PC Gamer](https://pcgamer.com/gta-iv-mods/3)) | matt19811 | ultimo fix nov. 2012 | non indicata (epoca 1.0.7) | Archivio con file da 57 KB | TurfWars.cs, leggibile; licenza non trovata | 4 gang, angoli da tenere 3 minuti, boss, chiamata della propria gang | Economia, famiglia, racket; niente vista strategica | [SNIPPET] |
| [DrugWars Beta](https://gtaforums.com/topic/526901-drugwars-beta/) / [Gang Life - Drug Wars](https://libertycity.net/files/gta-4/46790-gang-life-drug-wars.html) | ch3y3zze | 2012; una versione rifatta compare tra le [mod del mese Nexus](https://www.nexusmods.com/gta4/mods/motm) | IV / EFLC | Non verificato | Non trovati | Schierarsi con giamaicani o portoricani, territori, spaccio, banda di 8 | Mafia italiana, racket, gerarchia | [SNIPPET] |
| [From The Ground Up](https://gtaforums.com/topic/1003559-new-mod-wip-from-the-ground-up-gang-mod/) | giftedomega | thread 22-9-2025; beta prevista Q1 2026 | non trovata | **Nessuna uscita trovata** | Non trovati | WIP: controllo territorio, gestione locali, mappa dei territori | Non giudicabile | [SNIPPET] |
| [GTAIV-SimpleGangWar](https://github.com/David-Lor/GTAIV-SimpleGangWar) (forse affine a [Nexus 1929](https://www.nexusmods.com/gta4/mods/1929), accreditata a Doinks) | David-Lor | 3-1-2024 | provata su 1.2.0.43 | Sì | **ISC** | Battaglia tra due squadre configurabili | È solo il motore dello scontro | [LETTO] |
| [GangRampage modificata](https://github.com/CombineSlayer24/GTAIV-GangRampage-Modified) ([originale](https://www.gtainside.com/en/gta4/mods/189518-gangrampage-mod/)) | CombineSlayer24 | 20-4-2024 | 1.0.8.0 (CE incerta) | Sì | Sorgente visibile, **nessuna licenza**: studiare, non copiare | Sicari di 15+ gang con veicoli e armi per episodio | Solo ondate di nemici | [LETTO] |
| [Ganglord - The Last Stand](https://www.nexusmods.com/gta4/mods/1483) | CGP / cgperfection | v1, data non trovata | CE e 1.0.7.0 | Pagina elencata | File .cs; licenza non trovata | Deathmatch tra gang; avverte di problemi oltre 50 personaggi | Niente economia o missioni | [SNIPPET] |
| [GangLand](https://www.nexusmods.com/gta4/mods/459), [Immersive Gang War](https://www.gtainside.com/en/gta4/mods/180102-gta-4-my-immersive-gang-war-mod-v3-1/) | vari | non trovata | non trovata | Pagine elencate | Non trovati | Cambiano popolazione e territori delle gang | Niente conquista né gestione | [SNIPPET] |
| [Safehouse acquistabili (Nexus 1194)](https://www.nexusmods.com/gta4/mods/1194) | non trovato | non trovata | 1.0.7.0, 1.0.8.0, CE; SHDN | Pagina elencata | Non trovati | Compra rifugi con cassa armi, cassa denaro, vestiti; elenco in .ini | Nessun reddito o attacco | [SNIPPET] |
| [Bodyguard Mod](https://libertycity.net/files/gta-4/10627-bodyguard-mod.html), [Crime Mod](https://www.moddb.com/addons/crime-mod) | vari | vecchie | Crime Mod: 1.0.4.0-1.0.7.0 | Pagine elencate | Non trovati | Guardie del corpo; rapina in banca e omicidi | Gestione | [SNIPPET] |
| Skin Vito Corleone ([LibertyCity](https://libertycity.net/files/gta-4/47761-vito-corleone-the-godfather.html)) | non trovato | vecchia | - | Pagina elencata | Non trovati | Solo aspetto | Tutto; inoltre è fuori dal perimetro richiesto | [SNIPPET] |

### Equivalenti in altri GTA (SOLO riferimenti di design, non installabili su IV)
- **GTA V - Gang and Turf Mod** (lucasvinbr): gang propria, territori, guerre. Sorgente **MIT**, repository aggiornato a set. 2026; il README chiede un credito — [GitHub](https://github.com/lucasvinbr/GTA5GangMod) [LETTO README]
- **GTA V - Faction Wars** (ryan75195): 31 zone, IA rivali con personalità diverse, gestione risorse; **MIT** — [GitHub](https://github.com/ryan75195/gtav-factions) [LETTO README]. Il più vicino a un "Don's View" con codice aperto; il README usa però immagini segnaposto, quindi maturità da verificare.
- **GTA V - Empire: Singleplayer Overhaul** beta 0.6 (thirtysixdotnine): incontri tra boss, quote da pagare o pretendere, attività condivise, scambio di distretti, vendette — [gta5-mods](https://www.gta5-mods.com/scripts/empire-singleplayer-overhaul) [SNIPPET]
- **GTA V - The Mob** 1.6 (Dealien): lavori per la mafia, inclusi "Protection Money" e difesa del covo — [gta5-mods](https://www.gta5-mods.com/tr/scripts/the-mob) [SNIPPET]
- **GTA III - GangTerritoryWars** (b3ast99): porta le guerre di San Andreas in III; **MIT** — [GitHub](https://github.com/b3ast99/III.GangTerritoryWars) [LETTO README]
- **San Andreas** - [Restored Gangs](https://libertycity.net/files/234208-restored-gangs.html) (famiglie italiane tagliate) e [Gang Bank System](https://libertycity.net/files/230502-obshhak-bandy.html) (reddito passivo per territorio) [SNIPPET]
- "GTA 1940s" su [ModDB](https://www.moddb.com/mods/gta-sc) è una conversione in stile Mafia per San Andreas, non per IV [SNIPPET]

### Esito "non trovato" e ricerche fatte
**Non trovati per GTA IV:** una mod completa in stile Godfather II, una conversione totale a tema Mafia/Corleone, uno script dedicato al pizzo sui negozi, una mod che si dichiari ispirata al "Don's View". Questo **non dimostra che non esistano**: i siti principali erano leggibili solo attraverso la ricerca.
Ricerche eseguite (web): "Godfather mod for GTA IV total conversion Corleone"; "GTA IV mafia mod total conversion 1940s / Mafia II / mob"; "The Godfather II mechanics inspired mod GTA IV Don's View strategic map family crew"; "GTA IV mod extortion protection money shops collect script"; "Nexus gta4 mafia family don capo racket made man Commission"; "gang wars turf territory script"; "take over gangs Liberty City become boss"; "buy businesses property income"; "bodyguard mod". Ricerche GitHub: "gta iv mafia / turf / bodyguard / property / business", "gta4 mafia", "gta4 gang war", "godfather gta" (per GTA IV hanno dato solo PaidBodyguards e SimpleGangWar).

### Gaps
- Permessi Nexus di 1541 e 1515, autore di 1515, presenza di estorsione in 1541: da controllare a mano **prima** di iniziare, per non rifare lavoro già fatto.

## 2. Meccaniche di The Godfather II e corrispondenza con GTA IV

### Takeaway
Quasi tutto è traducibile. La parte più originale (e leggera per il PC) è quella gestionale: racket, monopoli, albero di famiglia. La parte più costosa sono gli scontri con molti PNG.

### Cited Findings (tutte [SNIPPET])
- **Don's View**: mappa 3D dell'impero; si pianificano colpi e attacchi, si vedono le guardie rivali e si assegnano le proprie — [GameSpot](https://gamespot.com/articles/the-godfather-ii-updated-hands-on/1100-6203338/); descritta come uno strato "alla Risk" — [Shacknews](https://www.shacknews.com/article/54196/the-godfather-2-preview-new)
- **Racket ed estorsione**: si intimidisce il proprietario (picchiarlo, spaccare il negozio, appenderlo, colpire i clienti, puntargli l'arma) — [Wikipedia](https://en.wikipedia.org/wiki/The_Godfather_II_(video_game))
- **Crime ring**: possedere tutte le attività di un tipo dà un bonus — [gamepressure](https://gamepressure.com/thegodfather2/crime-rings/z61a13). Diamanti = giubbotti antiproiettile, prostituzione = tirapugni, gioco d'azzardo = munizioni incendiarie, armi = più esplosivi, officine = auto blindata, locali per adulti = guardie meno costose, droga = incasso doppio — [Giant Bomb](https://giantbomb.com/wiki/Games/The_Godfather_II)
- Anche i rivali godono del bonus; **basta togliere loro una sola attività per farlo sparire** — [Giant Bomb](https://www.giantbomb.com/the-godfather-ii/3030-23346/)
- **Squadra**: fino a 7 made men, 3 attivi insieme; gli altri difendono o attaccano — [Giant Bomb](https://www.giantbomb.com/games/3030-23346/). Dopo l'invio restano indisponibili alcuni minuti — [Shacknews](https://www.shacknews.com/article/54196/the-godfather-2-preview-new)
- **Specialità**: demolitore (bombe su auto ed edifici), picchiatore (sfonda porte), scassinatore (casseforti e porte), ingegnere (taglia reti, disattiva comunicazioni quindi niente rinforzi) — [Wikipedia](https://en.wikipedia.org/wiki/The_Godfather_II_(video_game)); medico (rianima) e incendiario — [gamepressure](https://www.gamepressure.com/thegodfather2/guide/z31a10)
- **Albero**: soldato, capo, vice; le promozioni aggiungono abilità — [guida trofei](https://www.playstationtrophies.org/game/the-godfather-ii/guide/), [gamepressure](https://gamepressure.com/thegodfather2/family-tree/z31a10)
- **Condizioni di uccisione**: un made man ucciso nel modo sbagliato torna dopo un po' — [guida trofei](https://www.playstationtrophies.org/forum/topic/10197-trophy-guide/). Eliminati tutti, si uccide il Don e si fa saltare la villa — [gamepressure](https://www.gamepressure.com/thegodfather2/dons-view/z41a02)
- **Favori**: i passanti danno denaro o condizioni di uccisione — [gamepressure](https://www.gamepressure.com/thegodfather2/the-dons-connections/z41a11). I funzionari danno favori conservabili, come ricostruire subito un'attività bombardata — [MobyGames](https://www.mobygames.com/game/40203)
- **Critica utile**: Kotaku ha criticato i favori affidati a sconosciuti in strada invece che al Don's View — [Kotaku](https://kotaku.com/the-godfather-ii-review-the-don-does-no-favors-5219026?tag=thegodfatherII)

### Corrispondenze (Inferences)
| Godfather II | Sistema GTA IV da riusare |
|---|---|
| Don's View | Menu script + blip colorati sulla mappa di pausa. Una vera vista 3D navigabile sarebbe molto più difficile |
| Estorsione | Mira al negoziante, reazioni `TASK_HANDS_UP` / `TASK_COWER`, battute ambientali |
| Guardie | PNG di gang + `TASK_GUARD_CURRENT_POSITION`, creati solo quando il giocatore è vicino |
| Made men | Gruppo del giocatore, come il rinforzo di Dwayne |
| Bombe | Autobomba di Packie, `ADD_EXPLOSION` |
| Incendiario | `START_SCRIPT_FIRE`, molotov |
| Funzionario di polizia | Moltiplicatore e livello di ricercato |
| Condizioni di uccisione | Controllo di arma/modo/luogo al momento della morte |
| Attacchi rivali | Convogli in stile guerre TLaD / droga TBoGT |

### Gaps
- Non trovati: costo delle guardie, percentuali di incasso, formula dei "punti di pressione" del negoziante, numeri di potenziamento.

## 3. Contenuti riutilizzabili di GTA IV

### Takeaway
Il gioco contiene già i mattoni: script Rockstar di guerre tra gang, rinforzi, autobombe, auto delle armi e furti su commissione, più modelli per una decina di fazioni.

### Cited Findings
- **Script originali decompilati**: 368 file per IV, 259 TLaD, 242 TBoGT — [GTAIVMissionScripts](https://github.com/0x52617665/GTAIVMissionScripts) [LETTO]. Esempi: `gangwar1/2`, `gangwarc` (TLaD); `drugwarscontrol/shipment/convoy/deal/pickup`, `clubsecurity` (TBoGT); `dwayne_backup`, `packie_bomb`, `jacob_gun_car`, `roman_taxi`, `car_theft_texts`, `mostwanted`, `vigilante`, `gambetti1-3`, `webrealestate` (IV).
  - Il repository dichiara pubblico dominio, ma il codice deriva dal gioco Rockstar: usarlo **per capire**, non per copiarlo o ridistribuirlo (cautela mia).
- **Funzioni di motore usate davvero da Rockstar** [LETTO, conteggio negli script]: `SET_GROUP_MEMBER` (790), `TASK_COMBAT` (1331), `SET_CHAR_RELATIONSHIP_GROUP` (1053), `TASK_GUARD_CURRENT_POSITION` (105), `ADD_EXPLOSION` (84), `START_SCRIPT_FIRE` (8), `SAY_AMBIENT_SPEECH` (2535), `SET_WANTED_MULTIPLIER` (565), `SET_CAR_DENSITY_MULTIPLIER` (631), `TASK_DRIVE_BY` (220).
- **Rockstar stessa riduce il traffico negli scontri**: `gangwar2` imposta la densità auto a 0,4; `drugwarsshipment` a 0,8, 0,4 e perfino 0 [LETTO, stesso repository]. È il precedente più utile per un PC debole.
- **Modelli di gang** — [elenco in SimpleGangWar](https://github.com/David-Lor/GTAIV-SimpleGangWar/blob/HEAD/docs/PedModels.md) [LETTO]: mafia `M_Y_GMAF_*`, `M_Y_GOON_01`, `M_O_MOBSTER`, `M_M_FATMOB_01`, `M_O_MPMOBBOSS`; russi `GRUS`/`GRU2`; albanesi `GALB`; irlandesi `GIRI`; giamaicani `GJAM`; coreani `GKOR`; latini `GLAT`; afroamericani `GAFR`; triadi `GTRI`; motociclisti `GBIK`. Solo TBoGT: `M_M_E2MAF_01/02`, `M_M_MAFUNION`, `M_Y_GUIDO_01/02`. Solo TLaD: `GANGELS`, `GLOST`.
- **Famiglie**: Gambetti (Jon Gravelli), Pavano, Messina, Lupisella, Ancelotti formano la Commissione; i Pegorino di Alderney ne restano fuori — [GTA Wiki](https://gta.wiki/w/The_Commission), [Grand Theft Wiki](https://www.grandtheftwiki.com/The_Commission) [SNIPPET]
- **TLaD**: 25 guerre per il 100%; vincere dà denaro ed esperienza ai compagni superstiti; armi ogni 10 vittorie fino a 50 — [Grand Theft Wiki](https://www.grandtheftwiki.com/Gang_Warfare_in_The_Lost_and_Damned) [SNIPPET]
- **TBoGT**: furti di droga con Armando ed Henrique contro 5 gang — [GTABase](https://www.gtabase.com/grand-theft-auto-iv/side-missions/drug-wars); gestione del Maisonette 9 — [GTA Wiki](https://gta.wiki/w/Club_Management) [SNIPPET]
- **Amici**: Roman taxi, Jacob armi, Packie autobomba, Brucie elicottero — [StrategyWiki](https://strategywiki.org/wiki/Grand_Theft_Auto_IV/Special_Abilities); Dwayne manda due uomini, soglia 60% ([Giant Bomb](https://giantbomb.com/wiki/Characters/Dwayne_Forge)) o 75% ([Grand Theft Wiki](https://www.grandtheftwiki.com/Backup)): fonti in conflitto [SNIPPET]
- **Polizia**: 30 ricercati, 10 per area; missioni vigilante anche contro gang — [Grand Theft Wiki](https://www.grandtheftwiki.com/Most_Wanted) [SNIPPET]. Le wiki le dicono esclusive di IV, però file `vigilante` e `mostwanted` esistono anche nei dump degli episodi [LETTO].
- **Auto su commissione**: 10 per Brucie via email, 30 per Stevie via SMS — [GTA Wiki](https://gta.wiki/w/Exotic_Exports), [Grand Theft Wiki](https://www.grandtheftwiki.com/Text_Message_Cars) [SNIPPET]
- **Multigiocatore** (Mafiya Work, Turf War, Cops 'n' Crooks): rimosso dalla Complete Edition PC — [TechRadar](https://www.techradar.com/news/gta-iv-is-making-a-comeback-on-steam-but-dont-get-excited-just-yet) [SNIPPET]; restano idee di regole da rifare offline.
- **Contenuto tagliato/inutilizzato**: veicoli, armi, personaggi e altro — [TCRF](https://tcrf.net/Grand_Theft_Auto_IV_(Windows)) [SNIPPET]. Zombie e traghetti risultano dalla copertura di una **build trapelata** ([GamesHub](https://www.gameshub.com/?p=2863357)): non sono nel gioco venduto e non vanno usati.

### Vincoli tecnici
- **ScriptHookDotNet** funziona sulla Complete Edition 1.2.0.59 secondo mod attuali — [PaidBodyguards](https://github.com/Wismanu/GTAIV-PaidBodyguards) [LETTO]; con FusionFix secondo [Nexus 1515](https://www.nexusmods.com/gta4/mods/1515) [SNIPPET]. Esiste però una segnalazione di crash al caricamento SHDN + FusionFix 3+ — [issue 625](https://github.com/ThirteenAG/GTAIV.EFLC.FusionFix/issues/625) [SNIPPET].
- **IV-SDK .NET** supporta solo 1.0.7.0 e 1.0.8.0 — [README](https://github.com/ClonkAndre/IV-SDK-DotNet) [LETTO]. Quindi per CE + FusionFix conviene SHDN.
- **Episodi**: in un pacchetto per CE del 2020 un commento segnala crash in TLaD e TBoGT — [GTAinside](https://www.gtainside.com/gta4/mods/161408-2020-complete-edition-asi-loader-scripthook) [SNIPPET]. Provare subito, e partire dal gioco base.
- **CPU**: Tom's Hardware lo definì il gioco più limitato dalla CPU provato fino ad allora — [Tom's Hardware](https://www.tomshardware.com/reviews/balanced-gaming-pc,2477-11.html); la densità veicoli può pesare molto sulla CPU — [GTAForums](https://gtaforums.com/topic/378730-graphical-performance-readme/), ma un utente non ha visto effetto — [Overclockers UK](https://forums.overclockers.co.uk/threads/terrible-gta-performance.18220448) [SNIPPET]
- **Numeri di PNG usati da altri**: 10 per squadra (SimpleGangWar, predefinito) e 3 guardie consigliate, massimo 7 (PaidBodyguards) [LETTO]; problemi oltre 50 (Ganglord) [SNIPPET].

### Inferences (budget consigliato per PC debole, [STIMA])
Massimo 3 compagni + 6-8 nemici vivi insieme, ondate invece di folle, rimozione rapida dei corpi, traffico a 0,4 durante gli scontri. Tutto il resto dell'impero va simulato a numeri, senza PNG.

## 4. Catalogo: 28 mod possibili

Difficoltà e carico sono [STIMA]. Carico: **Basso** = quasi solo calcoli/menu; **Medio** = fino a circa 8 PNG o 2-3 veicoli in più; **Alto** = oltre.

### A. Nucleo "famiglia mafiosa"
| # | Mod | Cosa fa | Cosa riusa | Precedente | Difficoltà | Carico |
|---|---|---|---|---|---|---|
| 1 | **Pizzo sui negozi** | Minacci il gestore; troppo poco non paga, troppo e scappa o chiama aiuto | Negozi e gestori presenti, `TASK_HANDS_UP`, `TASK_COWER`, battute | Nessuno trovato su IV; The Mob (V) | Media: ogni negozio va mappato e i gestori possono sparire | Basso |
| 2 | **Riscossione quotidiana** | Le attività versano denaro; passi a ritirarlo o mandi un uomo | Orologio, denaro, blip | Farnsworth [SNIPPET] | Facile: timer + salvataggio | Basso |
| 3 | **Racket tematici con monopolio** | Droga, armi, officine, locali: possederli tutti dà un bonus | Giubbotto, armi, auto esistenti | Nessuno trovato su IV | Media: dati e bilanciamento | Basso |
| 4 | **Registro del Don** (Don's View 2D) | Menu con territori, guardie, incassi, attacchi | Mappa di pausa, blip, menu | From The Ground Up (WIP); Faction Wars (V, MIT) | Media in 2D, difficile in 3D | Basso |
| 5 | **Albero di famiglia** | Soldato, capo, vice; promozioni e abilità | Modelli mafia, file di salvataggio | GTA IV Overhaul [SNIPPET] | Media | Basso |
| 6 | **Squadra con specialità** | 3 uomini: medico, demolitore, picchiatore, incendiario... | Gruppo del giocatore, fuoco, esplosioni | PaidBodyguards, MIT [LETTO] | Media: base già pronta; porte e reti difficili | Medio |
| 7 | **Guardie alle attività** | Paghi 2-4 guardie, visibili solo da vicino | `TASK_GUARD_CURRENT_POSITION` | GTA IV Overhaul [SNIPPET] | Media | Medio |
| 8 | **Attacchi delle famiglie rivali** | Avviso al telefono: difendi, manda uomini o perdi l'attività | Telefono, convogli stile TLaD/TBoGT | TurfWars, 1515 [SNIPPET] | Media-difficile: IA e percorsi | Alto da vicino, basso se simulato |
| 9 | **Condizioni di uccisione** | Il capo rivale muore per sempre solo nel modo giusto, altrimenti torna | Personaggi, controlli arma/luogo | Nessuno trovato su IV | Media | Basso |
| 10 | **Attentato e ricostruzione** | Bombardi un'attività: incasso zero per giorni | Autobomba di Packie, `ADD_EXPLOSION` | Script `packie_bomb` del gioco [LETTO] | Facile-media; gli edifici non crollano | Basso, picco nell'esplosione |
| 11 | **Funzionari corrotti** | Paghi per meno ricercato, una retata sui rivali, ricostruzione | Moltiplicatore ricercato, telefono | Liberty Tweaks ha un'opzione di corruzione [LETTO README] | Facile | Basso |
| 12 | **Favori dal telefono** | Lavori che danno denaro o informazioni, senza sconosciuti in strada | Telefoni pubblici, SMS | Mod 1515 (telefoni) [SNIPPET] | Media | Basso-medio |
| 13 | **Commissione e diplomazia** | Rispetto con le 5 famiglie + Pegorino: tregue, tributi, guerra | Gruppi di relazione, lore | 1515 (rispetto) [SNIPPET]; Empire (V) | Media | Basso |
| 14 | **Assalto alla villa del Don** | Finale per ogni famiglia: 3 ondate e boss | Ville e magazzini esterni già in mappa | Script missioni `gambetti*` [LETTO] come studio | Difficile: scenario curato a mano | Alto, contenibile a ondate |

### B. Attività criminali e gestione
| # | Mod | Cosa fa | Cosa riusa | Precedente | Difficoltà | Carico |
|---|---|---|---|---|---|---|
| 15 | **Guerre di quartiere in IV base** | Le guerre di TLaD con Niko | Modelli gang, logica TLaD | SimpleGangWar, ISC [LETTO] | Media | Alto (limitare a 10-12) |
| 16 | **Convogli da assaltare** | Furgone scortato, carico da rubare | Schema `drugwarsconvoy` | TBoGT stesso [LETTO] | Media | Medio |
| 17 | **Acquisto di rifugi e attività** | Compri proprietà | Interni e blip | Nexus 1194, Farnsworth [SNIPPET] | Facile | Basso |
| 18 | **Gestione del club** | Incassi, buttafuori, problemi serali, anche fuori da TBoGT | Schema `clubsecurity`, buttafuori | TBoGT stesso | Media: interni diversi per episodio | Medio (i club sono affollati) |
| 19 | **Officina di ricettazione infinita** | Liste auto rigenerate dopo le 30 di Stevie | Schema `car_theft_texts`, SMS | Gioco stesso [LETTO] | Facile | Basso |
| 20 | **Spaccio con prezzi per zona** | Compri e rivendi | Spacciatori, zone | [Pusher](https://www.nexusmods.com/gta4/mods/1561), [Liberty Pager](https://www.nexusmods.com/gta4/mods/1414) [SNIPPET] | Facile-media | Basso |
| 21 | **Contratti da sicario** | Bersagli casuali con bonus per il metodo | Schema `mostwanted` | Crime Mod [SNIPPET] | Facile | Basso-medio |
| 22 | **Rapine a banche e blindati** | Colpo, fuga, spartizione | Blindati `M_M_ARMOURED`, banca | [Robbery Mod](https://libertycity.net/files/gta-4/76483-robbery-mod.html) [SNIPPET] | Media; accesso agli interni da verificare | Medio-alto (polizia) |
| 23 | **Debiti e strozzinaggio** | Presti, poi cerchi chi non paga: fuga, minaccia o pestaggio | `TASK_SMART_FLEE_CHAR`, Euphoria | Nessuno trovato su IV | Facile-media | Basso |

### C. Vita, amici e città
| # | Mod | Cosa fa | Cosa riusa | Precedente | Difficoltà | Carico |
|---|---|---|---|---|---|---|
| 24 | **Amici nel giro** | Jacob, Packie, Roman, Dwayne danno bonus alla famiglia | Abilità già presenti | Script `jacob_gun_car`, `packie_bomb` [LETTO] | Media: rischio di toccare la storia | Basso |
| 25 | **Memoria e vendetta** | I parenti o la gang tornano a cercarti | Gruppi di relazione, salvataggio | enRAGE IV [SNIPPET] | Media | Medio |
| 26 | **Mafiya Work offline** | Incarichi a tempo in stile multigiocatore | Regole del MP, modello `M_O_MPMOBBOSS` | Modalità MP originale | Media | Medio |
| 27 | **Spese da boss** | Stipendi, affitto, benzina: il denaro torna utile | Denaro, orologio | Liberty Tweaks `PropertyCharges` [LETTO]; [fame, Nexus 408](https://www.nexusmods.com/gta4/mods/408) [SNIPPET] | Facile | Basso |
| 28 | **Modalità leggera automatica** | Durante gli scontri cala traffico e passanti, poi ripristina | `SET_CAR_/PED_DENSITY_MULTIPLIER` | Script Rockstar `gangwar2` [LETTO] | Facile | **Negativo: alleggerisce** |

### Inferences: ordine consigliato
1. Prima prova giocabile: **28 + 1 + 2 + 11** (leggere, poco rischio, e l'estorsione è il punto più scoperto).
2. Poi **3 + 4 + 5 + 6**, partendo da PaidBodyguards (MIT, mantenendo l'avviso di licenza).
3. Infine **7 + 8 + 9 + 13**, e per ultimo **14**.
Alternativa: provare prima GTA IV Overhaul (1541). Se soddisfa già la parte famiglia, creare solo i pezzi mancanti (1, 3, 9, 10). La compatibilità tra le due non è verificata.

### Gaps
- Non verificato quali interni di negozi e banche siano aperti fuori missione, né se modelli e armi esclusivi di un episodio si possano usare nel gioco base senza altri file.

## 5. Altri precedenti e stato

### Cited Findings
- **LCPDFR**: polizia; 1.1 è la versione finale, sviluppo chiuso (2014 o 2015 secondo le pagine), niente supporto ufficiale; la Legacy Edition aggiunge una patch di compatibilità — [LCPDFR](https://www.lcpdfr.com/files/file/4607-lcpd-first-response-legacy-edition/) [SNIPPET]
- **Liberty Tweaks**: revisione ampia e attiva (12-12-2026), con progressione, eventi casuali, piccoli eventi zombie notturni — [GitHub](https://github.com/catsmackaroo/LibertyTweaks) [LETTO]. Richiede IV-SDK .NET; nessun file di licenza alla radice, quindi solo studio.
- **Pack and Carry** (inventario, 2025) — [GitHub](https://github.com/ClonkAndre/PackAndCarry); **fuelmod** (benzina + auto personale, 2022) — [GitHub](https://github.com/lucas-labs/fuelmod-gtaiv)
- **Simple Native Trainer**: script più scaricato secondo LibertyCity — [LibertyCity](https://libertycity.net/files/gta-4/122795-simple-native-trainer-1.0.8.0.html) [SNIPPET]
- **IV Co-op**: storia in cooperativa per CE 1.2.0.59, cerca collaudatori — [GitHub](https://github.com/DanOSG/iv-coop) [LETTO README]
- Zombie completi: trovati solo per GTA V, es. [Simple Zombies](https://www.gta5-mods.com/sv/scripts/simple-zombies) [SNIPPET]

## 6. Cosa chiedono o lamentano i giocatori

### Takeaway
La lamentela meglio documentata è proprio quella che questa mod risolverebbe: soldi inutili, nessuna proprietà, niente guerre di territorio.

### Cited Findings (tutte [SNIPPET])
- Troppo denaro e poco da comprare; nessuna proprietà in cui investire — [GameWatcher](https://www.gamewatcher.com/reviews/grand-theft-auto-iv-review/9916)
- I fan criticarono l'assenza di elementi di San Andreas, comprese le **guerre di territorio** — [GameSpot](https://gamespot.com/articles/grand-theft-auto-4-is-a-bizarre-relic-of-a-bygone-era-for-open-world-games/1100-6513701/)
- Nessuna proprietà acquistabile in IV, TLaD e TBoGT — [GTABase](https://gtabase.com/grand-theft-auto-iv/properties)
- Secondo A.V. Club il taglio fu voluto, per concentrarsi su Niko — [A.V. Club](https://avclub.com/grand-theft-auto-iv-removed-economic-opportunity-to-tel-1798283372)
- Richieste: negozi 24/7 accessibili e rapinabili — [GTAForums](https://gtaforums.com/topic/744590-gta-iv-modding-requests-finds/page/10/); covo diverso per gang, inclusa una villa alla Padrino — [The GTA Place](https://thegtaplace.com/forums/topic/2540-propertyreal-estate-ideas-for-gta4/); più presenza delle altre famiglie mafiose — [GTAForums, Potential Grim](https://gtaforums.com/topic/945227-iveflc-potential-grim/)
- Personalizzazione auto, aerei, palestra e più varietà rispetto a San Andreas — [Sportskeeda](https://www.sportskeeda.com/gta/5-major-downgrades-gta-4-compared-gta-san-andreas), [GamesRadar](https://www.gamesradar.com/au/grand-theft-radar-could-gta-iv-disappoint/3/)

### Gaps
- Nessun sondaggio o dato quantitativo trovato: sono recensioni e singoli messaggi, non una misura della domanda. Reddit non ha dato risultati utili.
