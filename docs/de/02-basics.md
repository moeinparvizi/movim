# Kapitel 2 – Vim-Grundlagen

WebStorm hat einen Modus: Sie tippen oder Sie nehmen die Maus. Vim verfügt über drei Modi und daher kommt seine Leistung:

| Modus | Was macht er? | Wie kommt man da rein? |
|---|---|---|
| **Normal** | Verschieben, löschen, kopieren – der König der Modi | `Esc` |
| **Insert** | Geben Sie Text ein | `i` `a` `o` |
| **Visual** | Auswahl (wie Mausziehen) | `v` (Charakter) / `V` (linear) / `Ctrl+v` (blockig) |

## Goldene Formel: Operator + Zahl + Bewegung

```
[count][operator][motion]
```

| Betreiber | Bedeutung |
|---|---|
| `d` | löschen (löschen → geht zur Registrierung = ausschneiden) |
| `c` | ändern (löschen + in den Einfügemodus wechseln) |
| `y` | reißen (kopieren) |
| `p` / `P` | Nach/vor dem Cursor einfügen |

| Bewegung | Bedeutung |
|---|---|
| `w` / `b` | Nächstes / vorheriges Wort |
| `e` / `ge` | Ende des nächsten/aktuellen Wortes |
| `0` / `$` | Anfang/Ende der Zeile |
| `^` / `g_` | Das erste/letzte nicht leere Zeichen der Zeile |
| `f` + x | Springe zum ersten x in der Zeile (`;` Als nächstes `,` vorherige) |
| `t` + x | vor dem ersten x |
| `}` / `{` | Nächster/vorheriger Absatz |
| `gg` / `G` | Anfang/Ende der Datei |
| `%` | Springe zu den Paaren Klammer/Klammer/Klammer |
| `*` / `#` | Das Wort unter dem Cursor in der Datei (nächstes/vorheriges) |

also `d2w` = 2 Wörter löschen. `ci"` = den Inhalt innerhalb der Anführungszeichen ändern. `yap` = Kopieren Sie den gesamten Absatz.

## TexObject – Vims Superkraft

| Objekt | Bedeutung |
|---|---|
| `iw` / `aw` | Wort (intern / mit Abstand) |
| `i"` `a"` | In Anführungszeichen / mit Anführungszeichen |
| `i(` `a(` | In Klammern / mit Klammern (gleich `ib`/`ab`) |
| `i{` `a{` | Innerhalb der Klammer (Funktionskörper/Block!) |
| `it` / `at` | HTML/JSX-Tag (nur Inhalt / mit Tag) |
| `ih` | **großes Tor** (aktuelle Blockänderungen – mit Gitsigns) |

Tatsächliches Beispiel: Cursor irgendwo drinnen `console.log("hello")` ist:
- `ci"` → Der Text innerhalb der Anführungszeichen wird geändert
- `da(` → Gesamt `("hello")` Es wird gelöscht
- `diw` → Nur `log` Es wird gelöscht

## Rückgängig machen/Wiederholen – Zu vorherigen Änderungen zurückkehren

| der Schlüssel | Arbeit |
|---|---|
| `u` | rückgängig machen |
| `Ctrl+r` | wiederholen |
| `U` | Alle Änderungen der letzten Zeile rückgängig machen |

weil `undofile` aktiv **Der Verlauf bleibt auch nach dem Schließen von nvim erhalten** (Wie die lokale Geschichte von Webstorm).
So sehen Sie das vollständige Verlaufsdiagramm: `<leader>hu` (Kapitel 8).

## Suchen Sie in der Datei

| der Schlüssel | Arbeit |
|---|---|
| `/متن` | Suche vorwärts |
| `?متن` | Rückwärts suchen |
| `n` / `N` | Nächstes / vorheriges Ergebnis (es wird automatisch in der Mitte der Seite angezeigt) |
| `<leader>f/` | Fuzzy-Suche in der aktuellen Datei |
| `Esc` | Markierung löschen |

> suchen `/` Diese Konfiguration wird durch Flash erweitert: Sie sehen die Buchstaben der Ergebnisse und springen mit einem Buchstaben.

## Schnelle Bewegung mit Flash (wie AceJump / EasyMotion)

der Schlüssel `s` Tippen Sie auf und geben Sie zwei Buchstaben des Zielorts ein – an allen übereinstimmenden Orten **Alle offenen Seiten** Das Etikett fällt; Klicken Sie auf die Beschriftung, um zu springen. Es funktioniert im visuellen Modus (Auswahl umgeht) und im Operator-Modus (`ds` Zieldimension = vom Cursor zum Ziel löschen).

`S` (groß) = Auswahl des Treesitter-Knotens: Wählt den Funktionsnamen, das Argument, das Tag usw. intelligent aus.

## Register – Mehrere Zwischenablagen

Diese Konfiguration ändert die Systemzwischenablage in die Registrierung `"+` verbunden (`clipboard=unnamedplus`); Das heißt, Kopieren/Einfügen ist dasselbe wie beim Betriebssystem.

| der Schlüssel | Arbeit |
|---|---|
| `"+y` | In die Zwischenablage des Systems kopieren |
| `"ay` | Kopieren Sie, um ein (später) zu registrieren `"ap`) |
| `"_d` | Löschen, ohne das Register durcheinander zu bringen (Blackhole) |
| `:reg` | Alle Register anzeigen |
| `Ctrl+r` + Brief | Geben Sie den Inhalt des Registers in den Einfügemodus ein |

Hinweis: Beim Einfügen bei Auswahl wird die Registrierung nicht zerstört (in dieser Konfiguration). `p` im visuellen Modus `"_dp` ist).

## 10-minütiges Training

۱. Öffnen Sie eine JS-Datei. 2. `ci{` Probieren Sie einen Funktionsblock aus. 3. `s` + zwei Buchstaben zum Springen. 4. `u` und `Ctrl+r` mehrfach getroffen. 5. `:help text-objects` Offen (mit `q` schließen).

Weiter: [Kapitel 3 – Fenster, Puffer und Registerkarten](03-windows-buffers-tabs.md)
