# Pi in Movim

Movim verhindert standardmäßig, dass sensible Dateien wie `prod.env` und `.npmrc` an die KI gesendet werden.

Mit `Space a a` öffnen und schließen Sie **Pi**. Melden Sie sich mit `:AILogin` an. Mit `/resume` in Pi öffnen Sie frühere Gespräche. `Space a f` fügt die Auswahl zum Chatentwurf hinzu. Die mitgelieferten Erweiterungen konfigurieren Sie mit `/starline` und `/open-tui`.

## Code besprechen

Drücken Sie `Space a e` auf einer Zeile oder Auswahl. Geben Sie eine Frage oder einen Änderungswunsch ein und drücken Sie `Enter`. Mit `i` oder einem Klick ins untere Eingabefeld setzen Sie das Gespräch in **Inline** fort. `Esc` führt zur Antwort zurück. Wählen Sie das Modell mit **Model** oder `:AIModel`. **History** oder `:AIHistory` zeigt die Gespräche dieses Verzeichnisses aus `~/.movim/ai`. Nach einem Neustart sind frühere Vorschläge nur lesbar.

## Kontext und Projektregeln

Öffnen Sie vor dem Senden mit `Ctrl+G` im Eingabefeld das Kontextmenü. In der Antwort verwenden Sie `c` oder `:AIContext`. Fügen Sie eine Projektdatei, die Definitionsdatei eines Symbols über LSP, Diagnosen des Puffers oder die letzten 80 Terminalzeilen hinzu. Pi darf Änderungen für die Auswahl und ausdrücklich angehängte Dateien vorschlagen. **Preview outgoing context** zeigt Nachricht, Auswahl, Verlauf, Regeln und Anhänge. Das Entfernen eines Anhangs löscht frühere Nachrichten nicht. Prüfen Sie Terminalausgaben vor dem Senden auf vertrauliche Daten.

Wählen Sie unter `:AIRules` oder mit `m` in der Antwort **Add rule**. Beispiel: „Bei Netzwerkfehlern die Fehlerfunktion des Projekts verwenden.“ Wählen Sie eine Regel zur Bearbeitung. Zum Löschen leeren Sie das Feld und drücken Enter. Regeln gelten für das aktuelle Arbeitsverzeichnis und werden mit Inline-Anfragen gesendet.

## Vorschlag prüfen und testen

Markieren Sie beispielsweise die Produktabfrage in `SmartSearch.tsx`, hängen Sie die Servicedatei an und bitten Sie Pi, die Kategoriesuche bei einem Fehler fortzusetzen. Mit `s` schalten Sie einzelne Änderungen ein oder aus. Ein Eintrag mit `[x]` wird übernommen. Fordern Sie mit `i` eine Überarbeitung an.

Drücken Sie `t` und wählen Sie **Run checks**. Movim vergleicht den Originalzustand und die ausgewählten Änderungen in zwei temporären Kopien. Gibt es ein Testskript, läuft `npm test`, sonst `node --test`. Bei vorhandener `tsconfig.json` läuft TypeScript zusätzlich mit `--noEmit`. Prüfen Sie beide Rückgabecodes und Berichte. Die Kategorien added, existing und resolved beruhen auf einem Textvergleich der Meldungen. Starten Sie im Projektverzeichnis mit installierten Abhängigkeiten. Die Kopie ist auf 1 GiB begrenzt. Symbolische Links und bestimmte sensible Dateien werden ausgelassen. Testen Sie nur vertrauenswürdige Projekte. Skripte besitzen Ihre Berechtigungen. Die Kopie ist keine Sicherheitsumgebung.

Unter Windows akzeptiert die Projektprüfung unterschiedliche Groß- und Kleinschreibung für dasselbe Laufwerk oder Verzeichnis.

## Übernehmen und rückgängig machen

Mit `y` übernehmen Sie die Auswahl in die Puffer, mit `n` lehnen Sie den Vorschlag ab. Speichern Sie einzelne Dateien oder schreiben Sie mit `:wall` alle Änderungen. `:AIUndo` macht die letzte gemeinsame Änderung dieses Projekts in der aktuellen Sitzung rückgängig. Ist ein betroffener Puffer geändert oder geschlossen, wird der Vorgang abgebrochen. Speichern Sie danach erneut.
