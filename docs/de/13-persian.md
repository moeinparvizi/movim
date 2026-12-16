# Kapitel 13 – Farsi-Unterstützung (sehr wichtig!)

## Farsi-Eingabe innerhalb des Codes – F9

Es wird das interne Keymap-System von Vim verwendet: **Gleiches Layout wie ISIRI 9147-Standard** dass Ihr Betriebssystem hat; Das heißt, die Buchstaben sind dort, wo Sie es von Ihrer physischen persischen Tastatur gewohnt sind (q/s/th/...).

| der Schlüssel | Arbeit |
|---|---|
| `F9` (im Einfügemodus) | Wechseln Sie Farsi ↔ Englisch – ohne die Einfügung zu verlassen! Das Layout ist von Grund auf fertig. |
| `:PersianOn` / `:PersianOff` / `:PersianToggle` | Befehl |
| Statusleiste | Wenn es Farsi ist, `فارسی` Es wird in Orange dargestellt |

- `Shift+B` = **Halbdistanz** (ZWNJ) – direkt im Standardlayout (Z Speichern? Nein, `b` = z und `Shift+b` = halbes Leerzeichen, je nach Windows/Mac-Tastatur)
- `Shift+Space`... und die restlichen Symbole (, % × ÷ und...) werden ebenfalls gemäß der Standardanordnung abgebildet
- `Ctrl+^` entspricht F9 (Vim-Verknüpfung)
- Im Befehlszeilenmodus (nach `:`) F9 funktioniert auch

Wichtiger Hinweis: Die Tastaturbelegung ist nur im Einfügemodus wirksam. Bewegungen (`j/k/w/b`, `dd`, `yy`...) sind immer auf Englisch – das heißt, Sie können wie gewohnt mitten im persischen Text editieren.

## Vergleich mit der Webstorm-Lösung

In Webstorm ist der Sprachschalter der Betriebssystem-Tastaturschalter (Befehl+Leertaste auf dem Mac). In Vim wechseln **Im Editor** und der Rest des Systems bleibt auf Englisch – praktisch schneller.

## Schnelle Halbdistanz überall

| der Schlüssel | Arbeit |
|---|---|
| `Alt+Space` (im Einleger) | Direktes Einfügen von ZWNJ, auch wenn die Tastaturbelegung Englisch ist |

## Anzeigebuchstaben und Terminalbeschränkungen

movim ermöglicht die Formatierung persischer Buchstaben im Texteditor und speichert die Datei mit dem ursprünglichen Unicode-Text. Das Terminalprogramm selbst wählt die Schriftarten aus und zeichnet das endgültige Bild; Daher kann keine Einstellung in Neovim eine korrekte Anzeige auf allen Endgeräten und Schriftarten garantieren. Wenn quadratische oder einzelne Buchstaben angezeigt werden, verwenden Sie eine Schriftart mit persischen Zeichen und Formen oder die Fallback-Option des Terminalprogramms. Aufgrund der Einschränkung der bidirektionalen Unterstützung von Neovim wird gemischter persischer und englischer Text möglicherweise nicht wie in einem Textverarbeitungsprogramm angezeigt.

Das interne Terminal-Panel zeigt die Ausgabe von Programmen; Das Layout von F9 ist für den Editor. Um Farsi in der Shell einzugeben, ändern Sie die Tastatursprache des Betriebssystems. Die Anzeige und Formatierung der Shell-Ausgabe von rechts nach links hängt auch vom laufenden Programm und dem Host-Terminal ab.

### Anzeigeänderungen in Codedateien

Bei gebräuchlichen persischen Ausdrücken in Links-Rechts-Zeilen korrigiert movim automatisch die Form und Anzeigereihenfolge der Buchstaben. Diese Anzeige ist vorübergehend: Der Text, die Unicode-Reihenfolge, die Suche und der zwischengespeicherte Inhalt ändern sich nicht. Zum Zeitpunkt der Bearbeitung wird der Buchstabe unter dem Cursor an seiner Anzeigestelle angegeben. mit `:PersianDisplayToggle` oder `Space uP` Diese Anzeige kann ein- oder ausgeschaltet werden.

In Sätzen wie „Ich gehe auf 12,50“ werden Halbzeichen, allgemeine arabische Zahlen, Farsi-Zahlen und Kommas unterstützt. Die Rendering-Auswahl wird für jeden Terminaltyp separat gespeichert. Die Anzeigekorrektur wird nicht auf visuelle Auswahl, Diff, internes Terminal und Linien mit Richtungssteuerung angewendet.

