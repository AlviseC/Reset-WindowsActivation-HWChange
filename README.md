# 🔑 Windows License Reset & Activation Tool
**Utility professionale per il ripristino dei componenti di licenza e la riattivazione di Windows.**

Questo script è progettato per risolvere i problemi comuni legati all'attivazione di Windows, come errori di sincronizzazione, file di licenza corrotti o la necessità di cambiare Product Key in modo rapido. È una risorsa ufficiale della community di [angolodiwindows.com](https://www.angolodiwindows.com).

---

## 🚀 Funzionalità principali

### 1. Reset delle Chiavi di Registro
* Rimuove le chiavi di attivazione correnti dal registro di sistema (`slmgr /cpky`).
* Pulisce le informazioni del server KMS (`slmgr /ckms`).

### 2. Ripristino del database Licenze
* Arresta il servizio **Software Protection** (`sppsvc`).
* Effettua il backup e il reset del file `tokens.dat`, il database che memorizza lo stato della licenza (spesso causa di errori se corrotto).
* Reinstalla i file di licenza di sistema (`slmgr /rilc`).

### 3. Attivazione Interattiva
* Richiede all'utente l'inserimento di una nuova **Product Key**.
* Applica la chiave tramite l'utilità di sistema `changepk.exe`.

---

## 💻 Istruzioni per l'uso

1. **Download:** Scarica il file `activation_reset.bat`.
2. **Esecuzione:** Fai doppio clic sul file. Lo script richiederà automaticamente i **privilegi di Amministratore**.
3. **Inserimento Key:** Quando richiesto, incolla o digita la tua Product Key nel formato `XXXXX-XXXXX-XXXXX-XXXXX-XXXXX`.
4. **Verifica:** Al termine, controlla lo stato dell'attivazione in *Impostazioni > Sistema > Attivazione*.

---

## ⚠️ Disclaimer importante

> [!IMPORTANT]
> **Questo script NON è uno strumento di crack o pirateria.** È un'utility di manutenzione che serve a gestire licenze legittime. Per funzionare correttamente, **devi possedere una Product Key valida**. L'uso improprio di questo strumento è sotto la responsabilità dell'utente.

---

## 🤝 Supporto e Contatti

* **Community:** Unisciti al nostro subreddit per consigli e assistenza - https://www.reddit.com/r/AngolodiWindowsITA/
* **Segnalazioni:** Se riscontri bug nel codice, apri una *Issue* qui su GitHub.

---

## 📄 Licenza
Rilasciato sotto licenza MIT. Libero per uso personale e professionale.
