# Kapitel 14 – Schlüssel-Spickzettel (druckbar)

`<leader>` = Schlüssel **Space**

## Bewegen und springen

| der Schlüssel | Arbeit |
|---|---|
| `s` + 2 Buchstaben | Flash jump |
| `S` | Wählen Sie den Treesitter-Knoten aus |
| `gd` / `gi` / `gr` / `gy` | Definition / Implementierung / Referenzen / Typ |
| **Alt+Click** | Definition mit der Maus |
| `%` | Paar Klammern |
| `f/t` + Brief | in line (;, für next/prev) |
| `n` / `N` | Suchergebnisse |
| `g;` / `g,` | Vorheriger/nächster Bearbeitungsort |
| `Ctrl+d/u` | halbe Seite (Mitte) |
| `zz` | Aktuelle Zeile in der Mitte der Seite |

## bearbeiten

| der Schlüssel | Arbeit |
|---|---|
| `Ctrl+Click` | zusätzlicher Cursor (Multicursor) |
| `Ctrl+n` | Cursor auf nächste Übereinstimmung |
| `Ctrl+Up/Down` | Cursor nach oben/unten |
| `gcc` | Kommentarzeile |
| `gc` + Bewegung | Kommentarbereich |
| `sa/sd/sr` | Surround hinzufügen/entfernen/ersetzen |
| `ci"`, `ci{`, `cit`, `dih` | Textobjekte |
| `J`/`K` (visual) | Verschieben Sie die Auswahl |
| `p` (visual) | Spur ohne Zerstörung des Registers |
| `u` / `Ctrl+r` | undo / redo |
| `<S-F6>` / `F2` / `<leader>cr` | Intelligentes Umbenennen |
| `<leader>ca` | Quick fix (Alt+Enter) |
| `<leader>cA` | Source action (organize imports, fix all) |
| `<leader>cR` | Refactor |
| `<leader>cf` | Dateiformat |
| `K` | Dokumentation (Hover) |
| `ga` | align (visual) |

## Datei / Suchen / Ersetzen

| der Schlüssel | Arbeit |
|---|---|
| `<leader>ff` / `fr` | Datei / aktuell |
| `<leader>fg` / `fw` | Text im Projekt-/Wortcursor |
| `<leader>f/` | in der aktuellen Datei |
| `<leader>sr` / `sw` | Substitution im Projekt/Wort |
| `<leader>e` | Entdecker |
| `<leader>fb` / `Ctrl+^` | Liste der vorherigen Puffer/temporären Datei |
| `<S-h>` / `<S-l>` | Vorheriger/nächster Puffer |
| `<leader>1-9` | Puffer-Nr |

## Fenster / Tab / Terminal

| der Schlüssel | Arbeit |
|---|---|
| `Ctrl+h/j/k/l` | zwischen den Fenstern |
| `<leader>wv` / `ws` | Vertikale/horizontale Aufteilung |
| `<leader>wq` / `wo` | schließen / den Rest schließen |
| `<leader>wh/wj/wk/wl` | Fenster nach links/unten/oben/rechts verschieben |
| `Ctrl+Arrow` | Größe ändern |
| `<leader>w=` | gleiche Größe |
| `Ctrl+/` | Floating-Terminal |
| `<leader>th` / `tv` / `ts` | Terminal horizontal/vertikal/Auswahl |

## Tor

