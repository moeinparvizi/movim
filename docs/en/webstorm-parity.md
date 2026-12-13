# Comparison of movim and WebStorm capabilities

The shortcuts are based on the default WebStorm map for Windows and Linux. This table explains the implementation method and the differences; The presence of a setting does not mean that all its behaviors are approved in every project. Details of key modes and substitutions in [Shortcut reference](keymaps.md) has come

## Features and differences

| WebStorm capability | Official reference | movim method | shortcut | difference or limitation |
|---|---|---|---|---|
| Search everywhere | [Search Everywhere](https://www.jetbrains.com/help/webstorm/searching-everywhere.html) | Separate telescope finders | `Space ff/fg/sc/sS` | It does not have integrated results and double shift |
| Project tree | [Project tool window](https://www.jetbrains.com/help/webstorm/project-tool-window.html) | neo-tree | `Space e` | The project model is different from WebStorm |
| Navigation and usage | [Navigation](https://www.jetbrains.com/help/webstorm/navigating-through-the-source-code.html) | LSP and Telescope | `gd` / `gr` / `gi` | Depends on the language server |
| Code completion | [Code completion](https://www.jetbrains.com/help/webstorm/auto-completing-code.html) | blink.cmp and LSP | Complete menu | Not a JetBrains engine |
| Check for errors | [Code inspections](https://www.jetbrains.com/help/webstorm/code-inspection.html) | language server diagnostics and eslint_d | `Space xx` / `]d` / `[d` | The coverage of reviews varies |
| Refactor | [Refactoring](https://www.jetbrains.com/help/webstorm/refactoring-source-code.html) | Changing the name and code actions of LSP | `Space cr` / `cR` | Only semantic actions provided by the server |
| formatting | [Reformat code](https://www.jetbrains.com/help/webstorm/reformat-and-rearrange-code.html) | Conform and Prettier | `Space cf` / `uf` | Project formatter is required; Formatting can be turned off when saving |
| gate | [Git](https://www.jetbrains.com/help/webstorm/using-git-integration.html) | gitsigns, diffview and lazygit | `Space gg` | lazygit is a separate and optional tool |
| Run the script | [npm](https://www.jetbrains.com/help/webstorm/using-npm.html) | Select package.json script | `Space rr` | It does not have the Run Configuration model in WebStorm |
| Close test, file and collection | [Testing](https://www.jetbrains.com/help/webstorm/testing-your-applications.html) | neotest with Jest and Vitest | `Space tn/tf/tT` | Project and Treesitter dependencies are required; Close test and Vitest suite and Jest file are checked without GUI |
| Debug | [Debugging](https://www.jetbrains.com/help/webstorm/debugging-code.html) | nvim-dap and js-debug-adapter | `F9` / `Space db` | breakpoint in Node without graphical interface checked; Chrome is set to run but interactively not verified |
| Frameworks | [JavaScript frameworks](https://www.jetbrains.com/help/webstorm/javascript-specific-guidelines.html) | vtsls, vue_ls and svelte | LSP keys | All three servers are connected in the sample projects; The level of intelligence is different |

## Implementation reference

- [Neovim LSP](https://neovim.io/doc/user/lsp.html) and [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [lazy.nvim](https://github.com/folke/lazy.nvim) To manage plugins
- [conform.nvim](https://github.com/stevearc/conform.nvim) For formatting
- [nvim-dap](https://github.com/mfussenegger/nvim-dap) for debugging
- [mason-lspconfig](https://github.com/mason-org/mason-lspconfig.nvim) For language tools

Other plugins have not yet been individually audited with their latest documentation. For practical use [Implementation and testing guide](run-debug-test.md) and [Chapter Smart Code](06-code-intelligence.md) refer to
