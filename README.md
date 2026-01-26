## Visual4Mac — Istruzioni rapide

Questo repository contiene gli script e la configurazione per eseguire Visual Paradigm in un container Docker su macOS.

## Prerequisiti

- Docker Desktop per macOS: installa la versione Desktop e assicurati di aver abilitato il socket di default dalle impostazioni di Docker (in modo che i comandi docker funzionino dal tuo utente). Verifica che Docker sia in esecuzione prima di procedere.
- Un client VNC — io uso TurboVNC Viewer. Puoi installarlo su macOS con Homebrew cask:

```zsh
brew install --cask turbovnc-viewer
```

## Cosa c'è nella repo

All'interno della repository troverai i seguenti elementi principali:

- `Dockerfile` e uno script bash (nello stesso path della repo) che scarica Visual Paradigm dal sito del professore, builda l'immagine Docker ed esegue il container.
- La cartella `dotfiles` — NON toccarla: contiene i file di configurazione necessari al container per funzionare correttamente.
- La cartella `realworkspace` — generata dallo script di build/run; è usata per condividere la tua directory di lavoro con il container così che tu possa accedere ai file salvati da Visual Paradigm direttamente dal Finder. 

## Avvio e uso

1. Assicurati che Docker Desktop sia avviato.

2. Clona la repo con il seguente comando: `git clone https://github.com/m-mazzeo/Visual4Mac.git`

3. Esegui lo script bash fornito con  il comando `cd Visual4Mac/ && ./install_VP4UML.sh` (lo script scarica Visual Paradigm, builda l'immagine e avvia il container). Lo script creerà anche la cartella `realworkspace` se non esiste.

4. Apri il client TurboVNC Viewer e connettiti all'indirizzo:

```
localhost::5901
```

Quando premi Invio ti verrà richiesta una password. La password è:

```
studenti
```

Dopo la connessione potrai usare l'interfaccia grafica di Visual Paradigm in esecuzione all'interno del container.

## Note utili

- Non modificare manualmente la cartella `dotfiles`: le impostazioni lì contenute sono necessarie al container.
- La cartella `realworkspace` è pensata come punto di condivisione tra host e container: usa quella cartella per aprire/salvare progetti così li trovi anche nel Finder.
- Se riscontri problemi con il socket Docker su macOS, controlla le impostazioni di Docker Desktop e riavvia l'applicazione.

## Contatti / Autore

Questo repository è pensato per l'uso didattico fornito dal professore; segui le istruzioni fornite dalle note del corso per ulteriori dettagli.
