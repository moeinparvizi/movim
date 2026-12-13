# Chapter 5 — File and project search

## Open the file (Double Shift Webstorm)

| the key | work |
|---|---|
| `<leader>ff` | File search in the project (fuzzy, even hidden) |
| `<leader>fr` | Recent files |
| `<leader>fb` | between open buffers |
| `<leader>e` | Explorer (neo-tree) |

## Text search (Ctrl+Shift+F Webstorm)

| the key | work |
|---|---|
| `<leader>fg` | Search text in the entire project (ripgrep) |
| `<leader>fw` | Search for the word under the cursor in the project |
| `<leader>f/` | Search only in the current file |

In the Find Files or Live Grep window, with `Ctrl+D` Select the search folder and with
`Ctrl+X` Separate deletion patterns with commas; For example `node_modules, dist, *.test.js`.
Search text is preserved when changing folders or patterns. To clear filters, enter
Leave the templates blank.

The guide is: after `<leader>fg`, write the expression; In the results `Ctrl+j/k` movement, `Enter` open, `Tab` Send some results to quickfix (next `:cdo s/قدیم/جدید/g` = group replacement!).

## Search and replace in the project (Replace in Path Webstorm)

| the key | work |
|---|---|
| `<leader>sr` | Spectre: search/replace with preview across the entire project |
| `<leader>sw` | That's it, with the word under the cursor |

In Spectre: On any result `Enter` = single sample substitution; `?` For all commands; Button **Replace all** There is also It also has glob and path filters.

## Symbols (Ctrl+F12 Webstorm)

| the key | work |
|---|---|
| `<leader>ss` | Current file functions/classes |
| `<leader>sS` | Functions/classes of the entire project |

## Other places where Telescope is

| the key | work |
|---|---|
| `<leader>fh` | help guide |
| `<leader>sk` | Search among all hotkeys |
| `<leader>sc` | All commands |
| `<leader>fc` | Command history |
| `<leader>gu` | Gate status (changed files + unversioned) |
| `<leader>gL` / `<leader>gb` | Commits / Branches |
| `<leader>ut` | Theme selection (Chapter 10) |
| `<leader>hU` | Undo History (Chapter 8) |
| `<leader>hl` | Local History (Chapter 8) |

Telescope Tips: `Ctrl+j/k` movement, `Ctrl+U` Completely clear the input. `Esc` to close In Find Files and Grep, `Ctrl+D` Select folder and `Ctrl+X` Editing is deleting patterns.

## Quickly clear a search entry

When pasting multi-line text in Find Files or Live Grep, all lines with spaces are converted to a single expression.

In file search, project text search, file search and Find/Replace panel, click on the button **×** Click on the right side of the entry or `Ctrl+U` Tap to delete the entire text at once. Focus remains on the input until you type the new phrase. Find Files, Grep and Find text blanks are also stored in the workspace.

## Hide file and folder in Neo-tree

Inside the file tree, on the desired item `I` Click to hide items with the same name in the same workspace. with `E` Edit the list of names and templates; For example `dist, *.log, coverage`. Input is name and glob, not path; Separate names with commas. Clearing the list will show the custom items again. Set default to hidden `node_modules` remains

The list of each workspace is independent and in `.movim/settings.json` The same project is saved by closing and opening the program. the key `H` Changes the temporary display of filtered items in Neo-tree. Settings folder `.movim` The default is also hidden. This filter does not remove any file or folder and search exclusion patterns with `Ctrl+X` are set separately.

New searches for files `*.mrt, *.ttf, *.wff2, *.wff, *.woff2, *.woff, *.eot` are set aside as default; The previously empty or custom exclude is not changed. the selected text with `Space f/` In the same file, with `Space ff` in the names of the files and with `Space fg` Search the project text. These options can also be seen in the Space guide in selection mode.

## TODOs throughout the project

`<leader>st` = TODO/FIXME/NOTE/HACK list (Chapter 11).

Next: [Chapter 6 — Code Intelligence (LSP)](06-code-intelligence.md)
