# Kapitel 11 – TODO und Lesezeichen

## TODOs (Webstorm-Aufgabenliste)

In den Kommentaren identifizierte Schlüsselwörter:

| Stichwort | Bedeutung |
|---|---|
| `TODO:` | Verbleibende Arbeit |
| `FIXME:` / `BUG:` / `FIX:` | kaputtes Ding |
| `HACK:` | Übergangslösung |
| `NOTE:` / `INFO:` | Hinweis |
| `PERF:` / `OPTIMIZE:` | Optimierung |
| `WARN:` / `XXX:` | Warnung |
| `TEST:` | Testen |

Alle werden durch Symbole und Farben im Bund hervorgehoben.

| der Schlüssel | Arbeit |
|---|---|
| `<leader>st` | Fuzzy-Suche zwischen allen Projekt-TODOs |
| `<leader>xt` | Problembereich: TODO-Liste (wie TODO-Toolfenster) |
| `]t` / `[t` | Nächstes/vorheriges TODO in der Datei |

## MOVIM-Lesezeichen

Lesezeichen werden für Dateizeilen aufgezeichnet und neben der Zeile und danach markiert
Schluss- und Eröffnungsfilm bleiben erhalten. danach `Space`, siehe Gruppe Lesezeichen:

| der Schlüssel | Arbeit |
|---|---|
| `Space k t` | Lesezeichen der aktuellen Zeile hinzufügen oder entfernen |
| `Space k l` | Durchsuchbare Liste mit Vorschau; `Enter` Zum Öffnen und `Ctrl+D` zu entfernen |
| `Space k n` / `Space k p` | Gehe zum nächsten/vorherigen Lesezeichen in Dateien |

Neben dieser Funktion sind weiterhin die üblichen Vim-Marken und das markers.nvim-Plugin verfügbar:
`m` Er bringt ein Zeichen dazu. `'` Es gehört zum gleichen Buchstaben und `m;`
Ändert die nächste Markierung in der aktuellen Zeile. `F11` Reserviert für das Debuggen.

## Vims integrierte Lesezeichen (automatisch)

| markieren | Bedeutung |
|---|---|
| `` `. `` | Letzte Änderung |
| `` `" `` | Wo die Datei geschlossen wurde (automatisch zurückgegeben) |
| `` `^ `` | Der letzte Ausgang von insert |
| `` `< `` / `` `> `` | Beginn/Ende der letzten Auswahl |

Weiter: [Kapitel 12 – Struktur und Faltung](12-structure-folding.md)