| der Schlüssel | Arbeit |
|---|---|
| `<leader>gp` | **Intelligentes Geld (Strg+T)** |
| `<leader>gP` | Vornehm |
| `<leader>gc` / `gC` | Festschreiben / Alles+festschreiben |
| `<leader>gS` / `gs` | stash / pop |
| `<leader>gg` | lazygit |
| `<leader>gd` / `gq` | Diffview öffnen/schließen |
| `<leader>gf` / `gF` | Datei-/Repo-Verlauf |
| `<leader>gu` / `ge` | changed+unversioned |
| `<leader>gb` / `ghb` | Inline-Schuld-/Blamme-Zeile |
| `]h` / `[h` | Nächster/Vorheriger Adonis |
| `<leader>ghs` / `ghr` / `ghu` | stage / reset / undo-stage hunk |
| `<leader>ga` / `gr` | Die gesamte Datei bereitstellen/zurücksetzen |
| `co` / `ct` / `cb` / `c0` | Konflikt: unserer/ihrer/beide/keiner |
| `]x` / `[x` | Nächster/vorheriger Konflikt |
| `:Gcontinue` / `:Gabort` | Rebase fortsetzen/abbrechen |

## Verlauf / Lesezeichen / TODO

| der Schlüssel | Arbeit |
|---|---|
| `<leader>hl` | **Local History** (Enter: diff، Ctrl+r: restore) |
| `<leader>hu` / `hU` | undotree / undo telescope |
| `m` + Brief | Lesezeichen |
| `'` + Brief | springen |
| `Space k l` | Liste der MOVIM-Lesezeichen |
| `<leader>st` | Projekt-TODOs |
| `<leader>xt` / `xx` / `xX` | TODO-Panel / Dateifehler / Projekt |

## Ausführen/Debuggen

| der Schlüssel | Arbeit |
|---|---|
| `<leader>rr` | Wählen Sie das NPM-Skript aus |
| `<leader>rt` | Öffnen Sie das Projektaufgabenfenster (`tasks.json` und NPM-Skripte) |
| `<leader>rd` | dev server |
| `<leader>rf` / `rs` | Datei ausführen/stoppen |
| `<leader>db` / `dB` | Haltepunkt / bedingt |
| `F5` / `F10` / `F11` / `S-F11` | Debug: fortfahren/über/hinein/heraus |
| `<leader>du` / `de` / `dr` | UI / eval / REPL |

## Benutzeroberfläche / Thema / Farsi

| der Schlüssel | Arbeit |
|---|---|
| `<leader>ut` | **Wählen Sie ein Thema** (persist) |
| `<leader>ul` / `uL` / `uw` / `us` / `ui` / `ua` | Relative Zahlen/Zahlen/Wrap/Spell/Inlay/Autosave |
| `F9` (insert) | **Farsi ↔ Englisch** |
| `Alt+Space` (insert) | Halbdistanz |
| `<leader>qs` / `<leader>ql` | Projektbesprechung / letzte Besprechung wiederherstellen |
| `<leader>qd` | Deaktivieren Sie das Speichern der aktuellen Sitzung beim Beenden |
| `<leader>?` | Die Schlüssel dieses Puffers |
| `Space` (kurzer Stopp) | Welches-Tasten-Menü |

## Unix-ähnlich

| bestellen | Arbeit |
|---|---|
| `:w` / `:wq` / `:q` | Speichern / Speichern+Beenden / Beenden |
| `:e file` | offen |
| `:%s/a/b/g` | Gesamte Datei ersetzen (Live-Vorschau!) |
| `:noh` | Markierung löschen (oder Esc) |
| `:LocalHistory` | Kapitel 8 |
| `:DiffClipboard` / `:'<,'>DiffSel` | Vergleich mit Zwischenablage |
| `:Gpull` / `:Gpush` | Geld/Kleidung |
| `:PersianToggle` | Persischer Schalter |

Arbeitsbereich und Entwürfe werden automatisch registriert; `Space qp` Projektauswahl, `Space qS` Sofortige Registrierung und `Space qq` Entwurfsregistrierung und Ausstieg. Leitfaden [Arbeitsräume](workspaces.md) Erklärt Abrufverhalten, Suche und Fenstergrößen. Um die aktive Zuordnung im aktuellen Puffer anzuzeigen, von `Space ?` oder `:Telescope keymaps` Die Verwendung von Sprachtools und Git-Zuordnungen kann aktiviert werden, nachdem das Plugin mit dem Puffer verbunden wurde.
