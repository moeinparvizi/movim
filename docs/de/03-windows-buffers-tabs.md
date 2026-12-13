# Kapitel 3 – Fenster-, Puffer- und Tab-Verwaltung

Die Startseite des Films bleibt in der Mitte desselben Fensters, indem Sie die Größe des Fensters ändern oder die Bedienfelder öffnen und schließen.

## Konzept: Puffer ≠ Fenster ≠ Tab

- **Buffer**: eine geöffnete Datei im Speicher (Webstorm: Registerkarte „Editor“)
- **Window**: ein Anzeigerahmen (Webstorm: geteilt)
- **Tab**: eine Anordnung von Fenstern (Webstorm: Projekt/Arbeitsbereich)

Die obere Leiste (Pufferzeile) = Ihre Webstorm-Editor-Registerkarten.

## Zwischen Fenstern wechseln

| der Schlüssel | Arbeit |
|---|---|
| `Ctrl+h/j/k/l` | Links / Unten / Oben / Rechts (funktioniert auch im Terminal!) |
| `<leader>ww` | Zwischen Fenstern drehen |

## Den Spagat herstellen und schließen

| der Schlüssel | Arbeit |
|---|---|
| `<leader>wv` | Vertikale Aufteilung |
| `<leader>ws` | Horizontale Aufteilung |
| `<leader>wq` | Schließen Sie das Fenster |
| `<leader>wo` | Alle anderen Fenster schließen (nur dieses) |
| `<leader>w=` | Alle ausgleichen |

## Größe ändern

| der Schlüssel | Arbeit |
|---|---|
| `Ctrl+Up/Down` | größer/kleiner |
| `Ctrl+Left/Right` | Breiter/schmaler |

## Das Fenster selbst verschieben (wie Ziehen)

| der Schlüssel | Arbeit |
|---|---|
| `<leader>wH` | Wirf das Fenster links vom Ganzen |
| `<leader>wJ` | bis zum Grund des Ganzen |
| `<leader>wK` | an die Spitze des Ganzen |
| `<leader>wL` | rechts vom Ganzen |

## Puffer (Editor-Registerkarten)

| der Schlüssel | Arbeit |
|---|---|
| `Shift+h` / `Shift+l` | vorherige/nächste Registerkarte |
| `<leader>1..9` | Springe zu Puffer Nr |
| `<leader>bb` | vorheriger Puffer (alternativ) |
| `<leader>bd` | Schließen Sie den Puffer (ohne das Layout zu ruinieren) |
| `<leader>bo` | Schließen Sie die restlichen Puffer |
| `<leader>fb` | Fuzzy-Suche zwischen Puffern |
| `<leader>bp` / `<leader>bP` | PIN-/Pufferauswahl |

## Fieber

klicken Sie auf `x` Dateiregisterkarte, Rechtsklick oder mittlere Maustaste, dasselbe wie sicheres Schließen `Space bd` Sie werden aufgefordert, die geänderte Datei zu speichern, zu verwerfen oder abzubrechen. Durch das Schließen der Datei werden die Fenster nicht geschlossen und das Programm wird nicht beendet. Wenn Sie die letzte Datei schließen, wird das Movim-Startup-Dashboard angezeigt. Der Explorer kann daneben geöffnet bleiben.

| der Schlüssel | Arbeit |
|---|---|
| `:tabnew [فایل]` | Neues Fieber |
| `gt` / `gT` | Registerkarte „Weiter/Vorherig“. |
| `:tabonly` | Andere Tabs schließen |

## Terminal

| der Schlüssel | Arbeit |
|---|---|
| `Ctrl+/` | Floating-Terminal (Toggle) |
| `<leader>th` | Unteres horizontales Terminal |
| `<leader>tv` | Vertikales Terminal |
| `<leader>ts` | Wählen Sie zwischen offenen Terminals |
| `Esc` | Verlassen des Terminalmodus (Bewegen mit normalen Tasten) |

Auch im Terminal `Ctrl+h/j/k/l` Funktioniert zum Springen zwischen Fenstern.

## Datei-Explorer

| der Schlüssel | Arbeit |
|---|---|
| `<leader>e` | Explorer öffnen/schließen |
| `<leader>ge` | Schwebendes Git-Statusfenster (auch hier nicht versionierte Dateien!) |
| `<leader>be` | Liste der Floating-Puffer |

Im Neo-Baum: `l` offen, `h` Schließen Sie den Ordner `a` neue Datei, `d` löschen, `r` rename، `y/x/p` Kopieren/Ausschneiden/Einfügen, `P` Vorschau

> Erstellen Sie eine neue Datei mit dem verschachtelten Pfad: `a` → `src/components/Header.tsx` - Ordner werden automatisch erstellt (auch beim Speichern).

Weiter: [Kapitel 4 – Professionelle Bearbeitung](04-editing.md)
