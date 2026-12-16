# Kapitel 6 – Code Intelligence (LSP)

LSP steht für Language Server Protocol – dieselbe Engine, die WebStorm verwendet (in seiner eigenen Form). Diese Konfiguration für die JS/TS-Welt von **vtsls** (der leistungsstärkste TypeScript-Server) und **angularls** verwendet

## Sprachunterstützung

| Sprache/Rahmen | Server | Tipp |
|---|---|---|
| TypeScript / JavaScript / React / Next | vtsls | Autovervollständigung + Hervorhebung + Refaktorierung |
| **Angular** | angularls | Enthält HTML-Vorlagen – die Umbenennungskomponente wird auch in Vorlagen angewendet |
| Node / Express / Nest | vtsls | NestJS ist auch TS; Dekorateure werden unterstützt |
| Tailwind CSS | tailwindcss | Klassenabschluss + Vorschaufarbe |
| HTML / CSS / SCSS | html, cssls | + emmet |
| JSON / YAML | jsonls, yamlls | mit package.json und k8s Schema und... |
| Python | pyright | |
| Lua / Bash / Docker | lua_ls, bashls, dockerls | |

Vorlagen `*.component.html` und HTML-Dateien innerhalb eines Projekts mit `angular.json` Sie werden mit der Angular-Syntax gezeichnet; einschließlich `@if`, Bindungen, Aufrufe und Angular Material-Tags. Inline-Vorlagen in `@Component` Sie verwenden auch den entsprechenden Parser. Die endgültige Farbe ergibt sich aus dem gewählten Thema. Parser für Windows x64, Mac Intel/Apple Silicon und Linux x64/ARM64 sind in der Version enthalten; Auf anderen Architekturen wird die HTML-Farbgebung ersetzt. Für die Fertigstellung und Fehlererkennung sind weiterhin Angular-Sprachserver- und Projektabhängigkeiten erforderlich.

Eigene Tags wie `app-sama-table` und `app-sama-filter` haben eine andere Farbe als ihre Attribute. Operatoren wie `?`, `?.` und `??` erhalten in Angular, JavaScript und TypeScript eine eigene Farbe.

In JSX und TSX erhalten Komponententags wie `SmartSearch` und `Icons.User`, Attribute wie `onSubmit` und Schlüssel in `style={{ ... }}` unterschiedliche Farben. Das ternäre `?` hebt sich von Zahlen ab.

## Autovervollständigung (blink.cmp)

Es erscheint, während Sie tippen. Daneben ist auch das Dokumentationsfenster geöffnet (wie bei Webstorm).

Unter Windows verwendet Blink die Lua-Matching-Engine, sodass die gleichzeitige Ausführung mehrerer Neovims nicht versucht, eine gesperrte DLL zu ersetzen. Der Abgleich kann bei großen Listen langsamer sein; Die Rust-Engine verfügt außerdem über Funktionen wie Frequenz und Nähe, die in der Lua-Engine nicht verfügbar sind. Unter macOS werden das übliche Blink-Setup und die Rust-Engine bevorzugt.

| der Schlüssel | Arbeit |
|---|---|
| `Tab` / `S-Tab` | Nächste/Vorherige Auswahl (mit Snippets) |
| `Enter` | Akzeptanz |
| `Ctrl+Space` | Entsperren/Aktualisieren erzwingen |
| `Ctrl+b/f` | Scroll-Dokumentation |
| ghost text | Schlagen Sie KI-ähnliches Grau vor; `Tab` Du akzeptierst |

Friendly-Snippets sind ebenfalls aktiviert (z. B `nfn` im TS).

## Hover und Dokumentation (Strg+Q Webstorm)

Wenn Sie mit der Maus über den Funktions-, Methoden- oder Symbolnamen fahren, erscheint die vom Sprachserver bereitgestellte Erklärung in einem kleinen Fenster; Es wird durch Bewegen der Maus oder Tippen geschlossen. Diese Funktion erfordert Terminalunterstützung für Mausbewegungen und einen angeschlossenen Sprachserver mit Hover-Unterstützung. Zum Öffnen von Dokumenten können Sie weiterhin die Tastatur verwenden `K` oder `Ctrl+Q` verwenden

| der Schlüssel | Arbeit |
|---|---|
| `K` | Dokumentation des Symbols unter dem Cursor (umrandetes Fenster) |
| `<C-w>d` | Definition in separatem Fenster |
| `<leader>cd` | Fehler/Warnung in derselben Zeile anzeigen |

## Sprünge (WebStorm: Strg+B / Strg+Alt+B / Alt+Klick)

