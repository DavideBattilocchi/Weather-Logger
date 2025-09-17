# 🌤 Weather Logger – Bash Script per Casablanca

![Bash](https://img.shields.io/badge/Language-Bash-green) ![Status](https://img.shields.io/badge/Status-Completed-blue)

---

## 📖 Descrizione
Questo progetto contiene uno **script Bash** che scarica le informazioni meteo della città di **Casablanca** usando [wttr.in](https://wttr.in) e registra:

- 🌡 La **temperatura corrente**  
- 🌞 La **temperatura prevista a mezzogiorno del giorno successivo**  
- 📅 La **data locale** secondo il fuso orario di Casablanca  

I dati vengono salvati in un file di log (`weather_city.log`) e aggiornati ogni volta che lo script viene eseguito.  
Lo script può essere eseguito automaticamente ogni giorno alle **12:00 ora di Casablanca** tramite **cron**.

---

## ⚙️ Funzionalità principali
- Scarico automatico delle previsioni meteo in formato testuale (bianco e nero)  
- Estrazione e stampa della temperatura corrente e della previsione di mezzogiorno  
- Salvataggio dei dati in un **file log** con separazione tramite tab  
- Gestione corretta della **directory dello script**, così i file vengono sempre salvati nella cartella del progetto  
- Supporto al **fuso orario di Casablanca**  
- Esecuzione automatica giornaliera alle 12:00 tramite **cron**

---

## 📝 Requisiti
- macOS o Linux  
- Bash shell  
- `curl` installato  
- Accesso a **cron** per esecuzione automatica (opzionale)

---
