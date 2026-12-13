# Chapter 11 — TODO and bookmarks

## TODOs (Webstorm task list)

Keywords identified in the comments:

| Keyword | meaning |
|---|---|
| `TODO:` | Remaining work |
| `FIXME:` / `BUG:` / `FIX:` | broken thing |
| `HACK:` | Temporary solution |
| `NOTE:` / `INFO:` | Note |
| `PERF:` / `OPTIMIZE:` | Optimization |
| `WARN:` / `XXX:` | warning |
| `TEST:` | Test |

All are highlighted with icons and colors in the gutter.

| the key | work |
|---|---|
| `<leader>st` | Fuzzy search between all project TODOs |
| `<leader>xt` | Trouble panel: TODO list (like TODO tool window) |
| `]t` / `[t` | Next/previous TODO in file |

## movim bookmarks

Bookmarks are recorded for file lines, marked next to the line and after
Closing and opening movim remain. after `Space`, see the Bookmarks group:

| the key | work |
|---|---|
| `Space k t` | Add or remove bookmarks of the current line |
| `Space k l` | Searchable list with preview; `Enter` To open and `Ctrl+D` to remove |
| `Space k n` / `Space k p` | Go to next/previous bookmark in files |

Along with this feature, the usual Vim marks and the marks.nvim plugin are still available:
`m` He puts a mark along with it. `'` It goes with the same letter and `m;`
Changes the next mark on the current line. `F11` Reserved for debugging.

## Vim's built-in bookmarks (automatic)

| mark | meaning |
|---|---|
| `` `. `` | Last change |
| `` `" `` | Where the file was closed (automatically returned) |
| `` `^ `` | The last exit from insert |
| `` `< `` / `` `> `` | Start/End of last selection |

Next: [Chapter 12 - Structure and folding](12-structure-folding.md)
