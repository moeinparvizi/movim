# Movim handbook

The same chapters are available in English, German and Persian. Switch languages in the header to keep reading the current chapter.

## Find help on the site

Use FA, EN or DE to switch languages. English is the default. The site remembers your selection.

Press `Ctrl+K`, `Cmd+K` or `/` to search all chapters. Use the arrow keys to select a result, Enter to open it and Esc to close search. On mobile, expand the chapter list. Wide tables scroll independently. Use Copy to copy commands.

If you have just installed [Installation for any operating system](19-platform-install.md) And then [Vim Basics](02-basics.md) read the To quickly find a shortcut, [Complete cheat sheet](14-keymaps-cheatsheet.md) open the

Appearance files, scripts, and the site's search index are loaded with their own content ID so that the browser doesn't mix up the new page with the old code. After publication, reopen the page once; If you already have a page open, refresh it.

## List of chapters

| # | season | content |
|---|------|--------|
| ۱ | [Installation and commissioning](01-installation.md) | Prerequisites, install config, initial bootstrap, initial troubleshooting |
| ۲ | [Vim Basics](02-basics.md) | The concept of Modal Editing, motions, operators, texobjects, registers |
| ۳ | [Window, buffer and tab management](03-windows-buffers-tabs.md) | Splits, switching windows, tabbar, terminals |
| ۴ | [Professional editing](04-editing.md) | Multicursor (Ctrl+Click), Flash, Snippets, Comment, Serend, Code Transformation |
| ۵ | [File and search](05-file-navigation.md) | neo-tree, Telescope (file and text search), Specter (replacement in the project) |
| ۶ | [code intelligence (LSP)](06-code-intelligence.md) | Autocomplete, Hover, Rename (Shift+F6), Refactor, Codecation, Alt+Click |
| ۷ | [Complete gate](07-git.md) | Smart money (like Ctrl+T), conflict resolution, hash, push, commit, blame, unversioned |
| ۸ | [history](08-history.md) | Undo Tree, Local History (same as WebStorm), return to any point in time |
| ۹ | [Project implementation and debugging](09-run-debug.md) | npm runner, floating terminal, DAP debugger (Next/Nest/Express/React) |
| ۱۰ | [Theme and appearance](10-themes.md) | TokyoNight, theme selection and permanent saving, UI |
| ۱۱ | [TODO and bookmarks](11-todo-bookmarks.md) | TODO/FIXME list, brands and bookmarks |
| ۱۲ | [Structure and folding](12-structure-folding.md) | Structure panel, breadcrumbs, modern folding (ufo) |
| ۱۳ | [Farsi support](13-persian.md) | Farsi typing with F9, semispace, font, RTL, terminal tips |
| ۱۴ | [Keys cheat sheet](14-keymaps-cheatsheet.md) | Complete table of all keys (printable!) |
| ۱۵ | [Customization and development](15-extend.md) | Adding new plugins, themes, languages and mappings |
| ۱۶ | [troubleshooting](16-troubleshooting.md) | Common problems and solutions |
| ۱۷ | [Project task panel](17-tasks.md) | Run VS Code tasks, npm scripts and custom commands |
| ۱۸ | [Update movim](18-updates.md) | Check the stable version and get the new version |
| ۱۹ | [Installation on different systems](19-platform-install.md) | Windows, Mac and Linux packages and prerequisites |
| ۲۰ | [Version coordination and automatic publishing](20-release-sync.md) | Shared version, documentation review and theme recovery |

## Practical references

- [Live Template and clipboard history](live-templates-clipboard.md): ready and project templates, list of copies and line format and selection.

- [Projects and workspace storage](workspaces.md): Retrieval of drafts, previous project selection, persistent searches and window sizes.
- [Move the tab with the mouse](drag-tabs.md): Move file to new partition and terminal limits.
- [Search and replace inside the file](find-replace.md): Find and Replace panel, results and undo change.
- [Implement WebStorm shortcuts](keymaps.md): Mode of each key, usable alternatives and prerequisites.
- [Script execution, testing and debugging](run-debug-test.md): Jest, Vitest, Node and browser debugger.
- [Comparison of capabilities with WebStorm](webstorm-parity.md): Available facilities and real differences and limitations.

## artificial intelligence

[Complete guide to AI Panel](AI-PANEL.md): Pi independent tabs, buffer attachment, suggestion on selection, Diff, Confirm/Reject and Undo; The panel is located in the main installer.

[Editing groups and workspaces](19-editor-groups.md): Splitting the page and creating and naming the workspace.

## WebStorm matching table ↔ this config

| WebStorm features | Equivalent here |
|---|---|
| Ctrl+T (Update Project) | `<leader>gp` Selecting the remote and marj branch with autostash |
| Merge Dialog Conflict | Diffview + `co/ct/cb` Choose a side |
| Shift+F6 (Rename) | `<S-F6>` or `<F2>` or `<leader>cr` |
| Ctrl+Alt+Click | Alt+Click (go to definition) |
| Alt+Click (add cursor) | Ctrl+Click (add cursor) |
| Local History | `<leader>hl` |
| Ctrl+Z / Undo History | `<leader>hu` (Undotree) |
| Double Shift | `<leader>ff` (file) / `<leader>fg` (text) |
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

> `<leader>` It means the key **Space**. so `<leader>gp` That is: `Space` next `g` next `p`.
