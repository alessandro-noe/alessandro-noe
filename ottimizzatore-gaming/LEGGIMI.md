# Ottimizzatore Gaming

Script per Windows 10/11 che analizza il PC e lo prepara per giocare. Non serve installare nulla né essere amministratore.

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

## Limiti

- Non aumenta la potenza del PC: riduce gli scatti causati da programmi in background e poca RAM.
- I programmi chiusi non vengono riaperti.
- Liberare RAM serve prima di avviare il gioco. Farlo di continuo può causare scatti.
- I profili per GTA 4 sono stime da provare.
- Non tocca antivirus, aggiornamenti, servizi, file di paging o driver.
