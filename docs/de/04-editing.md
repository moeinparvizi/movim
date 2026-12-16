# Kapitel 4 – Professionelle Bearbeitung

## Multicursor (Strg+Klick auf Webstorm)

Wenn Sie ein einzelnes Wort oder einen einzelnen Text auswählen, werden dessen genaue Übereinstimmungen im selben abgedunkelten Fenster hervorgehoben. Wenn die Auswahl abgeschlossen ist, wird die Markierung gelöscht. Strg+Klick im Normalmodus und Einfügen fügt den Cursor hinzu oder entfernt ihn; Wenn das Terminal Klicks für Links erfasst, überprüfen Sie die Mauseinstellungen des Terminals.

Durch vertikales und horizontales Scrollen der Maus bleibt die Bearbeitung und Auswahl des Textes erhalten, auch wenn die Cursorlinie den Bildschirm verlässt. Durch weiteres Tippen oder Bewegen mit der Tastatur kehrt die Ansicht zum Bearbeitungsort zurück; Durch Klicken auf den sichtbaren Text wählen Sie den neuen Standort aus. `Ctrl+Click` Außerdem wird nach dem Scrollen ein Cursor hinzugefügt. Durch Scrollen im Seitenfenster ändert sich der Textfokus nicht.

Nach einer Pause am Mausrad bleibt die gescrollte Ansicht an ihrer Position.

| der Schlüssel | Arbeit |
|---|---|
| **Ctrl+Click** | Fügen Sie am selben Punkt einen neuen Cursor hinzu (genau derselbe wie beim Webstorm!) |
| `Ctrl+n` | Fügen Sie den Cursor zur nächsten Übereinstimmung des Wortes unter dem Cursor hinzu (wie Webstorms Strg+G). |
| `Space m a` Im Visuellen | Wählen Sie alle Übereinstimmungen des ausgewählten Textes im sichtbaren Teil der Datei aus |
| `Space m n` Im Visuellen | Nächste Übereinstimmung hinzufügen; Wiederholen Sie diesen Vorgang, um mehrere Elemente auszuwählen |
| `Space m s` Im Visuellen | Lehnen Sie das aktuelle Spiel ab und gehen Sie zum nächsten Spiel über |
| `Ctrl+Down` / `Ctrl+Up` | Fügen Sie einen Zeilen-Auf-/Ab-Cursor hinzu (Alt+Umschalt+Klick auf Webstorm) |
| `Esc` | Zurück zum Einzelcursor |

Jetzt wird alles, was Sie eingeben/löschen, gleichzeitig auf alle Cursor angewendet. Es ist schneller als LSP, einfache Variablen umzubenennen. für intelligentes Umbenennen (z. B. Umschalt+F6) aus `<S-F6>` Verwenden Sie Kapitel 6.

Um Text zu ersetzen, zuerst durch `v` Wählen Sie es dann aus `Space m a` oder
`Space m n` dann mit schlagen `c` Geben Sie neuen Text ein. Genaue Übereinstimmungen und
reagieren empfindlich auf die Großschreibung von Buchstaben; Die Auswahl muss in einer Zeile erfolgen. `Esc` Aus dem Bearbeitungsmodus
Es geht aus und `Esc` Der zweite entfernt die zusätzlichen Cursor.

## Blitz – Lichtsprung innerhalb der Datei

| der Schlüssel | Arbeit |
|---|---|
| `s` + 2 Buchstaben | An eine beliebige Stelle in geöffneten Dateien springen (beschriftet) |
| `S` | Intelligente Auswahl des Treesitter-Knotens |
| `r` (im Bedienermodus) | Fernoperationen: z.B `yr`+destination = vom Ziel abziehen |
| `/` | Normale Suche, aber mit Sprungmarken |

Schneller Arbeitszyklus: `d` entfernen? nein – `ds`+ Ziel kopieren? `ys`+ Ziel

## Kommentieren (Strg+/ und Strg+Umschalt+/ Webstorm)

| der Schlüssel | Arbeit |
|---|---|
| `gcc` | Kommentieren/Kommentieren Sie die aktuelle Zeile |
| `gc` + Bewegung | Kommentarbereich: `gcap` = ganzer Absatz, `gcG` = bis zum Ende der Datei |
| `gc` Im Visuellen | Auswahlkommentar |

Smart ist: in JSX von `{/* */}` und hinein `<script>` von `//` Und in HTML von `<!-- -->` Es verwendet sich selbst (ts-context-commentstring).

## Surround – Verwaltung von Klammern und Anführungszeichen

| der Schlüssel | Arbeit |
|---|---|
| `sa` + Objekt + Charakter | Hinzufügen: `saiw"` → das Wort in Anführungszeichen; `saa)` |
| `sd` + Charakter | entfernen um: `sd"` |
| `sr` + alt + neu | Ersatz: `sr")` → Anführungszeichen werden in Klammern gesetzt |
| `sh` / `sf` / `sF` | Hervorheben / Herumsuchen |

Alltagsgebrauch: `cs` ist nicht `sr` Es ist so – es klebt nach einem Tag!

## ausrichten

- `ga` + Charakter in Visual: `=`Ha oder `:`Richtet mehrere Linien aus (mini.align, interaktiv).

## HTML/JSX-Tags

- nvim-ts-autotag: das Tag, das Sie schließen `</div>` kommt automatisch; und **Umbenennen ändert das öffnende Tag und das schließende Tag**.
- emmet_ls: Im Einfügemodus schreiben `div.container>ul>li*3` und dann `Ctrl+y ,` (serverabhängig) – HTML wird generiert.

## Linien verschieben (Alt+Umschalt+Hoch/Runter Webstorm)

| der Schlüssel | Arbeit |
|---|---|
| `J` / `K` Im Visuellen | Wählbare Linien nach oben/unten |

## Mehr Basen

| der Schlüssel | Arbeit |
|---|---|
| `Ctrl+a` / `Ctrl+x` | Erhöhen/verringern Sie die Zahl unter dem Cursor |
| `~` | Groß-/Kleinschreibung ändern |
| `gU` / `gu` / `g~` + Bewegung | Großbuchstaben / Kleinbuchstaben / umgekehrt |
| `>` / `<` Im Visuellen | Einrückung |
| `J` | Fügen Sie die nächste Zeile ein |
| `za` / `zo` / `zc` | Faltung öffnen/schließen (Kapitel 12) |

Weiter: [Kapitel 5 – Datei und Suche](05-file-navigation.md)
