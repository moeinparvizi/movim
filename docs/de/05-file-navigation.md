# Kapitel 5 – Datei- und Projektsuche

## Öffnen Sie die Datei (Double Shift Webstorm)

| der Schlüssel | Arbeit |
|---|---|
| `<leader>ff` | Dateisuche im Projekt (unscharf, sogar versteckt) |
| `<leader>fr` | Aktuelle Dateien |
| `<leader>fb` | zwischen offenen Puffern |
| `<leader>e` | Explorer (Neo-Baum) |

## Textsuche (Strg+Umschalt+F Webstorm)

| der Schlüssel | Arbeit |
|---|---|
| `<leader>fg` | Text im gesamten Projekt durchsuchen (ripgrep) |
| `<leader>fw` | Suchen Sie im Projekt nach dem Wort unter dem Cursor |
| `<leader>f/` | Nur in der aktuellen Datei suchen |

Im Fenster „Dateien suchen“ oder „Live Grep“ mit `Ctrl+D` Wählen Sie den Suchordner und mit
`Ctrl+X` Trennen Sie Löschmuster durch Kommas. Zum Beispiel `node_modules, dist, *.test.js`.
Der Suchtext bleibt beim Ändern von Ordnern oder Mustern erhalten. Um Filter zu löschen, geben Sie ein
Lassen Sie die Vorlagen leer.

Der Leitfaden lautet: nachher `<leader>fg`, schreibe den Ausdruck; In den Ergebnissen `Ctrl+j/k` Bewegung, `Enter` offen, `Tab` Senden Sie einige Ergebnisse an Quickfix (nächster Schritt). `:cdo s/قدیم/جدید/g` = Gruppenersatz!).

## Suchen und Ersetzen im Projekt (Replace in Path Webstorm)

| der Schlüssel | Arbeit |
|---|---|
| `<leader>sr` | Spectre: Suchen/Ersetzen mit Vorschau im gesamten Projekt |
| `<leader>sw` | Das ist es, mit dem Wort unter dem Cursor |

In Spectre: Auf jedes Ergebnis `Enter` = Einzelprobensubstitution; `?` Für alle Befehle; Knopf **Replace all** Es gibt auch Glob- und Pfadfilter.

## Symbole (Strg+F12 Webstorm)

| der Schlüssel | Arbeit |
|---|---|
| `<leader>ss` | Aktuelle Dateifunktionen/-klassen |
| `<leader>sS` | Funktionen/Klassen des gesamten Projekts |

## Andere Orte, an denen sich das Teleskop befindet

| der Schlüssel | Arbeit |
|---|---|
| `<leader>fh` | Hilfe-Anleitung |
| `<leader>sk` | Durchsuchen Sie alle Hotkeys |
| `<leader>sc` | Alle Befehle |
| `<leader>fc` | Befehlsverlauf |
| `<leader>gu` | Gate-Status (geänderte Dateien + nicht versioniert) |
| `<leader>gL` / `<leader>gb` | Commits / Zweige |
| `<leader>ut` | Themenauswahl (Kapitel 10) |
| `<leader>hU` | Rückgängigmachen-Verlauf (Kapitel 8) |
| `<leader>hl` | Lokale Geschichte (Kapitel 8) |

Teleskop-Tipps: `Ctrl+j/k` Bewegung, `Ctrl+U` Löschen Sie die Eingabe vollständig. `Esc` zum Schließen In Dateien suchen und Grep, `Ctrl+D` Ordner auswählen und `Ctrl+X` Beim Bearbeiten werden Muster gelöscht.

## Löschen Sie schnell einen Sucheintrag

Beim Einfügen von mehrzeiligem Text in „Dateien suchen“ oder „Live Grep“ werden alle Zeilen mit Leerzeichen in einen einzelnen Ausdruck umgewandelt.

Klicken Sie in der Dateisuche, der Projekttextsuche, der Dateisuche und im Bedienfeld „Suchen/Ersetzen“ auf die Schaltfläche **×** Klicken Sie auf die rechte Seite des Eintrags oder `Ctrl+U` Tippen Sie, um den gesamten Text auf einmal zu löschen. Der Fokus bleibt auf der Eingabe, bis Sie die neue Phrase eingeben. „Dateien suchen“, „Grep“ und „Textleerzeichen suchen“ werden ebenfalls im Arbeitsbereich gespeichert.

## Datei und Ordner im Neo-Tree ausblenden

Im Dateibaum auf das gewünschte Element `I` Klicken Sie, um Elemente mit demselben Namen im selben Arbeitsbereich auszublenden. mit `E` Bearbeiten Sie die Liste der Namen und Vorlagen. Zum Beispiel `dist, *.log, coverage`. Die Eingabe erfolgt über Name und Glob, nicht über den Pfad. Trennen Sie Namen durch Kommas. Wenn Sie die Liste löschen, werden die benutzerdefinierten Elemente wieder angezeigt. Standardmäßig auf „Ausgeblendet“ setzen `node_modules` bleibt

Die Liste jedes Arbeitsbereichs ist unabhängig und in `.movim/settings.json` Das gleiche Projekt wird durch Schließen und Öffnen des Programms gespeichert. der Schlüssel `H` Ändert die temporäre Anzeige gefilterter Elemente im Neo-Tree. Ordner „Einstellungen“. `.movim` Die Standardeinstellung ist ebenfalls ausgeblendet. Dieser Filter entfernt keine Datei- oder Ordner- und Suchausschlussmuster mit `Ctrl+X` werden separat eingestellt.

Neue Suche nach Dateien `*.mrt, *.ttf, *.wff2, *.wff, *.woff2, *.woff, *.eot` werden standardmäßig zurückgestellt; Der zuvor leere oder benutzerdefinierte Ausschluss wird nicht geändert. den ausgewählten Text mit `Space f/` In derselben Datei, mit `Space ff` in den Namen der Dateien und mit `Space fg` Durchsuchen Sie den Projekttext. Diese Optionen sind auch im Space-Guide im Auswahlmodus zu sehen.

## TODOs während des gesamten Projekts

`<leader>st` = TODO/FIXME/NOTE/HACK-Liste (Kapitel 11).

Weiter: [Kapitel 6 – Code Intelligence (LSP)](06-code-intelligence.md)
