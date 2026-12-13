# Kapitel 12 – Struktur und Faltung

## Strukturpanel – `<leader>o` (Aerial)

Wie das Struktur-Toolfenster von Webstorm: Baum mit Funktionen, Klassen, Variablen, Tags usw. in der rechten Seitenleiste.

- `Enter` Zum Symbol springen
- mit bewegen `j/k` — Live-Vorschau
- `<leader>co` = schwebender Navigator für die gesamte Datei (ideal für große Dateien)
- `<leader>ss` = dasselbe wie Fuzzy-Suche

Datenquelle: zuerst lokaler Treesitter, dann LSP und für Markdown/man interner Prozessor. Das Panel wartet nicht auf die Verbindung des Sprachservers, um die Ausgangsstruktur anzuzeigen. Aerial ist mit der API der neuen Version von Neovim synchronisiert; Für Parser- und Backend-Status von `:AerialInfo` verwenden

## Semmelbrösel (Leiste oben im Fenster)

Über jeder Datei wird der Symbolpfad angezeigt (z. B `src > app > UserService > getUser`). mit `<leader>;` Auswahlmodus: Bewegen Sie sich auf der Strecke und springen Sie zu einem beliebigen Symbol. Mit einem Klick öffnet sich das Drop-Down-Menü.

## Falten – nvim-ufo

LSP-basiertes Falten (am genauesten) mit Fallback auf Einrückung.

| der Schlüssel | Arbeit |
|---|---|
| `za` | Öffnen/schließen Sie die Falte unter dem Cursor |
| `zR` | Öffnen Sie alle Ordner |
| `zM` | Schließen Sie alle Falten |
| `zr` / `zm` | Ebene für Ebene öffnen/schließen |
| `zp` | Vorschau auf den geschlossenen Faltkörper (ohne Öffnung!) |
| `zO` | Öffnen Sie den Ordner und seine Unterordner |

Gefaltet zeigt die Anzahl der Zeilen und den zusammenfassenden Inhalt (z. B `▾ 25 lines ─ export function useAuth()`).

Hinweis: `foldlevel=99` Das heißt, die Dateien werden erneut geöffnet – wie bei Webstorm. `zM` Nutzen Sie es morgens, um sich einen Überblick zu verschaffen.

## `z` Andere nützlich

| der Schlüssel | Arbeit |
|---|---|
| `zz` / `zt` / `zb` | Mittig/oben/unten, um die aktuelle Zeile zu blättern |
| `zj` / `zk` | Nächste/vorherige Falte |

Weiter: [Kapitel 13 – Farsi-Unterstützung](13-persian.md)
