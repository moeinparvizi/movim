# Movim-Handbuch

Alle Kapitel sind auf Deutsch, Englisch und Persisch verfügbar. Beim Sprachwechsel in der Kopfzeile bleibt das aktuelle Kapitel geöffnet.

## Hilfe finden Sie auf der Website

Wähle FA, EN oder DE. Die Website startet auf Englisch und speichert deine Auswahl.

Mit `Ctrl+K`, `Cmd+K` oder `/` durchsuchst du alle Kapitel. Wähle einen Treffer mit den Pfeiltasten, öffne ihn mit Enter oder schließe die Suche mit Esc. Auf dem Smartphone kannst du das Inhaltsverzeichnis aufklappen. Breite Tabellen lassen sich separat scrollen. Mit „Kopieren“ übernimmst du Befehle.

Wenn Sie gerade installiert haben [Installation für jedes Betriebssystem](19-platform-install.md) Und dann [Vim-Grundlagen](02-basics.md) Lesen Sie die Anleitung, um schnell eine Verknüpfung zu finden. [Vollständiger Spickzettel](14-keymaps-cheatsheet.md) öffne das

Darstellungsdateien, Skripte und der Suchindex der Website werden mit ihrer eigenen Inhalts-ID geladen, damit der Browser die neue Seite nicht mit dem alten Code verwechselt. Öffnen Sie die Seite nach der Veröffentlichung einmal erneut. Wenn Sie bereits eine Seite geöffnet haben, aktualisieren Sie sie.

## Liste der Kapitel

| # | Saison | Inhalt |
|---|------|--------|
| ۱ | [Installation und Inbetriebnahme](01-installation.md) | Voraussetzungen, Installationskonfiguration, erster Bootstrap, erste Fehlerbehebung |
| ۲ | [Vim-Grundlagen](02-basics.md) | Das Konzept der modalen Bearbeitung, Bewegungen, Operatoren, Texobjekte, Register |
| ۳ | [Fenster-, Puffer- und Tab-Verwaltung](03-windows-buffers-tabs.md) | Teilt, Fenster wechseln, Tabbar, Terminals |
| ۴ | [Professionelle Bearbeitung](04-editing.md) | Multicursor (Strg+Klick), Flash, Snippets, Kommentar, Serend, Codetransformation |
| ۵ | [Datei und Suche](05-file-navigation.md) | neo-tree, Telescope (Datei- und Textsuche), Spectre (Ersatz im Projekt) |
| ۶ | [Code-Intelligenz (LSP)](06-code-intelligence.md) | Autovervollständigung, Hover, Umbenennen (Umschalt+F6), Refactor, Codecation, Alt+Klick |
| ۷ | [Komplettes Tor](07-git.md) | Smart Money (wie Strg+T), Konfliktlösung, Hash, Push, Commit, Blame, unversioniert |
| ۸ | [Geschichte](08-history.md) | Baum rückgängig machen, Lokaler Verlauf (wie WebStorm), zu einem beliebigen Zeitpunkt zurückkehren |
| ۹ | [Projektimplementierung und Debugging](09-run-debug.md) | npm-Runner, Floating-Terminal, DAP-Debugger (Next/Nest/Express/React) |
| ۱۰ | [Thema und Aussehen](10-themes.md) | TokyoNight, Themenauswahl und dauerhaftes Speichern, Benutzeroberfläche |
| ۱۱ | [TODO und Lesezeichen](11-todo-bookmarks.md) | TODO/FIXME-Liste, Marken und Lesezeichen |
| ۱۲ | [Struktur und Faltung](12-structure-folding.md) | Strukturplatte, Paniermehl, moderne Faltung (ufo) |
| ۱۳ | [Farsi-Unterstützung](13-persian.md) | Farsi-Eingabe mit F9, Semispace, Schriftart, RTL, Terminaltipps |
| ۱۴ | [Schlüssel-Spickzettel](14-keymaps-cheatsheet.md) | Vollständige Tabelle aller Schlüssel (ausdruckbar!) |
| ۱۵ | [Anpassung und Entwicklung](15-extend.md) | Hinzufügen neuer Plugins, Themes, Sprachen und Zuordnungen |
| ۱۶ | [Fehlerbehebung](16-troubleshooting.md) | Häufige Probleme und Lösungen |
| ۱۷ | [Projektaufgabenbereich](17-tasks.md) | Führen Sie VS-Code-Aufgaben, NPM-Skripte und benutzerdefinierte Befehle aus |
| ۱۸ | [Film aktualisieren](18-updates.md) | Überprüfen Sie die stabile Version und holen Sie sich die neue Version |
| ۱۹ | [Installation auf verschiedenen Systemen](19-platform-install.md) | Pakete und Voraussetzungen für Windows, Mac und Linux |
| ۲۰ | [Versionskoordination und automatische Veröffentlichung](20-release-sync.md) | Gemeinsame Version, Überprüfung der Dokumentation und Wiederherstellung des Themas |

