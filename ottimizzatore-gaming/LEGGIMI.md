# Ottimizzatore Gaming

Script per Windows 10/11 che analizza il PC e lo prepara per giocare. Non serve installare nulla. Solo le voci 6, 7 e 8 chiedono il permesso di amministratore.

## Uso

1. Metti `AVVIA.bat` e `OttimizzaGaming.ps1` nella stessa cartella.
2. Fai doppio clic su `AVVIA.bat`.
3. Scegli **1** per l'analisi, poi **2** prima di avviare il gioco.

## Cosa fa

| Voce | Effetto |
|---|---|
| 1. Analizza | Legge CPU, RAM, scheda video e dischi, poi dà consigli e un profilo per GTA 4 |
| 2. Modalità gioco | Attiva il piano "Prestazioni elevate", spegne la registrazione in background, propone di chiudere i programmi superflui, libera RAM e alza la priorità del gioco. Alla chiusura del gioco ripristina le impostazioni |
| 3. Ripristina | Rimette le impostazioni originali, per esempio dopo un blocco del PC |
| 4. Libera RAM | Chiude i programmi scelti e riduce la memoria usata dagli altri |
| 5. Pulisci | Elimina, dopo conferma, i file temporanei più vecchi di 7 giorni |
| 6. Profilo CPU | Crea il piano "Gaming massime prestazioni", valido con l'alimentatore collegato. La modalità gioco lo attiva e lo toglie da sola |
| 7. Profilo NVIDIA | Solo per GTA IV: alimentazione al massimo, filtro texture veloce e, sui portatili, uso della scheda NVIDIA |
| 8. GTA IV leggero | A gioco chiuso scrive in `commandline.txt` 1280x720, texture medie, ombre basse e distanze ridotte. Traffico, riflessi, acqua e limite fps vanno messi nel gioco |

Le voci 6, 7 e 8 si annullano scegliendo **R**.

## Limiti

- Non aumenta la potenza del PC: riduce gli scatti causati da programmi in background e poca RAM.
- I programmi chiusi non vengono riaperti.
- Liberare RAM serve prima di avviare il gioco. Farlo di continuo può causare scatti.
- I profili per GTA 4 sono stime da provare.
- Su un portatile vecchio il profilo CPU scalda di più: se la CPU si surriscalda e rallenta, rimuovilo.
- Non tocca antivirus, aggiornamenti, servizi o file di paging. Del driver NVIDIA cambia solo il profilo di GTA IV.

## Lettore GTA IV

`LEGGI_GTA4.bat` crea un rapporto sul desktop e lo copia negli appunti. Non modifica nulla.

- **1**: legge l'ultimo benchmark, lo confronta con i precedenti e cerca i crash degli ultimi 7 giorni.
- **2**: registra CPU, RAM, disco e temperatura della scheda video mentre giochi. Gli FPS arrivano solo dal benchmark del gioco.
