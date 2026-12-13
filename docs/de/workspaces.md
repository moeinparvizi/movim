# Projekte, Arbeitsbereich speichern und Änderungen wiederherstellen

Beim vertikalen Scrollen ändert das Überqueren kurzer Linien nicht die horizontale Position des Fensters.

movim verwaltet für jeden Projektordner einen separaten Arbeitsbereich. Geöffnete Dateien, nicht gespeicherter Text benannter und unbenannter Dateien, Editor-Registerkarten, Fensteraufteilungen, Größen, Cursorposition und Dateiansicht werden wiederhergestellt. Durch das Speichern des Arbeitsbereichs wird die ursprüngliche Projektdatei nicht überschrieben; Um Änderungen weiterhin in die Hauptdatei zu schreiben `:w` schlagen

## Zurück zum Projekt

Scrollen Sie durch den Text horizontal, indem Sie die Umschalttaste gedrückt halten und das Mausrad drehen. Auf Terminals, die diese Kombination an den Editor senden, wird der Text durch Scrollen nach unten nach rechts und durch Scrollen nach oben nach links gescrollt. Beim Scrollen hat jedes Fenster seine eigene unabhängige Position. Der rechte Zeiger zeigt die vertikale Position an und der untere Zeiger zeigt die horizontale Position an, wenn mehr Inhalt vorhanden ist.

Bei der Rückkehr wird der geschlossene Terminalraum an den Editor zurückgegeben. In der bearbeitbaren Vorschau von Grep und Find Files, mit `Esc` Kehren Sie zur Suche im Normalmodus zurück oder klicken Sie auf das Hauptfenster des Editors, um die Suche zu schließen.

| Befehl oder Schlüssel | Arbeit |
|---|---|
| `:Workspaces` oder `Space qp` | Wählen Sie das vorherige Projekt aus und öffnen Sie seinen Arbeitsbereich |
| `:WorkspaceOpen` | Wählen Sie den Projektordner aus; Sie können den Pfad auch nach dem Befehl schreiben |
| `:WorkspaceLast` oder `Space ql` | Öffnen Sie den zuletzt registrierten Arbeitsbereich |
| `Space qs` | Erfassen des aktuellen Status und erneutes Laden des Arbeitsbereichs desselben Projekts |
| `:WorkspaceSave` oder `Space qS` | Sofortige Aufzeichnung von Arbeitsbereichen und Entwürfen |
| `:WorkspaceQuit` oder `Space qq` | Speichern Sie den Arbeitsbereich und beenden Sie ihn, ohne nicht gespeicherten Text zu verwerfen |
| `Space qd` | Stoppen Sie das automatische Speichern bis zum Ende dieser Programmausführung |

Die normale Ausführung des Programms gibt nur den Status des Ordners zurück, in dem das Programm geöffnet wurde; Das letzte Projekt wird nicht mehr automatisch geöffnet. Ausführung `movim مسیر-پوشه` oder `movim .` Wählt den angegebenen Ordner aus. Um zu einem anderen Projekt zurückzukehren `Space qp` oder `Space ql` hit Wenn Sie dem Programm eine bestimmte Datei zuweisen, wird diese durch die automatische Wiederherstellung nicht ersetzt. Auch das Ausführen des Installationsprogramms oder das Headless-Testen überschreibt den interaktiven Arbeitsbereich nicht. Ändern Sie den globalen Pfad mit `:cd` öffnet außerdem den Arbeitsbereich des neuen Ordners; Der lokale Pfad des Fensters mit `:lcd` Es ist unabhängig.

Vor dem Wechsel zwischen Projekten werden Entwürfe des aktuellen Projekts gespeichert. Bei der ersten Verwendung werden auch Projekte und geöffnete Dateien alter Persistenzsitzungen zur Liste hinzugefügt; Nicht gespeicherter Text, der in der alten Version nie gespeichert wurde, kann nicht wiederhergestellt werden. Bei der Migration werden alte Dateien nicht geändert und das Skript wird nicht ausgeführt. Das alte Layout wird nach dem ersten Speichern im neuen Format gespeichert.

## Suchen und Größe von Fenstern

