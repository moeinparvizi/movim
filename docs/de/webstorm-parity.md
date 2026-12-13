# Vergleich der Movim- und WebStorm-Funktionen

Die Verknüpfungen basieren auf der Standard-WebStorm-Karte für Windows und Linux. In dieser Tabelle werden die Implementierungsmethode und die Unterschiede erläutert. Das Vorhandensein einer Einstellung bedeutet nicht, dass alle ihre Verhaltensweisen in jedem Projekt genehmigt sind. Einzelheiten zu den wichtigsten Modi und Ersetzungen in [Shortcut-Referenz](keymaps.md) ist gekommen

## Merkmale und Unterschiede

| WebStorm-Fähigkeit | Offizielle Referenz | movim-Methode | Verknüpfung | Unterschied oder Einschränkung |
|---|---|---|---|---|
| Überall suchen | [Search Everywhere](https://www.jetbrains.com/help/webstorm/searching-everywhere.html) | Separate Teleskopsucher | `Space ff/fg/sc/sS` | Es gibt keine integrierten Ergebnisse und keine Doppelschicht |
| Projektbaum | [Project tool window](https://www.jetbrains.com/help/webstorm/project-tool-window.html) | neo-tree | `Space e` | Das Projektmodell unterscheidet sich von WebStorm |
| Navigation und Nutzung | [Navigation](https://www.jetbrains.com/help/webstorm/navigating-through-the-source-code.html) | LSP und Teleskop | `gd` / `gr` / `gi` | Hängt vom Sprachserver ab |
| Code-Vervollständigung | [Code completion](https://www.jetbrains.com/help/webstorm/auto-completing-code.html) | blink.cmp und LSP | Komplettes Menü | Keine JetBrains-Engine |
| Auf Fehler prüfen | [Code inspections](https://www.jetbrains.com/help/webstorm/code-inspection.html) | Sprachserverdiagnose und eslint_d | `Space xx` / `]d` / `[d` | Die Reichweite der Rezensionen variiert |
| Umgestalten | [Refactoring](https://www.jetbrains.com/help/webstorm/refactoring-source-code.html) | Ändern des Namens und der Codeaktionen von LSP | `Space cr` / `cR` | Nur vom Server bereitgestellte semantische Aktionen |
| Formatierung | [Reformat code](https://www.jetbrains.com/help/webstorm/reformat-and-rearrange-code.html) | Konform und hübscher | `Space cf` / `uf` | Projektformatierer ist erforderlich; Beim Speichern kann die Formatierung ausgeschaltet werden |
| Tor | [Git](https://www.jetbrains.com/help/webstorm/using-git-integration.html) | Gitsigns, Diffview und Lazygit | `Space gg` | Lazygit ist ein separates und optionales Tool |
| Führen Sie das Skript aus | [npm](https://www.jetbrains.com/help/webstorm/using-npm.html) | Wählen Sie das Skript package.json aus | `Space rr` | Es verfügt nicht über das Ausführungskonfigurationsmodell in WebStorm |
| Schließen Sie den Test, die Datei und die Sammlung ab | [Testing](https://www.jetbrains.com/help/webstorm/testing-your-applications.html) | neotest mit Jest und Vitest | `Space tn/tf/tT` | Projekt- und Treesitter-Abhängigkeiten sind erforderlich; Close Test und Vitest Suite sowie Jest-Datei werden ohne GUI überprüft |
| Debuggen | [Debugging](https://www.jetbrains.com/help/webstorm/debugging-code.html) | nvim-dap und js-debug-adapter | `F9` / `Space db` | Haltepunkt im Knoten ohne grafische Oberfläche überprüft; Chrome ist auf Ausführung eingestellt, wird aber nicht interaktiv überprüft |
| Rahmenwerke | [JavaScript frameworks](https://www.jetbrains.com/help/webstorm/javascript-specific-guidelines.html) | vtsls, vue_ls und svelte | LSP-Schlüssel | In den Beispielprojekten sind alle drei Server verbunden; Der Grad der Intelligenz ist unterschiedlich |

## Implementierungsreferenz

- [Neovim LSP](https://neovim.io/doc/user/lsp.html) und [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [lazy.nvim](https://github.com/folke/lazy.nvim) Zur Verwaltung von Plugins
- [conform.nvim](https://github.com/stevearc/conform.nvim) Zur Formatierung
- [nvim-dap](https://github.com/mfussenegger/nvim-dap) zum Debuggen
- [mason-lspconfig](https://github.com/mason-org/mason-lspconfig.nvim) Für Sprachwerkzeuge

Andere Plugins wurden noch nicht einzeln mit ihrer neuesten Dokumentation geprüft. Für den praktischen Einsatz [Implementierungs- und Testleitfaden](run-debug-test.md) und [Kapitel Smart Code](06-code-intelligence.md) beziehen sich auf