| der Schlüssel | Arbeit |
|---|---|
| **Alt+Click** | Definition in einem neuen Tab öffnen; Kehren Sie mit zur vorherigen Registerkarte zurück `gT` |
| `gd` | Definition (Fuzzy-Liste) |
| `gi` | Implementierung (Schnittstellenimplementierung) |
| `gr` | Alle Referenzen (Bewerbungen) |
| `gy` | type definition |
| `gD` | declaration |

## Umbenennen – Umschalt+F6 Webstorm

| der Schlüssel | Arbeit |
|---|---|
| `<S-F6>` / `F2` / `<leader>cr` / `:RenameSymbol` | Intelligentes Umbenennungssymbol |

Wenn das Schlüsselterminal `Shift+F6` erhält nicht von `F2` oder `Space c r` verwenden Um die Sprachserververbindung zu überprüfen, `:LspInfo` Führen Sie den Schlüssel aus `]d` Geht zum nächsten Fehler.

Warum ist die LSP-Umbenennung besser als die Multicursor-Umbenennung? weil **Es findet auch Anwendungen aus Importen, Angular-Vorlagen und Referenzen anderer Dateien**. Importe werden auch automatisch aktualisiert (`updateImportsOnFileMove` Aktiviert – Dateiübertragung = Aktualisierung des Importpfads).

Platzieren Sie für Angular den Cursor auf der Variablen in der TypeScript-Datei oder HTML-Vorlage.
`Space c r` und geben Sie den neuen Namen ein. Änderungen an zugehörigen Dateien in
Puffer werden angewendet; Speichern Sie die geänderten Dateien. Für diese Funktion müssen Sie
Angular-Server- und Installationsprojektabhängigkeiten sind mit dem Projekt verbunden (`:LspInfo`).

## Codeaktionen – Alt+Enter Webstorm

| der Schlüssel | Arbeit |
|---|---|
| `<leader>ca` | Schnellkorrekturen an derselben Stelle (Import hinzufügen, Methode erstellen, ...) |
| `<leader>cA` | Quellaktionen: Importe organisieren, alles reparieren und... |
| `<leader>cR` | Refaktoren (Funktion/Variable/Konstante extrahieren und...) |

Bei Webstorm war es dasselbe: Alt+Enter. Code-Aktionsmenü mit `Ctrl+j/k` weitermachen

## Umgestalten

- **Extract**: `<leader>cR` → Auswahl von Server-Refaktoren (Extrahieren in Funktion/Konstante, Konvertieren in asynchron und...)
- **Rename**: `<S-F6>`
- **Import verschieben/aktualisieren**: Datei im Neo-Tree verschieben mit `a` (umbenennen) – Pfade werden automatisch geändert
- **Surround/align/…**: Kapitel 4

## Automatisches Format und ESLint

- save = formatieren mit prettierd (folgt, wenn das Projekt .prettierrc hat)
- Importe beim Speichern automatisch organisieren (vtsls)
- Die Ausgabe von eslint_d erfolgt im Bundsteg und im Problemfenster

## Problembereich (Webstorm: Alt+6)

| der Schlüssel | Arbeit |
|---|---|
| `<leader>xX` | Fehleranzeige des gesamten Projekts |
| `<leader>xx` | Nur die aktuelle Datei |
| `]d` / `[d` | Nächster/Vorheriger Fehler |
| `<leader>ui` | Inlay-Hinweise (Typen und Namen von Parametern im Code) ein-/ausblenden |
| `<leader>uI` | Zeigt den vollständigen Text des Typleitfadens in der aktuellen Zeile an |

In TypeScript, TSX, JavaScript und Vue, Hilfe **Typ** Dimmen Sie neben dem Code `: …` Es fasst zusammen. Klicken Sie auf dasselbe Zeichen, um den vollständigen Text des vom Sprachserver gesendeten Typs in einem schwebenden Fenster anzuzeigen. `Space uI` Zeigt die aktuelle Schriftartenanleitung ohne Maus an. Parameternamen werden nicht gekürzt. Diese Anzeige verändert den Text der Datei nicht und erfordert einen angeschlossenen Sprachserver. `Space ui` Schaltet außerdem alle Inline-Hilfslinien ein/aus. Diese Feature-Definitionen `type/interface` Das Innere der Datei wird nicht automatisch kompiliert.

Weiter: [Kapitel 7 – Schließe das Tor ab](07-git.md)

?? ???????? ???? ? Grep? ????? ? ?? ???????? ???????? ??? ??? ??????? ?? ??? ?????? ? ????? ???? ???? ???? ???? ???? ????? ??????.
