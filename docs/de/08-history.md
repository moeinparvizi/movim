# Kapitel 8 – Verlauf: Baum und lokaler Verlauf rückgängig machen

Sie haben zwei Rückgabeebenen:

1. **Undo Tree** — Vim-Verlauf (unendlich, verzweigt, persistent nach dem Schließen)
2. **Local History** – Automatischer Schnappschuss von Dateien auf der Festplatte, genau wie WebStorm

## Undo Tree

| der Schlüssel | Arbeit |
|---|---|
| `u` / `Ctrl+r` | Hinten / Vorne |
| `<leader>hu` | Grafikpanel Baum rückgängig machen (undotree) |
| `<leader>hU` | Teleskopversion: Fuzzy-Suche auf allen Schnappschüssen + Vorschau |

Im Undotree-Panel: Cursor auf einem beliebigen Punkt = Live-Vorschau im Editor; `Enter` Zurück zu diesem Punkt.

> Hinweis: Rückgängig ist in Vim nicht linear! Wenn Sie zurückgehen und etwas Neues tun, geht der vorherige Zweig nicht verloren – Sie sehen ihn im Undotree und können zurückgehen.

## Lokaler Verlauf (wie WebStorm)

- **Sparen Sie jedes Mal** (`:w`) wird ein automatischer Schnappschuss erstellt
- Wenn sich die Datei geändert hat und Sie sie nicht gespeichert haben, wird alle 3 Minuten ein automatischer Schnappschuss (im Leerlauf) erstellt.
- Bis zu den letzten 200 Versionen jeder Datei werden aufbewahrt
- Lagerort: `~/.local/share/nvim/local-history/...` (Außerhalb des Projekts drängt sich das Tor nicht auf)

### verwenden

| Taste/Befehl | Arbeit |
|---|---|
| `<leader>hl` oder `:LocalHistory` | Durchsuchen Sie Snapshots der aktuellen Datei |
| `Enter` auf dem Schnappschuss | Vergleich dieser Version mit der aktuellen Datei (separater Tab) |
| `Ctrl+r` auf dem Schnappschuss | **wiederherstellen** Diese Version (aktuelle Version bis `.local-history.bak` wird gesichert) |

Das bedeutet, dass Sie, selbst wenn das, was Sie getan haben, nicht in Git festgeschrieben wurde und stundenlang abgelehnt wurde, zurückkehren.

## Zu „alle vorherigen Änderungen“ zurückkehren – vim-Änderungsliste

| der Schlüssel | Arbeit |
|---|---|
| `g;` / `g,` | Springen Sie zum letzten/nächsten Bearbeitungsort in der Datei |
| `'.` | Der Speicherort der letzten Revision |
| `'` + Brief | Ort der Markierungen (Kapitel 11) |

## Die nicht gespeicherte Datei zurückgeben?

`:e!` = Änderungen verwerfen und von der Festplatte lesen. Aber mit Local History müssen Sie sich keine Sorgen machen – Schnappschüsse sind getrennt.

Weiter: [Kapitel 9 – Ausführen und Debuggen](09-run-debug.md)
