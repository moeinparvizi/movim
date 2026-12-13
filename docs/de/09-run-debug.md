# Kapitel 9 – Projektausführung und Debugging

## Laufkonfigurationen – Läufer

| der Schlüssel | Arbeit |
|---|---|
| `<leader>rr` | Wählen Sie das NPM-Skript aus package.json aus (vollständige Liste mit Erklärung) |
| `<leader>rd` | Ausführung `dev` (Wenn nicht `start`/`serve`) – ein Schlüssel, Server hoch |
| `<leader>rf` | Aktuelle Datei ausführen (node/tsx/python/bash – erkennt basierend auf dem Dateityp) |
| `<leader>rs` | Stoppen Sie den Läufer |

Ausgabe in **Floating-Terminal** kommt `Esc` Zum Navigieren im Editor (das Terminal bleibt geöffnet).

## Terminals

| der Schlüssel | Arbeit |
|---|---|
| `Ctrl+/` | Floating-Terminal-Schalter |
| `<leader>th` / `<leader>tv` | Horizontales/vertikales Terminal |
| `<leader>ts` | Wechseln Sie zwischen den Terminals |

### Mehrfachanschlussfeld

mit `Space tt` oder bestellen `:TerminalPanel` Öffnen oder verbergen Sie das untere Bedienfeld. `Ctrl+/` Das Gleiche gilt auch für Terminals, die diese Kombination unterstützen. Klicken Sie in der oberen Leiste des Panels auf den Namen jedes Terminals. Ein Kreuz neben einem beliebigen Namen schließt das Terminal sofort und verarbeitet es. `+` Erstellt ein neues Terminal, `rename` Ändert den Namen des aktiven Terminals. `split` Es öffnet sich ein neues Terminal daneben und `hide` Blendet alle Panel-Fenster aus, ohne die Sitzungen zu stoppen. In jedem Abschnitt können Sie sich das gewünschte Meeting anzeigen lassen, indem Sie auf den Namen klicken. Jede Sitzung wird im aktuellen Arbeitsordner geöffnet und setzt die Arbeit fort, indem das Bedienfeld ausgeblendet wird.

| der Schlüssel | Arbeit |
|---|---|
| `Space t+` | Bau eines neuen Terminals |
| `Space t]` / `Space t[` | Nächstes / vorheriges Terminal |
| `Space tx` | Schließen Sie das aktive Terminal und stoppen Sie dessen Verarbeitung |
| `Space tr` | Ändern Sie den Namen des aktiven Terminals |
| `Space t\|` | Öffnen Sie ein neues Terminal in der Seitenleiste |
| `Alt+n` | Bau eines neuen Terminals innerhalb des Panels |
| `Alt+]` / `Alt+[` | Wechseln Sie zwischen den Registerkarten innerhalb des Panels |

Um Verknüpfungen zu verwenden `Space` Zuerst mit `Ctrl+\` Und dann `Ctrl+n` Verlassen Sie den Terminal-Eingabemodus. Die Unterstützung für Alt-Tastenkombinationen variiert je nach Terminalprogramm; Schaltflächen und Verknüpfungen in der Bedienfeldleiste `Space` sind Alternativen.

Jedes Projekt verfügt über ein eigenes Terminal.

## Debugger (DAP) – wie Webstorm

| der Schlüssel | Arbeit |
|---|---|
| `<leader>db` | Haltepunkt auf der Linie (roter Kreis) |
| `<leader>dB` | Bedingter Haltepunkt |
| `F5` | Debuggen/Fortfahren starten |
| `F10` | step over |
| `F11` | step into |
| `S-F11` | step out |
| `<leader>dx` | Hören Sie mit dem Debuggen auf |
| `<leader>du` | Debug-Panels (Variablen/Überwachen/Stack) |
| `<leader>de` | Werten Sie den Ausdruck unter dem Cursor aus (in visueller Darstellung: Auswahl). |
| `<leader>dr` | REPL |

Beim Debuggen werden automatisch Bedienfelder geöffnet: Variablen, Stapelrahmen, Haltepunkte und Vorschau.

### Bereite Szenarien (Node/TS/Next/Express/Nest)

danach `F5` Sie haben diese Möglichkeiten:

1. **Launch current file** - Öffnen Sie die Datei mit inspect
2. **Attach to :9229** — Herstellen einer Verbindung mit dem zu debuggenden Server (z. B `npm run dev` das mit `--inspect` Oben – Weiter/Nest dito)
3. **npm run dev (debug)** – selbst Entwickler mit `--inspect-brk` erhöht

> Für React im Browser: Dev-Server mit `<leader>rd` Rufen Sie es auf und hängen Sie es dann an den Knotenprozess an oder fügen Sie Chrome Debug separat hinzu (Kapitel 15).

## Tests

Der schnellste Weg vorerst: `<leader>rr` → Auswahl `test`. (In zukünftigen Versionen von neotest hinzugefügt – Kapitel 15)

Weiter: [Kapitel 10 – Thema und Aussehen](10-themes.md)
