# Live-Vorlagen- und Zwischenablageverlauf

## Live Template

Schreiben Sie im Einfügemodus die Abkürzung und `Tab` schlagen Zum Beispiel `log` In JavaScript zu `console.log(value);` wird zum Schreiben des ausgewählten Werts und mit `Tab` zum nächsten leeren Feld und mit `Shift+Tab` Gehe zum vorherigen. `Tab` Schließlich wird der Zeiger an die endgültige Position der Vorlage bewegt. Normale Vorschläge zur Codevervollständigung werden mit den Pfeilen und fortgesetzt `Enter` verwendet werden kann

`Space ct` Im Normalmodus oder `Ctrl+J` In Einfügen öffnet es die Liste der Vorlagen der aktuellen Sprache. Im visuellen Modus `Space ct` Fügt die Auswahl in die Vorlage ein; Formate wie `if`، `try` und `div` Sie nutzen die Wahl. Zeichenauswahl und Mehrzeilen werden unterstützt; Rechteckige Auswahl mit `Ctrl+V` Es wird ohne Änderung des Textes abgelehnt.

Fertige Vorlagen enthalten `log`، `fn`، `afn`، `fori`، `foreach`، `if`، `try` und `imp` Für JS/TS, `rfc` Für JSX/TSX, `interface` Für TypeScript: `div` Für HTML/Vue/Svelte, `fn` Für Lua und `def` sind für Python. Vorlagen werden basierend auf dem Dateityp aktiviert.

### Projektvorlagen

mit `Space cT` oder `:LiveTemplatesEdit` Datei `.movim/live-templates.json` Öffnen Sie das aktive Projekt. Beim ersten Mal wird ein Muster erstellt. Diese Datei ist unabhängig von der Editor-Installation und bleibt beim Verschieben des Projekts erhalten.

```json
{
  "enabled": true,
  "templates": [
    {
      "abbreviation": "hello",
      "description": "Project greeting",
      "filetypes": ["javascript", "typescript"],
      "body": "console.log($MESSAGE$);$END$",
      "variables": { "MESSAGE": "\"Hello\"" }
    }
  ]
}
```

- `$NAME$` Die freie Stelle wird benannt; Die Standardeinstellung ist von `variables` wird gelesen. Die Wiederholung des gleichen Namens wiederholt den gleichen Wert.
- `$END$` Die endgültige Position des Indikators und `$SELECTION$` Der ausgewählte Text ist für Surround.
- `${1:value}`، `$1` und `$0` Sie werden auch mit der Standard-Snippet-Syntax unterstützt. Wählen Sie für jede Vorlage einen von zwei variablen Stilen.
- `body` Es kann eine Zeichenfolge oder ein Array aus Zeilen sein. `filetypes: ["all"]` Aktiviert die Vorlage für alle Sprachen.
- Die Projektvorlage ersetzt die vorgefertigte Vorlage mit der gleichen Abkürzung und Sprache. `"disabled": true` deaktiviert dieselbe Vorlage; `"enabled": false` Schaltet alle movim Live-Vorlagen für dieses Projekt aus.

Durch das Speichern der Datei werden die Vorlagen geladen; Nach der Bearbeitung außerhalb des Editors `:LiveTemplatesReload` Wenn Sie auf JSON oder ein ungültiges Format klicken, wird ein Fehler angezeigt und die vorherige fehlerfreie Version bleibt erhalten. Projekteinstellungen werden als Daten gelesen und führen keinen Lua-Code oder ausführbare WebStorm-Makros aus.

## Verlauf der Zwischenablage

`Ctrl+Shift+V` In Normal/Einfügen oder `Space hy` Öffnet eine Liste der kopierten Texte. Sie können den vollständigen mehrzeiligen Text durchsuchen, in der Vorschau anzeigen und mit `Enter` An der vorherigen Position der Markierung einfügen. `Ctrl+D` ausgewähltes Element und `Ctrl+X` Löscht die gesamte Liste. `Esc` Schließt die Liste. Befehle `:ClipboardHistory` und `:ClipboardHistoryClear` sind ebenfalls verfügbar.

Kopien im Editor und der aktuelle Wert der Systemzwischenablage werden gespeichert, wenn Sie zum Programm zurückkehren oder ein Menü öffnen. Diese Funktion greift nicht auf den alten Windows-Verlauf oder sequentielle Kopien in anderen Programmen zu. Identische Texte werden wieder am Anfang der Liste platziert. Farsi-Text, mehrzeiliger und linearer/Block-Kopiertyp bleiben erhalten.

Der Verlauf jedes Projekts ist separat und zusammen mit den Einstellungen `.movim/settings.json` Unten `preferences.clipboard` wird gespeichert. `limit` gibt die Anzahl der Artikel an; Der Standardwert `50` und das Maximum `200` ist Dieser Ordner enthält den Text von Kopien und Entwürfen; es drin `.gitignore` Behalten Sie das Projekt.

## Dateiformat, Zeile und Auswahl

- `Space cf` oder `Ctrl+Alt+L`: Dateiformat; In Visual nur ausgewählte Zeilen.
- `Space cF` oder `:FormatLine`: Aktuelles Zeilenformat.
- `:Format`: Dateiformat; `:'<,'>Format` Formatieren Sie den ausgewählten Bereich.

Diese Befehle sind nicht von der LSP-Verbindung abhängig und verwenden den installierten Formatierer; Wenn kein Formatierer vorhanden ist, erhalten sie Hilfe vom Backup-LSP. Wenn keine Hilfemeldung verfügbar ist und `:ConformInfo` angezeigt wird. Der endgültige Änderungsbereich kann je nach syntaktischer Struktur und Formatierung die gesamte Phrase umfassen.
