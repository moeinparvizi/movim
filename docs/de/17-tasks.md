# Projektaufgabenbereich

Sie können mit der Eingabe fortfahren, indem Sie in das Terminalfeld klicken. Um zum angrenzenden Fenster zu gelangen, `Ctrl+W` Und dann eine der Pfeiltasten bzw `h`، `j`، `k`، `l` Klicken Sie auf die Site-Suche, um auch die Kapitel der ausgewählten Sprache anzuzeigen.

Das Panel mit dem Namen des Projekts und einer kurzen Anleitung zu den Tasten öffnet sich und die erste Aufgabe steht zur Auswahl bereit. Ausführungsstatus, Erfolg und Fehler haben unterschiedliche Farben. mit `/` Öffnen Sie ein Popup in der Mitte des Bildschirms, suchen Sie nach dem Aufgabennamen und mit `Enter` laufen; `Esc` Es wird ohne Ausführung geschlossen.

Die Aufgabenausgabe wird in einem separaten Terminalfenster geöffnet und der Puffer ist leer `[No Name]` Fügt der Liste der geöffneten Dateien nicht hinzu. Beim erneuten Öffnen der Ausgabe der laufenden Aufgabe wird dasselbe Terminal angezeigt.

Öffnen Sie das Projekt und `Space`, dann `r` und `t` schlagen oder bestellen `:Tasks` Rufen Sie den unteren Bereich der Aufgabenseite auf `.vscode/tasks.json` und Skripte `package.json` zeigt: Nach der Ausführung befindet sich die Liste auf der rechten Seite und die Terminalausgabe auf der linken Seite dieses Bedienfelds. Zur Ausführung mit dem Aufgabennamen `Enter` Tippen oder doppelklicken Sie darauf. Jede Aufgabe verfügt über ein eigenes Terminal und Sie können mehrere Aufgaben gleichzeitig ausführen.

| Schlüssel auf dem Panel | Arbeit |
|---|---|
| `Enter` | Ausführung der ausgewählten Aufgabe; Wenn es ausgeführt wird, wird die Ausgabe angezeigt |
| `o` | Zeigt die Ausgabe der ausgewählten Aufgabe erneut an |
| `x` | Stoppen Sie die ausgewählte Aufgabe |
| `r` | Dateien erneut lesen |
| `e` | Öffnen oder erstellen `.vscode/tasks.json` |
| `c` | Führen Sie einen beliebigen Befehl im Projektordner aus |
| `q` | Menü und Ausgabe ausblenden, ohne Aufgaben anzuhalten; Um die Ausgabe erneut anzuzeigen `o` schlagen |

Um aus dem Eingabemodus im Terminal zurückzukehren `Ctrl+\` Und dann `Ctrl+n` hit Der Ausführungsstatus jeder Aufgabe wird neben ihrem Namen angezeigt. Nach dem Speichern `tasks.json` oder `package.json` Das Panel wird aktualisiert.

Um einen Befehl zu definieren, drücken Sie die Taste `e` Klicken Sie auf und speichern Sie die Datei. Beispiel:

```jsonc
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "Run development server",
      "type": "shell",
      "command": "npm run dev",
      "options": { "cwd": "${workspaceFolder}" }
    }
  ]
}
```

Aufgaben `shell`، `process` und `npm`, String-Argumente, Arbeitsverzeichnis, Umgebungsvariablen, individuelle Einstellungen `windows`، `osx` und `linux`, Kommentar und JSONC-Komma werden unterstützt. Variablen `${workspaceFolder}`، `${workspaceFolderBasename}`، `${file}`، `${fileDirname}`، `${fileBasename}` und `${env:NAME}` kann verwendet werden. Die aktuelle Datei ist die Datei, die beim Öffnen des Panels aktiv war.

NPM-Skripte gemäß `packageManager` oder Projektsperrdatei, die mit npm, pnpm, Yarn oder Bun ausgeführt wird; Das ausgewählte Tool muss installiert und im PATH sein. Nicht alle VS-Code-Funktionen sind implementiert: Aufgaben haben `dependsOn`Benutzerdefinierte Haut `options.shell`, interaktive Eingaben und Plug-in-Typen werden nicht ausgeführt und es wird ein Fehler für sie angezeigt; Problem-Matcher- und Präsentationseinstellungen werden ebenfalls nicht angewendet.
## Dienste und Datenbank

mit `:Services` oder `Space r S` Siehe Projektdienste neben VS Code-Aufgaben und package.json-Skripts. Enter führt den Dienst aus. `o` zeigt die Ausgabe, `x` stoppt und `e` Einstellungen in `.movim/services.json` öffnet sich. Durch das Schließen des Panels wird der Dienst nicht beendet.

mit `:Database` oder `Space r D` Öffnen Sie die Liste der Verbindungen. Zunächst einmal: `a` , wählen Sie SQLite aus und bestätigen Sie den Dateinamen und den Pfad. Der relative Pfad wird aus dem Projektordner berechnet. SQLite verwendet Node.js Version 22.23.5 oder höher mit dem Modul node:sqlite.

auf einer Verbindung, `s` Stellt Datenbanktabellen oder -objekte dar. Die Eingabetaste öffnet den Abfrageeditor. Zum Beispiel `SELECT 42 AS answer;` Schreiben und führen Sie im Normalmodus mit F5 oder Strg+Eingabe aus. mit `q` Schließen Sie das Ergebnis. Jede Aufführung ist eine unabhängige Sitzung; SQLite akzeptiert einen Befehl pro Ausführung.

Für PostgreSQL, MySQL, MariaDB, SQL Server, MongoDB, Redis und ODBC muss sich der entsprechende Client im PATH befinden. ODBC erfordert isql und einen DSN. Richten Sie die nicht interaktive Authentifizierung auf dem Client ein. Verbindungen in `.movim/databases.json` werden gespeichert; mit `e` Bearbeiten und mit `r` noch einmal lesen

Wählen Sie für andere Engines „Benutzerdefiniert“ aus. Das erste Mitglied des Arrays ist der Programmpfad und die restlichen Argumente; Zum Beispiel `["sqlite3","local.db"]`. Der Client oder die Middleware muss den Befehl von der Standardeingabe lesen und das Ergebnis ausdrucken. zu aktivieren `s` In diesem Beispiel das Feld `"schema": ".tables"` Zur Verbindung hinzufügen.
Um das dedizierte Terminal zu starten, öffnen Sie Movim über das Anwendungsmenü. mit `Ctrl+Shift+T` Es öffnet sich ein neuer Tab. Farsi-Schriftart und Rechts-nach-Links-Anzeige sind voreingestellt. mit `:MovimOpacity 80` Halbtransparenter Hintergrund mit `:MovimOpacity 100` Es wird undurchsichtig. Dieser Wert in `~/.movim/terminal-opacity` Für alle Registerkarten gespeichert. `movim .` Es wird weiterhin im aktuellen Terminal ausgeführt. Installieren Sie unter Nicht-x86_64-Linux zunächst das native WezTerm des Systems.
