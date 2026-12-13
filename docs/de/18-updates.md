# Film aktualisieren

Nach dem Anwenden des Updates wird gleichzeitig die neue Startdatei ausgeführt. Die im Setup hinzugefügten Funktionen werden auch durch das Öffnen des Programms aktiviert. Auf einer langsamen Festplatte kommt es bei Schreibvorgängen nicht zu einer Zeitüberschreitung.

Sogar persönliche temporäre Dateien werden neben der Konfiguration gespeichert; Das Update erstellt eine eigene temporäre Datei mit einem eindeutigen Namen. Wenn die Wiederherstellungsdaten beschädigt sind, wird der Austausch abgebrochen und die Sicherung zur Überprüfung zurückgelassen.

Unter Windows werden unveränderte Dateien (einschließlich der verwendeten Parser) nicht überschrieben. Wenn der Parser selbst geändert wurde, wird der Download durchgeführt und die Installation automatisch abgeschlossen, nachdem alle Movim-Fenster geschlossen und erneut geöffnet wurden. Wenn die alte Version nach dem Herunterladen einen Dateisperrfehler anzeigt, schließen Sie alle Fenster und öffnen Sie Movim erneut, um die Wiederherstellung und Installation abzuschließen.

Die Node.js-Installation sollte auch npm enthalten, um sie auf Windows, Mac und Linux vorzubereiten, wenn sich Pi-Abhängigkeiten ändern.

Die Dateien werden einmal bei Eingang und vor der Bewerbung nochmals geprüft; Manuelle Änderungen nach dem Download werden nicht ohne Vorwarnung ersetzt. Das Installationsprogramm prüft auch, bevor es die Dateien kopiert.

Zum Herunterladen und Installieren der neuesten stabilen Version im Dashboard **u**, in der Bearbeitungsumgebung **Space u U**, oder **`:MovimUpdate`** hit Nachdem der Hash überprüft und ein Backup erstellt wurde, werden die Dateien sofort installiert. Nach der Nachricht **Installed movim**Um die neue Version zu verwenden, schließen Sie das Programm und öffnen Sie es erneut. Die Installation hängt nicht vom Schreiben in das Projekt ab. Alte Versionen dieser Meldung **is ready** wird das Upgrade im nächsten Lauf abschließen.

Das Update erfordert Node.js und Internet; Der Knoten ist im Windows-Installationsprogramm enthalten. Der Download wird vor der Anwendung mit SHA256SUMS und dann dem Hash jeder release.json-Datei überprüft. Es werden nur verteilte Konfigurationsdateien, Funktionen und Dokumentation ersetzt. In der AI-Version wird auch der AI-Code mit derselben Version aktualisiert; Ändert sich die Pi-Abhängigkeit, wird diese zunächst im temporären Ordner mit npm vorbereitet. Wenn der Download oder die Vorbereitung fehlschlägt, ändert sich die installierte Version nicht.

Projekte, Arbeitsdateien, Entwürfe, Suchverlauf, Ausschlüsse, Fenstergrößen, gespeicherte Themen, KI-Daten und API-Schlüssel werden von der Aktualisierungsliste ausgeschlossen und nicht gelöscht. Die Originaldateien auf der Festplatte werden weiterhin geändert `:w` Bedürfnisse; Der Entwurfsarbeitsbereich ist kein Ort zum Speichern von Dateien.

Für persönliche Einstellungen einer Datei **user.lua** Neben init.lua bauen. Diese Datei wird nach der ursprünglichen Konfiguration geladen und durch das Update nicht verändert. Beispiel:

```lua
vim.opt.number = true
vim.opt.relativenumber = false
```

Wenn Sie eine der Hauptdateien wie lua/config/options.lua manuell geändert haben, stoppt die Aktualisierung vor der Ersetzung und zeigt den Dateinamen an. Verschieben Sie die gewünschte Änderung nach user.lua und geben Sie die Originalversion dieser Datei zurück. Klicken Sie dann erneut auf das Update. Eine persönliche Datei, die den Namen einer der neuen Programmdateien beeinträchtigt, wird nicht ersetzt. Verwenden Sie Git, um Änderungen im Git-Checkout zu erhalten. Das Update innerhalb des Programms wird nicht auf der Quelle ausgeführt.

Vor der Installation werden die aktuellen Dateien im **.movim-update/backups/** werden gesichert. Wenn der Schreibvorgang fehlschlägt, werden die vorherigen Dateien wiederhergestellt. Eine unterbrochene Installation wird beim nächsten Durchlauf wiederhergestellt. Backups werden nicht automatisch gelöscht.

Wenn lazy-lock.json geändert wurde, werden die Plugins bei der Ausführung mit Versionen derselben Version synchronisiert. Für diesen Schritt sind Internet und Git erforderlich. wenn es fehlschlägt, `:MovimUpdate` Es tut es wieder. Wenn sich das geladene Plugin ändert, öffnen Sie die App erneut. Die Neovim-Binärdatei, die Sprachtools und der Launcher werden durch dieses Light-Update nicht ersetzt; Um sie zu aktualisieren, führen Sie das neue Installationsprogramm über die aktuelle Installation aus, ohne es zu deinstallieren. Neue Windows-Installationsprogramme überprüfen und sichern die Konfigurationsdateien vor dem Upgrade. Auch Mac- und Linux-Installationsprogramme verwenden denselben Pfad, um Dateien für Installationen mit release.json zu speichern.

Reguläre alte Installationen benötigen einen neuen Installer, um den integrierten KI-Teil zu erhalten. Schließen Sie vor der Installation alle Fenster und wählen Sie den aktuellen Movim-Installationspfad aus. Löschen Sie die App oder ihre Daten nicht. Danach sind Funktionsaktualisierungen in der App verfügbar.

movim prüft und schlägt einmal täglich eine neue stabile Version vor; Der Download und die Installation werden ohne Drücken der Schaltfläche nicht gestartet. Zur manuellen Überprüfung `:MovimCheckUpdate` hit Benachrichtigungsprüfung erfordert Curl; Es verwendet Node, um Updates zu empfangen. Um die tägliche Überprüfung zu deaktivieren, schreiben Sie in user.lua `vim.g.movim_check_updates = false`. Vorschauversionen werden nicht angeboten.