Find Files und Grep behalten jeweils ihre letzte Anweisung, Suchordner und Ausschlüsse für dasselbe Projekt, auch nachdem das Programm vollständig geschlossen wurde. mit `Ctrl+D` Öffnen Sie die Ordnerliste: `Add folder…` Fügt Ordner hinzu, `Remove` Löscht den ausgewählten Ordner und `Apply folders` Wendet die Liste an. Sie können mehrere Ordner gleichzeitig auswählen, auch außerhalb des Projekts. Um die Suche auf Unterordner zu beschränken, entfernen Sie den übergeordneten Ordner aus der Liste. `Ctrl+X` Ändert Löschmuster. Beim Abbrechen des Formulars bleiben die vorherige Einstellung und der vorherige Ausdruck erhalten. Wenn Sie die Ausschlussanweisung löschen und das Fenster schließen, wird der neue leere Wert aufgezeichnet. Die Find-Anweisung in der Datei und ihr Ersetzungstext bleiben ebenfalls erhalten.

Die Liste der hinzugefügten Pfade wird oben im Fenster „Dateien und Grep suchen“ angezeigt und aktualisiert, wenn die Ordneränderungen übernommen werden. Wenn die Anzahl der Pfade den verfügbaren Platz übersteigt, ist die Anzahl der verbleibenden Pfade bekannt; mit `Ctrl+D` Sehen Sie sich die vollständige Liste an und bearbeiten Sie sie.

Um das ausgewählte Ergebnis zu bearbeiten, klicken Sie auf den Vorschautext oder `Ctrl+E` Wenn Sie auf klicken, wird die Originaldatei im selben Bereich geöffnet. Wenn Sie darauf klicken, wird der Cursor auf die ausgewählte Zeile gesetzt. Wie ein normaler Editor mit `i` Wechseln Sie in den Schreibmodus und mit `Ctrl+S` oder `:w` sparen `Ctrl+E` Sie gelangen zurück zur Suche. Nicht gespeicherte Änderungen gehen beim Schließen der Suche nicht verloren und verbleiben im Dateipuffer. In kleinen Fenstern ohne Vorschau wird die Bearbeitung in einem schwebenden Fenster geöffnet.

Wählen Sie den Text im visuellen Modus aus und `Space fg` Klicken Sie, um im Projekt nach demselben Text zu suchen. Eine einzeilige Auswahl wird als einfacher Text durchsucht; Zeichen wie `.` und `[` Sie verstehen die Bedeutung von Regex nicht. Die mehrzeilige Auswahl wird mit Newline maskiert und die mehrzeilige Suche wird gesendet. `Space fg` Im Normalmodus wird die letzte Suche des Projekts zurückgegeben.

Gruppieren Sie ihn, indem Sie den Text auswählen und die Leertaste drücken **Find / search** Im Schlüsselführer zu sehen: `Space f/` Suchen Sie nach dieser Datei. `Space ff` Suche nach Dateinamen und `Space fg` Sie öffnen die Projekttextsuche mit der gleichen Auswahl. Die mehrzeilige Auswahl wird in „Dateien suchen“ durch ein Leerzeichen und in „Innerhalb der Datei suchen“ durch ein Leerzeichen getrennt `\n` wird angezeigt.

Standardmäßig neue Suche `*.mrt, *.ttf, *.wff2, *.wff, *.woff2, *.woff, *.eot` löscht Muster `wff/wff2` Zusätzlich zu gebräuchlichen Suffixen `woff/woff2` werden unterstützt. Der vorherige benutzerdefinierte Ausschluss bleibt erhalten; Standardwerte werden nicht erneut hinzugefügt, wenn Sie die Liste absichtlich leeren. Interner Ordner `.movim` wird ebenfalls aus der Suche entfernt.

