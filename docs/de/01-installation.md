# Kapitel 1 – Installation

## Voraussetzungen

Zunächst gibt es fertige Pakete für Windows, Mac Intel und Apple Silicon und Linux [Installationsanleitung für jede Plattform](19-platform-install.md) siehe Die folgende Tabelle ist ein Beispiel für die manuelle Installation von Tools mit Homebrew auf dem Mac; Verwenden Sie unter Linux den Paketmanager Ihrer Distribution, und das Windows-Installationsprogramm enthält die Originaltools.

| Werkzeuge | Rolle | Installation |
|---|---|---|
| **Neovim ≥ 0.11** | Der Herausgeber selbst | `brew install neovim` |
| **Node.js ≥ 20** | TypeScript/Angular LSPs | `brew install node` |
| **ripgrep** | Textsuche | `brew install ripgrep` |
| **fd** | Finden Sie die Datei | `brew install fd` |
| **lazygit** | Gate-Benutzeroberfläche | `brew install lazygit` |
| **git** | Sei es! | `brew install git` |
| **A Nerd Font** | Symbole | [jetbrainsmono-nerd-font](https://www.nerdfonts.com/) - Zum Beispiel `brew install --cask font-jetbrains-mono-nerd-font` |

> ⚠️ **Schriftart ist wichtig!** Ohne Nerd Font sehen Sie leere Quadrate anstelle von Symbolen. Für Farsi ist die Ersatzschriftart wie **Vazirmatn** Installieren (Kapitel 13).

## Installieren Sie movim

zu [Installationsanleitung für jede Plattform](19-platform-install.md) Beachten Sie, dass Mac- und Linux-Pakete separate Einstellungen verwenden und die Einstellungen desselben Pakets in der vorherigen Version sichern. Die erstmalige Installation von Plugins kann einige Minuten dauern.

## Was passiert bei der Uraufführung?

1. **lazy.nvim** (Plugin-Manager) Lädt alle Plugins herunter.
2. **Mason** Installiert LSP-Server: `vtsls` (TS/JS)، `angularls`، `tailwindcss`، `html`، `cssls` und…
3. **Treesitter** Kompiliert Highlight-Parser.
4. Wenn Sie fertig sind, schließen Sie Neovim und öffnen Sie es erneut.

### Gesundheitscheck

Geben Sie in nvim Folgendes ein:

```vim
:checkhealth
```

Wenn alles grün ist oder nur eine optionale Warnung angezeigt wird, können Sie loslegen.

## Manuelle Installation von Mason-Werkzeugen (falls erforderlich)

```vim
:Mason
```

Diese müssen installiert werden:

- `vtsls` — TypeScript/JavaScript (React, Next, Node, Express, Nest)
- `angularls` — Angular (einschließlich HTML-Vorlagen)
- `tailwindcss` — Abschluss von CSS-Kursen
- `html` / `cssls` / `emmet_ls`
- `jsonls` / `yamlls` / `dockerls` / `bashls` / `pyright` / `lua_ls`
- `prettierd` / `eslint_d` / `stylua` – Formatierer und Linter
- `js-debug-adapter` – Dibagar

## Empfohlenes Terminal

Für die volle Erfahrung (insbesondere Farsi und Strg+Klick):

- Überprüfen Sie in dem von Ihnen ausgewählten Terminal die Unterstützung für persische Schriftarten, den Schriftarten-Fallback und die Mausereignisse. Die Anzeige gemischter Texte von rechts nach links hängt von den Einschränkungen von Neovim und dem Terminal ab. Details in [Farsi-Unterstützung](13-persian.md) ist gekommen

## Nach der Installation

- Lesen Sie Kapitel 2 (Vim-Grundlagen) – 20 Minuten, die Ihre Zukunft retten, auch wenn Sie es eilig haben.
- `<Space>` Drücken Sie um **which-key** Zeigen Sie ein Menü mit Optionen an – Sie müssen sich nie Tasten merken!