## Praxisbezüge

- [Live-Vorlagen- und Zwischenablageverlauf](live-templates-clipboard.md): Fertig- und Projektvorlagen, Liste der Kopien sowie Zeilenformat und -auswahl.

- [Projekte und Arbeitsbereichsspeicher](workspaces.md): Abrufen von Entwürfen, vorherige Projektauswahl, dauerhafte Suche und Fenstergrößen.
- [Verschieben Sie die Registerkarte mit der Maus](drag-tabs.md): Datei auf neue Partition und Terminalgrenzen verschieben.
- [Suchen und ersetzen Sie innerhalb der Datei](find-replace.md): Bedienfeld „Suchen und Ersetzen“, Ergebnisse und Änderung rückgängig machen.
- [Implementieren Sie WebStorm-Verknüpfungen](keymaps.md): Modus jedes Schlüssels, nutzbare Alternativen und Voraussetzungen.
- [Skriptausführung, Testen und Debuggen](run-debug-test.md): Jest, Vitest, Node und Browser-Debugger.
- [Vergleich der Fähigkeiten mit WebStorm](webstorm-parity.md): Verfügbare Einrichtungen und tatsächliche Unterschiede und Einschränkungen.

## Künstliche Intelligenz

[Vollständige Anleitung zum AI Panel](AI-PANEL.md): Pi-unabhängige Registerkarten, Pufferanhang, Auswahlvorschlag, Vergleich, Bestätigen/Ablehnen und Rückgängig machen; Das Panel befindet sich im Hauptinstallationsprogramm.

[Bearbeiten von Gruppen und Arbeitsbereichen](19-editor-groups.md): Aufteilen der Seite und Erstellen und Benennen des Arbeitsbereichs.

## WebStorm-Übereinstimmungstabelle ↔ diese Konfiguration

| WebStorm-Funktionen | Äquivalent hier |
|---|---|
| Ctrl+T (Update Project) | `<leader>gp` Auswahl des Remote- und Marj-Zweigs mit Autostash |
| Konflikt im Zusammenführungsdialog | Diffview + `co/ct/cb` Wählen Sie eine Seite |
| Shift+F6 (Rename) | `<S-F6>` oder `<F2>` oder `<leader>cr` |
| Ctrl+Alt+Click | Alt+Klick (zur Definition gehen) |
| Alt+Klick (Cursor hinzufügen) | Strg+Klick (Cursor hinzufügen) |
| Local History | `<leader>hl` |
| Ctrl+Z / Undo History | `<leader>hu` (Undotree) |
| Double Shift | `<leader>ff` (Datei) / `<leader>fg` (Text) |
| Ctrl+Shift+F (Replace in Path) | `<leader>sr` (Spectre) |
| Structure Panel | `<leader>o` (Aerial) |
| TODO Panel | `<leader>xt` |
| Bookmarks | `Space k t` / `Space k l` |
| Compare with Clipboard | `<leader>Dc` / `<leader>Ds` |
| Shelve/Unshelve | `<leader>gS` / `<leader>gs` |
| Run Configurations | `<leader>rr` / `<leader>rd` |
| Debug (F8/F7/F9) | `F5` / `F10` / `F11` |
| Terminal | `Ctrl+/` |
| Git Panel | `<leader>gg` (lazygit) |
| Theme Selector | `<leader>ut` |

> `<leader>` Es bedeutet der Schlüssel **Space**. also `<leader>gp` Das ist: `Space` als nächstes `g` als nächstes `p`.