Die Breite des Neo-Baums und die Höhe des Abschlusspanels bleiben beim erneuten Öffnen erhalten. Die Größe der geteilten Dateien wird ebenfalls im Arbeitsbereich gespeichert und ist auf die Größe der verfügbaren Seite beschränkt. Zum gezielten Ausrichten von Fenstern `Space w=` Wenn Sie auf „Erstellen eines neuen Terminals“ klicken, wird in der Dateileiste kein zusätzlicher leerer Puffer mehr erstellt. Verarbeitung und Terminalausgabe werden nach vollständigem Beenden des Programms nicht wieder aufgenommen; Die Höhe des Panels bleibt erhalten.

Die Breite des Explorers wird nach Abschluss des ersten Renderings angewendet und passt die Größe für lange Namen nicht automatisch an. Die geöffneten Ordner des Baums werden auch in den Einstellungen dieses Projekts registriert. Durch das Verstecken der Anschlussplatte bleibt diese locker; Durch einen echten Abschluss wird diese freie Nummer nutzbar. Wenn Sie also das Terminal schließen und neu erstellen, wird nur dessen Name angezeigt `1` ist

Bei der gleichen Programmausführung verfügt jedes Projekt über eigene Terminals. Wenn Sie zu einem anderen Projekt wechseln, wird das vorherige Bedienfeld ausgeblendet und das neue Shell-Projektfeld geöffnet. Zurück zum ersten Projekt: Das Terminal, auf dem es ausgeführt wird, ist wieder verfügbar.

## Registrierungsort und Fehlerverhalten

Durch das Öffnen eines beliebigen Projekts wird das `.movim/settings.json` Es wird im selben Ordner erstellt. Hier werden Registerkarten, Entwürfe, Suchen und Ausschließen, Explorer-Filter und geöffnete Ordner sowie Größen aufgezeichnet. Der Pfad der Dateien innerhalb des Projekts ist relativ, sodass dieselben Dateien durch Verschieben des Ordners wiederhergestellt werden können; Außerhalb des Projekts geöffnete Dateien behalten ihren absoluten Pfad. Dieser Ordner enthält den Text der Entwürfe; `.movim/` zu `.gitignore` Projekt hinzufügen. Die Datei wird als JSON gelesen und der Code wird nicht ausgeführt.

Die Liste der letzten Projekte ist noch da `stdpath('state')/movim-workspaces/index.json` ist Der zentrale Zustand früherer Versionen wird beim Öffnen jedes Projekts in seine lokale Datei übertragen; Die alte Version verbleibt zur Wiederherstellung. Wenn die lokale Datei beschädigt ist, wird sie nicht durch die alte Version ersetzt. Wenn der Ordner nicht beschreibbar ist, wird ein Protokollierungsfehler angezeigt und der sichere Ausstieg umgeht den fehlgeschlagenen Speichervorgang nicht.

Nach etwa einer zweiten Pause in den Änderungen ist der Prüfpunkt registriert; Die Registrierung erfolgt auch beim Verlassen und Verlassen des Fokus. Unveränderter Puffertext wird nicht erneut gelesen und derselbe Status wird nicht erneut auf die Festplatte geschrieben. Die Registrierung erfolgt mit temporärer Datei und atomarem Ersatz. Ein plötzliches Herunterfahren oder ein erzwungener Stopp der Verarbeitung kann die letzten Änderungen nach dem Checkpoint zerstören.

Während der Wiederherstellung werden saubere Dateien, die in keinem Fenster sichtbar sind, nur in der Pufferliste aufgezeichnet und erst geladen, wenn sie ausgewählt werden. Daher werden der Sprachserver und die Erweiterungen jeder Datei nicht ohne Grund für alle Projektdateien ausgeführt. Sichtbare Dateien und Entwürfe werden von Anfang an vorbereitet.

Wenn die Datei auf der Festplatte außerhalb des Programms geändert wurde, wird der vorherige Entwurf im namenlosen geänderten Puffer wiederhergestellt und der ursprüngliche Dateiname wird in der Meldung angezeigt; Keiner der Stifte überschreibt den anderen. Eine beschädigte oder ungültige Layoutstatusdatei wird zurückgewiesen, bevor die aktuellen Dateien geschlossen werden, sodass die beschädigte Datei zur Überprüfung übrig bleibt. Wenn die Registrierung fehlschlägt, `WorkspaceQuit` Das Programm wird dadurch nicht beendet.
