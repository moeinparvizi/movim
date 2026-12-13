# Chapter 12 - Structure and folding

## Structure panel — `<leader>o` (Aerial)

Like Webstorm's Structure tool window: tree of functions, classes, variables, tags, etc. in the right sidebar.

- `Enter` Jump to symbol
- move with `j/k` — Live preview
- `<leader>co` = entire file floating navigator (great for large files)
- `<leader>ss` = same as fuzzy search

Data source: first local Tree-sitter, then LSP and for Markdown/man internal processor. The panel does not wait for the connection of the language server to display the initial structure. Aerial is synchronized with the API of the new version of Neovim; For parser and backend status from `:AerialInfo` use

## Breadcrumbs (bar at the top of the window)

Above each file, the symbol path is shown (eg `src > app > UserService > getUser`). with `<leader>;` pick mode: move on the track and jump to any symbol; The drop-down menu opens with a click.

## Folding — nvim-ufo

LSP-based folding (most accurate) with fallback to indent.

| the key | work |
|---|---|
| `za` | Open/close the fold under the cursor |
| `zR` | Open all folders |
| `zM` | Close all folds |
| `zr` / `zm` | Open/close level by level |
| `zp` | Preview of the closed folded body (without opening!) |
| `zO` | Open the folder and its subfolders |

Folded shows the number of lines and summary content (eg `▾ 25 lines ─ export function useAuth()`).

Note: `foldlevel=99` That is, the files will be opened again — like Webstorm. `zM` Use it in the morning to get an overview.

## `z` Other useful

| the key | work |
|---|---|
| `zz` / `zt` / `zb` | Center/Up/Down paging current line |
| `zj` / `zk` | Next/previous fold |

Next: [Chapter 13 — Farsi support](13-persian.md)
