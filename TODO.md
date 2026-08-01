#!/usr/bin/env cc-md

# TODO — Barbagia Live Desktop

## Stato attuale

- [x] Fork iniziale completato.
- [x] Rebranding package, App ID, protocollo e asset.
- [x] Build macOS Universal verificata.
- [x] Build Windows x64 (NSIS) verificata.
- [x] Installazione e avvio Windows verificati.
- [x] DMG macOS verificato.

---

## Da completare

### Welcome page

- [ ] Eliminare i riferimenti utente a "Jitsi".
- [ ] Ripensare completamente la schermata iniziale.
- [ ] Decisione da prendere **prima** sul client React Native Android, così da mantenere la stessa UX tra desktop e mobile.

---

### Launcher

- [ ] Valutare eventuale bypass completo della welcome page.
- [ ] Valutare apertura diretta tramite protocol handler (`barbagia-live://`).
- [ ] Valutare provisioning automatico dispositivo ↔ backend.

---

### Distribuzione

- [ ] Script `npm run dist:mac`.
- [ ] Script `npm run dist:win`.
- [ ] Script `npm run dist:linux`.
- [ ] Verifica futura della notarizzazione macOS.
- [ ] Valutare firma Authenticode Windows solo prima della distribuzione pubblica.

---

### QA

- [ ] Verifica protocol handler.
- [ ] Verifica aggiornamenti (`electron-updater`).
- [ ] Verifica camera, microfono e screen sharing.
- [ ] Test con server definitivo `live.barbagiamusei.it`.

---

## Decisioni progettuali

- Il parametro

  `?termsAndConditions`

  è intenzionale e rappresenta un **flag query parameter**.

- Gli asset desktop derivano dagli stessi asset approvati per Web e React Native.

- I nomi tecnici delle librerie upstream Jitsi vengono mantenuti quando identificano componenti software reali.

- Prima di modificare la UX desktop va definita la UX definitiva del client Android, così da evitare divergenze tra le piattaforme.