# Chapter 1 — Installation

## Prerequisites

For ready-made packages for Windows, Mac Intel and Apple Silicon and Linux, first [Installation guide for each platform](19-platform-install.md) see The table below is an example of manual installation of tools with Homebrew on Mac; On Linux, use your distribution's package manager, and the Windows installer includes the original tools.

| tools | role | Installation |
|---|---|---|
| **Neovim ≥ 0.11** | The editor himself | `brew install neovim` |
| **Node.js ≥ 20** | TypeScript/Angular LSPs | `brew install node` |
| **ripgrep** | Text search | `brew install ripgrep` |
| **fd** | Find the file | `brew install fd` |
| **lazygit** | Gate UI | `brew install lazygit` |
| **git** | Be it! | `brew install git` |
| **A Nerd Font** | Icons | [jetbrainsmono-nerd-font](https://www.nerdfonts.com/) - For example `brew install --cask font-jetbrains-mono-nerd-font` |

> ⚠️ **Font is important!** Without Nerd Font, you'll see empty squares instead of icons. For Farsi, the fallback font is like **Vazirmatn** Install (Chapter 13).

## Install movim

to [Installation guide for each platform](19-platform-install.md) refer to Mac and Linux packages use separate settings and back up the previous version of the same package's settings. Installing plugins for the first time may take a few minutes.

## What happens in the first performance?

1. **lazy.nvim** (Plugin Manager) Downloads all plugins.
2. **Mason** Installs LSP servers: `vtsls` (TS/JS)، `angularls`، `tailwindcss`، `html`، `cssls` and…
3. **Treesitter** Compiles highlight parsers.
4. When finished, close and reopen Neovim.

### health check

In nvim type this:

```vim
:checkhealth
```

If everything is green or just an optional warning, you're good to go.

## Manual installation of Mason tools (if required)

```vim
:Mason
```

These must be installed:

- `vtsls` — TypeScript/JavaScript (React, Next, Node, Express, Nest)
- `angularls` — Angular (includes HTML templates)
- `tailwindcss` — Completion of CSS classes
- `html` / `cssls` / `emmet_ls`
- `jsonls` / `yamlls` / `dockerls` / `bashls` / `pyright` / `lua_ls`
- `prettierd` / `eslint_d` / `stylua` — Formatter and linter
- `js-debug-adapter` — Dibagar

## Recommended terminal

For full experience (especially Farsi and Ctrl+Click):

- In the terminal you choose, check Persian font support, font fallback and mouse events. Right-to-left mixed text display depends on Neovim and terminal limitations; Details in [Farsi support](13-persian.md) has come

## After installation

- Read Chapter 2 (Vim Basics) — 20 minutes that will save your future, even if you're in a hurry.
- `<Space>` Press to **which-key** Show a menu of options — you never have to memorize keys!