## Schriftart

Mobile Schriftart **DejaVuSansM Nerd Font Mono** Es enthält sowohl Nerd-Schriftsymbole als auch persische Formen. Der neue Windows-Installer installiert es für den Benutzer; Den gleichen Namen müssen Sie in den Schriftarteinstellungen des Terminalprogramms wählen. Mac- und Linux-Installationsprogramme installieren auch Schriftartendateien für den Benutzer; Wählen Sie nach der Installation die Schriftart in den Terminaleinstellungen aus. Öffnen Sie anschließend das Terminal erneut.

Wenn das Terminal über die Möglichkeit zur Schriftartenzuordnung für Farsi-Zeichen verfügt, können Sie auch eine Schriftart wie Vazirmatn für Farsi auswählen. Zum Beispiel in Kitty:

```
font_family      JetBrainsMono Nerd Font
bold_font        auto
italic_font      auto
bold_italic_font auto
# fallback خودکار برای فارسی:
symbol_map U+0600-U+06FF,U+FB50-U+FDFF,U+FE70-U+FEFF Vazirmatn
```

Überprüfen Sie nach der Installation der Schriftart den genauen Namen in den Terminaleinstellungen. Die Fallback-Funktionen sind in den verschiedenen Terminalprogrammen unterschiedlich.

## Von rechts nach links (RTL) Text

- `Space ur` oder `:setlocal rightleft!` ändert die Anzeigerichtung des aktuellen Fensters; Zum Farsi-Schreiben können Sie es mit verwenden `<leader>uw` Für den Wrap kombinieren.
- Für Code ist LTR normalerweise besser geeignet. Die Richtung gemischter persischer und englischer Texte ist möglicherweise nicht vollständig; Diese Option ändert den Inhalt der Datei nicht.

## Suche im Farsi-Text

`/` und `<leader>fg` und Spectre arbeiten mit vollständigem persischen UTF-8-Text (Ripgrep ist Unicode). nur `smartcase` Es hat keine Auswirkung auf Farsi (keine Groß-/Kleinschreibung).

## Farsi-Schriftrolle (Zauber).

`:setlocal spell spelllang=fa` — Persisches Wörterbuch (erfordert automatischen Download; `zg` Wörter hinzufügen).

Weiter: [Kapitel 14 – Schlüssel-Spickzettel](14-keymaps-cheatsheet.md)

### Auswahl des persischen Rendering-Managers

Wenn die Reihenfolge der Buchstaben im Terminal korrekt ist, die Buchstaben aber separat angezeigt werden, `:PersianRenderer shape` Probieren Sie es aus. In diesem Fall bestimmt Neovim die Form der Buchstaben und überlässt die Anzeigereihenfolge dem Terminal.

im Modus `editor`, Änderung der Anzeige in Datei, Sucheingabe und Terminalbereich ist aktiviert. Sätze wie „Hallo Filmwelt“ und „Version 2.0.5“ werden angezeigt, ohne den Originaltext zu ändern. Dieser Modus ersetzt nicht die persische Schriftart.

bestellen `:PersianRenderer terminal` überlässt die Textformatierung und -ausrichtung dem Terminal und deaktiviert die Änderung der Movim-Anzeige; Diese Auswahl wird für den nächsten Lauf gespeichert. Verwenden Sie es nur, wenn das Terminal tatsächlich über bidirektionales Rendering verfügt. Um zur MOVIM-Demo-Modifikation zurückzukehren, `:PersianRenderer editor` Führen Sie die aus

Ab iTerm2 3.6 übernimmt iTerm2 standardmäßig die Formung und Reihenfolge persischer Schrift in movim. Ist **Enable support for right-to-left scripts** in iTerm2 deaktiviert, verwenden Sie `:PersianRenderer editor`. Eine gespeicherte Auswahl hat Vorrang.

In Windows Terminal 1.18 der alte DirectWrite-Modus mit Einstellung `"experimental.useAtlasEngine": false` Im Profil kann zusätzlich der Status angegeben werden `terminal` verwendet werden Um die Änderung der Rendering-Engine anzuwenden, öffnen Sie eine neue Instanz des Profils. Diese Einstellung ist spezifisch für die alte Engine; Gehen Sie nicht davon aus, dass es in neuen Versionen existiert oder unterstützt wird. Das Synchronisieren des Terminal-Renderings und das erneute Rendern des Textes im Editor kann die Farsi-Reihenfolge zerstören. Die Auswahl der Schriftart allein löst diesen Konflikt nicht.
