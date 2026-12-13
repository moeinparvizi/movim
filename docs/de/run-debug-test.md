# Ein praktischer Leitfaden zur Implementierung, zum Testen und zum Debuggen

Führen Sie movim aus dem Projektordner oder Projektpfad aus aus `movim` Und in Windows zu `start-webstorm.cmd` Wenn Sie das Projekt selbst öffnen, werden keine Skripte ausgeführt.

## Skripte und Ausgabe

mit `Space rr` Ein Skript von `package.json` wählen `Space rd` Führt das Dev-, Start- oder Serve-Skript aus und `Space rs` Es stoppt es. Der Läufer wählt basierend auf der Sperrdatei den Paketmanager pnpm, Yarn, Bun oder NPM aus. Die Ausgabe im Terminal bleibt derselbe Prozess und wird nicht automatisch in Quickfix konvertiert.

mit `Space th` Öffnen Sie ein anderes Terminal. Um den Terminalmodus zu verlassen, `Ctrl+\` Und dann `Ctrl+N` schlagen [Aufgabenbereich](17-tasks.md) Es ist auch für Aufgabendateien und beliebige Befehle verfügbar.

## Testen mit Jest und Vitest

Das Testframework muss im Projekt installiert sein. Installieren Sie außerdem die entsprechenden Parser:

```vim
:TSInstall javascript typescript tsx
```

| Verknüpfung | Arbeit |
|---|---|
| `Space tn` | Führen Sie den Test nahe am Cursor aus |
| `Space tf` | Führen Sie Tests für die aktuelle Datei durch |
| `Space tT` | Führen Sie Tests des aktuellen Arbeitsordners durch |
| `Space tS` | Zeigen Sie den Ergebnisbereich an |
| `Space to` | Testausgabe anzeigen |
| `Space tq` | Stoppen Sie die Ausführung |

Wählen Sie den nächstgelegenen Adapter `package.json` ist erledigt. Wenn beide Frameworks im selben Paket definiert sind, wird Vitest ausgewählt. Definieren Sie in Monorepo die Testabhängigkeit in dem Paket, in dem sich die Tests befinden, oder legen Sie die Adapter-Root-Logik fest. Das Finden parametrischer Tests hängt von der Adapterunterstützung ab.

## Debug-Knoten

Knoten und Werkzeuge `js-debug-adapter` Mason muss installiert sein. `Space db` ändert den Haltepunkt und `Space dB` Legt einen bedingten Haltepunkt fest. `F9` fährt fort, `F8` geht zur nächsten Zeile, `F7` betritt die Funktion und `Shift+F8` Beendet die Funktion. Alternativen `F5`، `F10`، `F11` und `Shift+F11` sind

`Space du` Öffnet die Schnittstellenvariablen watch und stack; `Space de` wertet einen Ausdruck aus und `Space dx` Beendet die Debug-Sitzung.

Für ausführbares JavaScript: **Launch current file** Wählen Sie Um eine Verbindung zum aktiven Prozess herzustellen, führen Sie ihn zunächst aus:

```sh
node --inspect=9229 app.js
```

dann **Attach to :9229** Wählen Sie Für TypeScript ist eine geeignete Laufzeit oder kompiliertes JavaScript mit einer Quellzuordnung erforderlich. Die direkte Ausführung aller TS-Dateien ist nicht garantiert.

## Browser-Debugger

Führen Sie den Entwicklungsserver selbst aus. **Launch Chrome** Wählen Sie die Projekt-URL aus und geben Sie sie ein. Chrome und Projektquellkarten sind erforderlich. Die Chrome-Ausführung, die Genauigkeit der Quellkarte und das interaktive Surfen im Browser wurden in dieser Umgebung nicht überprüft. Das Verhalten von Haltepunkt, Variablen und Konsole hängt vom Programm und der Laufzeit ab; Verwenden Sie die DAP-Schnittstelle, um die Sitzung zu überprüfen.

Für grundlegende Schritte [Kapitel „Ausführen und Debuggen“.](09-run-debug.md) Und bei Werkzeugproblemen [Fehlerbehebung](16-troubleshooting.md) siehe
