#!/usr/bin/env cc-md

# Barbagia Live Desktop — Note di progetto

Questo documento raccoglie decisioni tecniche, convenzioni e scelte intenzionali
del fork desktop **Barbagia Live**.

Non sostituisce il `README.md`: serve a conservare il contesto progettuale e a
distinguere le scelte deliberate da errori, residui upstream o modifiche
temporanee.

## Identità applicativa

```text
Nome applicazione: Barbagia Live
Package name: barbagia-live-desktop
Application ID: it.barbagiamusei.live
Desktop name: it.barbagiamusei.live
Protocollo: barbagia-live://
Server predefinito: https://live.barbagiamusei.it
Repository: https://github.com/CodeCornTech/barbagia-live-desktop
```

## Origine del progetto

Barbagia Live Desktop deriva dal progetto open source:

```text
https://github.com/jitsi/jitsi-meet-electron
```

Il motore Jitsi, il relativo SDK e i nomi tecnici delle API upstream non vengono
rinominati quando identificano componenti software reali.

Esempi da conservare:

```text
@jitsi/electron-sdk
Jitsi Meet Electron SDK
Jitsi Meet iframe External API
jitsi-meet-electron-utils
```

Il rebranding riguarda invece:

* identità visiva;
* nome dell’applicazione;
* identificativi dei pacchetti;
* protocol handler;
* dominio predefinito;
* testi destinati all’utente;
* artefatti di distribuzione;
* riferimenti al progetto CodeCorn e Barbagia Musei.

## Asset condivisi

Gli asset desktop derivano dagli stessi sorgenti già approvati per le versioni
web e React Native di Barbagia Live.

File utilizzati:

```text
app/images/logo.svg
resources/icon.png
resources/icon.icns
resources/icons/512x512.png
```

La sorgente principale dell’icona è un PNG quadrato da `1024 × 1024` pixel.

L’asset non deve essere sostituito con un’icona Android già mascherata,
ritagliata o dotata di padding specifico per adaptive icon.

## URL delle condizioni

La configurazione utilizza:

```text
https://www.barbagiamusei.it/musei-in-diretta/?termsAndConditions
```

Il parametro:

```text
?termsAndConditions
```

è intenzionale.

Non rappresenta un parametro incompleto o dimenticato, ma un **flag query
parameter**: il codice applicativo deve verificare la presenza del parametro,
non il suo valore.

Esempio:

```js
const params = new URLSearchParams(window.location.search);

if (params.has('termsAndConditions')) {
    // Visualizza o porta in evidenza le condizioni di accesso.
}
```

Questa soluzione è stata scelta perché:

* descrive chiaramente l’intento direttamente nell’URL;
* evita valori artificiali come `=1` o `=true`;
* è sufficiente per l’unico caso applicativo previsto;
* resta leggibile anche durante un controllo manuale;
* il comportamento della pagina è interamente governato dal nostro codice.

Non sostituire automaticamente il parametro con un hash o con una coppia
chiave-valore senza una motivazione funzionale concreta.

## Backup locali

I backup non devono restare affiancati ai file sorgente con nomi come:

```text
*.bak
*.bak.*
*.orig
*.rej
```

I backup manuali devono essere raccolti sotto:

```text
_BACKUPS/
```

La directory è esclusa dal repository tramite `.gitignore`.

Le verifiche testuali devono escludere almeno:

```text
.git/
node_modules/
build/
dist/
_BACKUPS/
*.bak
*.bak.*
*.orig
*.rej
package-lock.json
```

## Ricerca dei residui upstream

Non eseguire sostituzioni globali cieche di:

```text
Jitsi Meet
jitsi-meet
jitsi-meet-electron
```

Ogni occorrenza deve essere classificata come:

1. riferimento funzionale da sostituire;
2. testo visibile da rebrandizzare;
3. commento da aggiornare;
4. nome tecnico upstream da conservare;
5. riferimento storico o attribuzione necessaria.

Esempi funzionali da sostituire:

```text
appName: 'Jitsi Meet'
defaultServerURL: 'https://meet.jit.si'
appProtocolPrefix: 'jitsi-meet'
org.jitsi.jitsi-meet
dist/jitsi-meet*
```

Esempi tecnici da conservare:

```text
@jitsi/electron-sdk
jitsi-meet-electron-utils
Jitsi Meet iframe External API
```

## Artefatti

Convenzioni attuali:

```text
macOS:  Barbagia-Live-${arch}.${ext}
Linux: barbagia-live-${arch}.${ext}
Windows: Barbagia-Live-${arch}.${ext}
```

Target previsti:

```text
macOS universal: DMG, ZIP
Windows: IA-32, x64, ARM64 — NSIS
GNU/Linux x64: AppImage, DEB
GNU/Linux ARM64: AppImage, DEB
```

Le path dichiarate nelle GitHub Actions devono corrispondere ai nomi realmente
generati da `electron-builder`.

Non dedurre i nomi degli artefatti Windows senza verificarli almeno una volta
su una build reale.

## Protocol handler

Il protocollo ufficiale è:

```text
barbagia-live://
```

Esempio:

```text
barbagia-live://nome-stanza
```

Il runtime ricava il prefisso da:

```text
config.appProtocolPrefix
```

Gli esempi presenti nei commenti devono usare `barbagia-live://`, anche quando
il comportamento non dipende direttamente dal testo del commento.

## Configurazione principale

File:

```text
app/features/config/index.ts
```

Valori correnti:

```text
aboutURL:
https://www.barbagiamusei.it/musei-in-diretta/

sourceURL:
https://github.com/CodeCornTech/barbagia-live-desktop

appName:
Barbagia Live

appProtocolPrefix:
barbagia-live

defaultServerURL:
https://live.barbagiamusei.it

feedbackURL:
https://github.com/CodeCornTech/barbagia-live-desktop/issues

privacyPolicyURL:
https://www.barbagiamusei.it/privacy-policy/

termsAndConditionsURL:
https://www.barbagiamusei.it/musei-in-diretta/?termsAndConditions
```

## Verifiche obbligatorie

Prima di ogni release:

```bash
npm run type-check
npm run lint
npm run build
```

Controllare inoltre:

* nome visualizzato dell’applicazione;
* icona del bundle;
* `CFBundleIdentifier` su macOS;
* protocol handler;
* apertura del dominio Barbagia Live;
* accesso a fotocamera e microfono;
* condivisione schermo;
* nomi degli artefatti;
* assenza di link utente verso release o servizi Jitsi ufficiali;
* permanenza delle attribuzioni e dei riferimenti tecnici upstream necessari.

## Versionamento

La versione iniziale del fork desktop è:

```text
2026.7.0
```

Il versionamento segue il progetto Barbagia Live e non deve essere sincronizzato
automaticamente con la numerazione delle release upstream Jitsi.

## Manutenzione del fork

Gli aggiornamenti upstream devono essere integrati preservando:

* identità Barbagia Live;
* dominio predefinito;
* protocollo personalizzato;
* asset approvati;
* URL legali;
* configurazione degli artefatti;
* note sulle differenze intenzionali.

Prima di applicare aggiornamenti corposi, creare sempre un backup o un branch
dedicato e controllare il diff dei file di configurazione e branding.

## Responsabilità progettuale

Il comportamento del fork è deciso e mantenuto da:

```text
CodeCorn Technology S.R.L.S.
```

Le scelte annotate in questo documento sono intenzionali finché non vengono
modificate esplicitamente da una successiva decisione progettuale.
