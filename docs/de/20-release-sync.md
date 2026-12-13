# Kapitel 20 – Koordinierende Versionen und automatische Veröffentlichung

Jede Änderung am Hauptzweig `main`, implementiert einen koordinierten Release-Workflow. Patch-Nummer in `lua/config/version.lua` Inkrementen, und die gleiche Version wird für das Windows-Installationsprogramm, Mac- und Linux-Pakete und die Dokumentation verwendet. Alle drei Downloads werden nach bestandener Prüfung gemeinsam veröffentlicht; Anschließend werden die Site und die entsprechenden Anleitungen bereitgestellt. Wenn der Build fehlschlägt, bleibt die vorherige erfolgreiche Version verfügbar.

Das Ändern des Verhaltens der Einstellungen oder des Installationsprogramms sollte mit der Bearbeitung eines persischen Kapitels und einer englischen Anleitung einhergehen `site/docs-en/README.md` Sei; Andernfalls wird die Veröffentlichung durch die automatische Prüfung gestoppt. Der Text der Dokumentation muss vom Betreuer an das tatsächliche Verhalten angepasst werden; Der Workflow kontrolliert das Vorhandensein einer Änderungsdokumentation.

Datei `release.json` In jedem Paket werden die Version, das Quell-Commit und SHA-256 der Konfigurations-, Schriftart- und Hilfedateien aufgezeichnet. Auf der Website und den Dokumentationsseiten werden die Build-Version und das Commit angezeigt. Datei `SHA256SUMS` Auf der Veröffentlichungsseite können Sie nach Downloads suchen.

Die Editoroberfläche ist englisch; Farsi-Text aus dem Dashboard, namenlose Dateibezeichnungen und Erläuterungen zu Befehlen sowie die Farsi-Eingabeanzeige wurden entfernt `FA` ist Die Fähigkeit, Farsi einzugeben und anzuzeigen, wurde beibehalten.

Interne Palette `movim` Es wird vor dem Laden von Plugins ausgeführt und ist nicht vom Internet abhängig. Das Standardthema ist TokyoNight. Wenn das gespeicherte Thema nicht mehr auf dem System verfügbar ist, wird TokyoNight oder die integrierte Palette aktiviert und die gespeicherte Auswahl wird nicht gelöscht. So installieren Sie das Theme von `:Themes` und um Plugin-Versionen abzurufen `:Lazy restore` verwenden

Starten Sie eine Neuinstallation von Windows und überprüfen Sie den Inhalt der Pakete. CI führt auch den Alternative Palette-Test auf Mac und Linux durch; Die vollständige Installation und interaktive Darstellung im Terminal dieser beiden Plattformen muss noch auf dem Zielsystem überprüft werden.

Der Windows-Installationspfad kann lang sein; runtimepath wird aus dem Konfigurationsdateipfad ermittelt. Der Launcher korrigiert auch den App-Namen, sodass der geerbte NVIM_APPNAME nicht dazu führt, dass geschlossene Plugins ignoriert werden.
