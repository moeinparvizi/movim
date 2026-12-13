# Anpassen von WebStorm-Verknüpfungen an movim

Vergleichsreferenz, [Die offizielle WebStorm-Standardverknüpfungskarte für Windows und Linux](https://resources.jetbrains.com/storage/products/webstorm/docs/WebStorm_ReferenceCard_Windows_Linux.pdf) In movim ist die Leader-Taste dieselbe **Space** Das Senden von Tastenkombinationen hängt von den Fähigkeiten des Terminals ab. Einige Terminals erkennen die Tasten Strg+Umschalt, Alt oder Umschalt mit F aus einfacheren Kombinationen nicht. Verwenden Sie in diesem Fall die Spalte „Alternativ“. Das erneute Drücken der Umschalttaste ist nicht als separates Ereignis im Terminal verfügbar.

## Passender Tisch

| Arbeit | WebStorm-Verknüpfung | movim-Verknüpfung | Modus | Ersatz | Voraussetzung oder Einschränkung |
|---|---|---|---|---|---|
| Überall suchen | Zweimal schalten | Separate Browser | Normal | `Space ff` / `fg` / `sc` / `sS` | Es gibt keine einheitlichen Ergebnisse |
| Finden Sie die Datei | `Ctrl+Shift+N` | `Ctrl+Shift+N` | Normal، Insert | `Space ff` | Das Terminal muss den Schlüssel senden |
| Parameterinformationen | `Ctrl+P` | `Ctrl+P` | Normal، Insert | `:lua vim.lsp.buf.signature_help()` | Erfordert LSP |
| Symboldokumentation | `Ctrl+Q` | `Ctrl+Q` | Normal، Insert | `K` | Das Terminal empfängt möglicherweise Strg+Q |
| Befehl finden | `Ctrl+Shift+A` | `Ctrl+Shift+A` | Normal، Insert | `Space sc` | Teleskopbefehle; Nicht alle IDE-Einstellungen |
| Projektsuche | `Ctrl+Shift+F` | `Ctrl+Shift+F` | Normal، Insert | `Space fg` | Erfordert Ripgrep |
| Aktuelle Dateien | `Ctrl+E` | `Ctrl+E` | Normal، Insert | `Space fr` | Überschreibt das Standard-Bildlaufverhalten von Vim |
| Nächster oder vorheriger Fehler | `F2` / `Shift+F2` | `]d` / `[d` | Normal | `Shift+F2` für Ersteres | erfordert eine Diagnose; F2 wird in movim umbenannt |
| Aktion gemäß Code | `Alt+Enter` | `Alt+Enter` | Normal، Insert | `Space ca` | Erfordert LSP-Unterstützung |
| Namensänderung | `Shift+F6` | `Shift+F6` / `F2` | Normal، Insert | `Space cr` / `:RenameSymbol` | Semantische Umbenennung durch den Sprachserver |
| Finden Sie Verwendungsmöglichkeiten | `Alt+F7` | `Alt+F7` | Normal، Insert | `gr` | LSP-Empfehlungen |
| Gehen Sie zur Definition | `Ctrl+B` | `Ctrl+B` | Normal، Insert | `gd` | Ersetzt das Page-Up-Verhalten in Vim |
| Typimplementierung/-definition | `Ctrl+Alt+B` / `Ctrl+Shift+B` | Die gleichen Kombinationen | Normal، Insert | `gi` / `gy` | Erfordert Sprachserverunterstützung |
| Dateistruktur | `Ctrl+F12` | `Ctrl+F12` | Normal، Insert | `Space ss` | LSP-Symbole |
| Fortsetzung des Debuggens | `F9` | `F9` | Normal | `F5` | F9 in Einfügen ändert die Farsi-Eingabe |
| Nächster Schritt / Eingabe der Funktion | `F8` / `F7` | `F8` / `F7` | Normal، Insert | `F10` / `F11` | Debug-Adapter erforderlich |
| Exit-Funktion/Haltepunkt | `Shift+F8` / `Ctrl+F8` | Die gleichen Kombinationen | Normal، Insert | `Shift+F11` / `Space db` | Abhängig von der Terminalunterstützung |
| Importe sortieren | `Ctrl+Alt+O` | `Space so` | Normal | `Space cA` | Benötigen Sie Serverunterstützung |
| Führen Sie den Test in der Nähe von / Datei / Sammlung aus | `Ctrl+Shift+F10` oder Projekteinstellung | `Space tn` / `tf` / `tT` | Normal | `Space rr` Für das Projektskript | Scherz oder Vitest; Lesen Sie den Testleitfaden |

## Schlüsselmodi und Interaktionen

IDE-Tasten kehren im Einfügemodus zunächst in den Normalzustand zurück. mit `Esc` auf Normal und mit `i` Gehen Sie zu Einfügen. Um den Terminalmodus zu verlassen `Ctrl+\` Und dann `Ctrl+N` schlagen `j` und `k` Sie bewegen sich auf den Anzeigezeilen. `n`، `N` und `Ctrl+D/U` Die Ansicht ist wieder zentriert. `Q` ist inaktiv; Bei der visuellen Auswahl `J/K` Linien werden verschoben und durch Einfügen bleibt das Register erhalten.

`Ctrl+H/J/K/L` Sie bewegen sich zwischen den Fenstern. `Ctrl+B` Es geht zur Symbol-Eingabeaufforderung und ist nicht mehr Vims Standard-Seitenaufruf. Um aktive Verknüpfungen anzuzeigen, `Space sk` oder `:Telescope keymaps` Führen Sie den Befehl aus. Auf älteren Terminals ist Strg+Umschalt möglicherweise dasselbe wie Strg. Nutzen Sie Raumalternativen.

Zum Deaktivieren der WebStorm-Schlüsselebene vor dem Laden `config.keymaps` Setzen Sie diese Einstellung:

```lua
vim.g.webstorm_keymaps = false
```

Für die Tagestabelle aller Schlüssel, [Vollständiger Spickzettel](14-keymaps-cheatsheet.md) und zum Testen und Debuggen, [Praktischer Leitfaden zur Umsetzung](run-debug-test.md) lies das
