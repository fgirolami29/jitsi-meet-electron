<div align="center">

<img
  src="app/images/logo.svg"
  alt="Barbagia Live"
  width="420"
/>

# Barbagia Live Desktop

Applicazione desktop ufficiale per i collegamenti audiovisivi in tempo reale
della rete **Barbagia Musei**.

[![Barbagia Musei](https://img.shields.io/badge/Barbagia-Musei-02797E?style=for-the-badge)](https://www.barbagiamusei.it/)
[![CodeCorn Technology](https://img.shields.io/badge/Developed%20by-CodeCorn%20Technology-F2AE5E?style=for-the-badge&labelColor=111111)](https://codecorn.it/)
[![Electron](https://img.shields.io/badge/Electron-Desktop-47848F?style=for-the-badge&logo=electron&logoColor=white)](https://www.electronjs.org/)
[![License](https://img.shields.io/badge/License-Apache--2.0-blue?style=for-the-badge)](LICENSE)

</div>

## Panoramica

**Barbagia Live Desktop** è il client desktop dedicato al sistema
**Musei in diretta** di Barbagia Musei.

L’applicazione utilizza l’infrastruttura:

```text
https://live.barbagiamusei.it
```

e fornisce un ambiente desktop dedicato per:

* collegamenti audio e video tra musei;
* accesso a fotocamera e microfono;
* condivisione dello schermo e dell’audio di sistema;
* apertura diretta delle stanze tramite deep link;
* distribuzione nativa per macOS, Windows e GNU/Linux.

## Deep link

Il protocollo personalizzato dell’applicazione è:

```text
barbagia-live://
```

Esempio:

```text
barbagia-live://nome-stanza
```

## Piattaforme

La configurazione di build produce pacchetti per:

| Sistema   | Architetture      | Formati       |
| --------- | ----------------- | ------------- |
| macOS     | Universal         | DMG, ZIP      |
| Windows   | IA-32, x64, ARM64 | NSIS          |
| GNU/Linux | x64, ARM64        | AppImage, DEB |

## Requisiti di sviluppo

```text
Node.js >= 24
npm
```

Verifica dell’ambiente:

```bash
node --version
npm --version
```

## Installazione

```bash
npm install
```

La fase `postinstall` applica automaticamente le patch gestite tramite
`patch-package`.

## Avvio in sviluppo

```bash
npm start
```

## Controlli

```bash
npm run lint
npm run type-check
npm run build
```

Correzione automatica dei problemi ESLint supportati:

```bash
npm run lint-fix
```

## Distribuzione

```bash
npm run dist
```

Gli artefatti vengono generati nella directory:

```text
dist/
```

## Configurazione applicativa

La configurazione principale si trova in:

```text
app/features/config/index.ts
```

Valori fondamentali:

```text
Nome applicazione: Barbagia Live
Server predefinito: https://live.barbagiamusei.it
Protocollo: barbagia-live://
Application ID: it.barbagiamusei.live
```

## Asset del marchio

```text
app/images/logo.svg
resources/icon.png
resources/icon.icns
resources/icons/512x512.png
```

Gli asset sono condivisi con l’identità Barbagia Live utilizzata nelle
applicazioni web e mobile.

## Struttura essenziale

```text
.
├── app/
│   ├── features/
│   └── images/
├── resources/
├── main.ts
├── esbuild.js
├── package.json
└── README.md
```

## Privacy e condizioni

* [Privacy Policy](https://www.barbagiamusei.it/privacy-policy/)
* [Musei in diretta](https://www.barbagiamusei.it/musei-in-diretta/)

## Tecnologia upstream

Barbagia Live Desktop è sviluppata a partire dal progetto open source
[Jitsi Meet Electron](https://github.com/jitsi/jitsi-meet-electron).

Le componenti e le API Jitsi mantengono i rispettivi nomi tecnici upstream.

## Sviluppo

Progetto sviluppato e mantenuto da:

**CodeCorn Technology S.R.L.S.**

* Sito: [codecorn.it](https://codecorn.it/)
* GitHub: [CodeCornTech](https://github.com/CodeCornTech)
* Repository: [barbagia-live-desktop](https://github.com/CodeCornTech/barbagia-live-desktop)

## Licenza

Il progetto mantiene la licenza Apache 2.0 del software upstream.

Consultare il file [`LICENSE`](LICENSE) per il testo completo.
