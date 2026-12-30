# Ellinika

Native iPhone-App (SwiftUI, iOS 17+) zum Neugriechisch-Lernen für Deutschsprachige.

- **Vokabeln:** rund 2150 Wörter und Wendungen in 23 Kategorien: Grundwortschatz für den Urlaub (Begrüßung, Gespräch, Essen & Trinken, Reisen, Unterkunft, Einkaufen, Gesundheit & Notfall …) und Aufbauwortschatz (Haus & Haushalt, Freizeit & Sport, Tiere & Pflanzen, Kultur & Religion, Gefühle & Charakter, Technik & Medien …). Karteikarten mit Leitner-System, Quiz (GR→DE, DE→GR, Buchstaben), Lückentext zum Eintippen (zählt fürs Leitner-Fach, fehlende Akzente gelten als fast richtig), durchsuchbare Wortliste
- **Grammatik:** 6 Lektionen mit Erklärungen, Tabellen und Übungen
- **Lesen:** 10 Lesetexte (A1–B1) mit je 5 Verständnisfragen als Quiz, Vorlesen und einblendbarer Übersetzung. Angemeldet schreibt die KI auf Knopfdruck neue Texte mit Fragen passend zu Niveau und Thema
- **Gespräche:** 4 Übungsdialoge (offline) und freies Gespräch mit einer KI-Gesprächspartnerin: wahlweise ChatGPT (OpenAI) oder Claude (Anthropic), mit Anmeldeseite beim ersten Start und eigenem API-Schlüssel
- **Alphabet:** alle 24 Buchstaben mit Aussprache und Buchstabenkombinationen

Öffnen mit Xcode: `Ellinika.xcodeproj`, Schema „Ellinika“.

## Web-App (ohne Xcode)

`web/index.html` ist die komplette App als eine einzige HTML-Datei: Vokabeln (Karten, Quiz, Lückentext, Wortliste), Grammatik, Lesen mit Verständnisfragen, Übungsdialoge und Alphabet. Sie läuft offline und speichert den Fortschritt im Browser.
In Claude geöffnet läuft Eleni (freies Gespräch, neue Lesetexte) über Claude ohne Schlüssel, und der Fortschritt wird mit dem Konto abgeglichen.
Selbst gehostet läuft sie als eigenständige App im Vollbild und offline. Der Ordner `docs/` ist für GitHub Pages vorbereitet (Settings → Pages → Branch wählen, Ordner `/docs`). Dort kann unter Gespräche → Einstellungen ein OpenAI-Schlüssel hinterlegt werden.

Ohne Schlüssel: „Mit ChatGPT üben“ (Gespräche) und „Neuer Text in ChatGPT“ (Lesen) öffnen ChatGPT mit fertigem Auftrag und laufen über das eigene ChatGPT-Konto. Mit einem eigenen GPT „Eleni“ geht es noch bequemer, Anleitung in `web/ELENI-GPT.md`.

Die Inhalte kommen aus den Swift-Dateien. Nach Änderungen dort neu bauen: `python3 web/build.py` (bearbeitet wird `web/app.html`, nicht `index.html`).
