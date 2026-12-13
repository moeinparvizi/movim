# Kapitel 10 – Thema und Aussehen

Benachrichtigungen werden langsam ein- und ausgeblendet und ihre Animationsrate ist auf 24 Bilder begrenzt. Wenn Sie weniger Bewegung wünschen, `vim.g.movim_reduce_motion = true` in `user.lua` Legen Sie das Programm ab und öffnen Sie es erneut. Benachrichtigungen werden ohne Animation angezeigt. Diese Option hat keine Auswirkungen auf die eigenen Animationen oder benutzerdefinierten Plugins des Terminals.

## Standardthema: TokyoNight

Hauptthema **tokyonight-night** ist (die gleiche berühmte blau-lila Farbe). Es gibt vier Varianten:

- `tokyonight-night` — Hauptfarbe (Standard)
- `tokyonight-moon` - Dunkler mit wärmeren Farben
- `tokyonight-storm` – Weicher als die Nacht
- `tokyonight-day` - hell

## Themenauswahl (bleibt bestehen!)

| der Schlüssel | Arbeit |
|---|---|
| `<leader>ut` oder `:Themes` | Themengalerie mit Vorschau und Installation |

Suchen Sie nach Themen, indem Sie den Namen eingeben und die Pfeiltasten oder verwenden `Ctrl+j/k` Bewegen Sie sich zwischen ihnen.
Der Beispielgaleriecode ist komprimiert, sodass er in kleineren Fenstern vollständig angezeigt werden kann.
Themes installiert mit `✓` werden angegeben und bei Auswahl live im Editor angezeigt
Sie werden zu markierten Artikeln `↓`, wird ein ungefähres Farbbeispiel angezeigt;
`Enter` Es installiert und aktiviert das Theme mit Git. `Enter` Aktivieren Sie es für das installierte Theme
tut und `Esc` Kehrt zum vorherigen Thema zurück, ohne zu speichern. Die Installation erfordert Internet und Git.
Um ein anderes Theme von GitHub in der Galerie zu installieren `Ctrl+G` Klicken Sie auf das Reservoir und benennen Sie es im Formular
`owner/repository` Enter Nach der Installation öffnet sich die Galerie erneut, um das Thema auszuwählen.

Die bestätigte Auswahl wird für den nächsten Lauf gespeichert. Der Pfad der Einstellungsdatei hängt vom System ab
Und die Installation ist anders; Um es zu sehen `:echo stdpath('state')` verwenden

Galerie Zusätzlich zu installierten Themen wie Dracula, Nordic, Everforest, VS Code
und zeigt die zu installierenden GitHub-Themes an.

## UI-Komponenten

| Abschnitt | Plugin | Einstellung |
|---|---|---|
| Tabs-Leiste | bufferline | Mit Symbol, Nummer, Diagnose |
| Statusleiste | lualine | Abzweigung, Gate-Änderungen, Fehler, Farsi-Tippstatus! |
| Dachrinnensymbole | gitsigns + diagnostic | |
| Einrückungslinien | indent-blankline | Hilfslinie + Hervorhebungsbereich |
| Benachrichtigungen | nvim-notify | Unten rechts, Geschichte: `<leader>sn` |
| Startseite | dashboard | Logo + Schnellzugriffe |
| breadcrumbs | dropbar | Der Pfad der Symbole über dem Fenster |

## Aussehen-Tricks

| der Schlüssel | Arbeit |
|---|---|
| `<leader>ul` | Relative Zahlen ein/aus |
| `<leader>uL` | Ein/Aus-Nummern |
| `<leader>uw` | Wrap (gut für Farsi-Text) |
| `<leader>us` | Zauber |
| `<leader>ui` | inlay hints |

Weiter: [Kapitel 11 – TODO und Lesezeichen](11-todo-bookmarks.md)

## Stellen Sie das Theme auf einem anderen System wieder her

Vor dem Laden von Plugins die integrierte Palette `movim` wird ausgeführt; Daher führt das Fehlen eines Internets oder eines ausgewählten Themas nicht zum Verlust der Grundfarben. Wenn kein gespeichertes Design verfügbar ist, wird TokyoNight verwendet, sofern installiert, andernfalls wird die integrierte Palette verwendet. Die bisherige Auswahl bleibt erhalten. Die Editoroberfläche ist Englisch und der Eingabeindikator ist Farsi `FA` wird angezeigt.
