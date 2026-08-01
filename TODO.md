# TODO — Barbagia Live Desktop

## Stato attuale

- [x] Fork iniziale completato.
- [x] Rebranding package, App ID, protocollo e asset.
- [x] Build macOS Universal verificata.
- [x] Build Windows x64 NSIS verificata.
- [x] Installazione e avvio Windows verificati.
- [x] DMG macOS verificato.
- [x] Riferimenti utente a Jitsi rimossi dalla welcome page nelle traduzioni.
- [x] Client Windows verificato come alternativa operativa al totem dedicato.

---

## Da completare

### Client Windows chiuso

- [ ] Progettare e implementare una modalità applicativa chiusa per Windows.
- [ ] Impedire l’uscita volontaria dall’applicazione durante l’uso ordinario.
- [ ] Impedire apertura di browser, finestre esterne o applicazioni di sistema.
- [ ] Impedire navigazione verso URL esterni.
- [ ] Intercettare e neutralizzare `window.open`, link con `target="_blank"` e richieste di apertura esterna.
- [ ] Verificare il comportamento di popup, redirect e nuove finestre provenienti dall’iframe.
- [ ] Valutare blocco o gestione controllata delle scorciatoie di sistema compatibili con Electron.
- [ ] Definire il comportamento alla chiusura accidentale o intenzionale della finestra.
- [ ] Valutare riapertura automatica dell’applicazione dopo chiusura o crash.
- [ ] Valutare avvio automatico con Windows.
- [ ] Valutare esecuzione a schermo intero o in finestra bloccata.
- [ ] Mantenere una modalità di intervento tecnico riservata agli operatori CodeCorn tramite RustDesk o AnyDesk.

### Link e menu Help

- [ ] Impedire che il menu Help apra Chrome, Edge o altri browser.
- [ ] Impedire apertura esterna dei link:
  - Condizioni d’uso;
  - Privacy;
  - Feedback;
  - FAQ;
  - Codice sorgente.
- [ ] Decidere per ogni voce se:
  - mostrarla dentro una finestra interna controllata;
  - mostrarla dentro l’applicazione;
  - nasconderla;
  - disabilitarla.
- [ ] Verificare tutti gli handler Electron che utilizzano `shell.openExternal`.
- [ ] Verificare tutti i link React che possono produrre navigazione esterna.
- [ ] Verificare i popup generati dal contenuto remoto Jitsi.
- [ ] Applicare una whitelist stretta per i soli domini Barbagia Live eventualmente consentiti internamente.

### Coordinamento React Native / Desktop

- [ ] Definire prima il comportamento definitivo del client React Native Android.
- [ ] Derivare da tale decisione il comportamento coerente del client desktop.
- [ ] Evitare divergenze tra Android e Windows per:
  - accesso alla stanza;
  - gestione della schermata iniziale;
  - navigazione;
  - uscita;
  - assistenza remota;
  - provisioning;
  - gestione degli errori.

### Launcher e provisioning

- [ ] Valutare eventuale bypass controllato della welcome page.
- [ ] Valutare apertura diretta tramite protocol handler `barbagia-live://`.
- [ ] Valutare provisioning automatico dispositivo ↔ backend.
- [ ] Valutare identificativo stabile del dispositivo.
- [ ] Valutare associazione dispositivo ↔ museo.
- [ ] Valutare configurazione remota senza intervento locale dell’operatore museale.

### Distribuzione

- [ ] Aggiungere script `npm run dist:mac`.
- [ ] Aggiungere script `npm run dist:win`.
- [ ] Aggiungere script `npm run dist:linux`.
- [ ] Verificare futura notarizzazione macOS solo se necessaria alla distribuzione.
- [ ] Valutare firma Authenticode Windows prima della distribuzione pubblica.
- [ ] Verificare aggiornamenti automatici tramite `electron-updater`.
- [ ] Definire canali di aggiornamento per test e produzione.

### QA

- [ ] Verifica protocol handler.
- [ ] Verifica aggiornamenti.
- [ ] Verifica camera.
- [ ] Verifica microfono.
- [ ] Verifica condivisione schermo.
- [ ] Verifica audio di sistema.
- [ ] Test con server definitivo `live.barbagiamusei.it`.
- [ ] Test completo su Windows reale.
- [ ] Test chiusura finestra.
- [ ] Test crash e riavvio.
- [ ] Test popup e link esterni.
- [ ] Test scorciatoie da tastiera.
- [ ] Test intervento remoto con RustDesk.
- [ ] Test intervento remoto con AnyDesk.

---

## Regola applicativa fondamentale

Durante l’uso ordinario, l’utente non deve poter abbandonare il client desktop,
aprire il browser, aprire applicazioni esterne o navigare liberamente nel
sistema operativo.

L’accesso tecnico esterno è riservato agli operatori CodeCorn e avviene
esclusivamente tramite strumenti di assistenza remota come RustDesk o AnyDesk.

Questa regola deve guidare:

- navigazione;
- link;
- popup;
- menu;
- scorciatoie;
- gestione delle finestre;
- gestione della chiusura;
- aggiornamenti;
- recupero dagli errori.

---

## Decisioni progettuali

- Il parametro:

  `?termsAndConditions`

  è intenzionale e rappresenta un flag query parameter.

- Gli asset desktop derivano dagli stessi asset approvati per Web e React Native.

- I nomi tecnici delle librerie upstream Jitsi vengono mantenuti quando
  identificano componenti software reali.

- Prima di modificare il comportamento desktop va definita la UX definitiva
  del client Android, così da evitare divergenze tra le piattaforme.

- I riferimenti utente a Jitsi nella welcome page sono stati individuati sotto:

  `app/i18n/lang/`

- Le stringhe `enterConferenceNameOrUrl` sono state aggiornate nelle traduzioni
  interessate.

- Il client Windows è considerato una possibile alternativa operativa al totem
  dedicato, ma deve rispettare la stessa logica di ambiente chiuso e controllato.