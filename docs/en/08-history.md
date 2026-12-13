# Chapter 8 — History: Undo Tree and Local History

You have two layers of returns:

1. **Undo Tree** — Vim history (infinite, branching, persistent after closing)
2. **Local History** — Automatic snapshot of files on disk, just like WebStorm

## Undo Tree

| the key | work |
|---|---|
| `u` / `Ctrl+r` | Back / Front |
| `<leader>hu` | Graphic panel Undo Tree (undotree) |
| `<leader>hU` | Telescope version: fuzzy search on all snapshots + preview |

In undotree panel: cursor on any point = live preview in editor; `Enter` Back to that point.

> Note: undo is not linear in Vim! If you go back and do something new, the previous branch isn't lost — you'll see it in the undotree and you can go back.

## Local History (same as WebStorm)

- **Save every time** (`:w`) an automatic snapshot is taken
- Every 3 minutes, if the file has changed and you have not saved it, an automatic snapshot (idle) will be taken.
- Up to the last 200 versions of each file are kept
- Storage location: `~/.local/share/nvim/local-history/...` (Outside the project, it doesn't crowd the gate)

### use

| key/command | work |
|---|---|
| `<leader>hl` or `:LocalHistory` | Browse snapshots of the current file |
| `Enter` on the snapshot | diff of that version with the current file (separate tab) |
| `Ctrl+r` on the snapshot | **restore** That version (current version to `.local-history.bak` will be backed up) |

This means that even if what you did is not committed in git and has been rejected for hours, you will revert.

## Revert to "any previous changes" — vim changelist

| the key | work |
|---|---|
| `g;` / `g,` | Jump to the last/next edit location in the file |
| `'.` | The location of the last revision |
| `'` + letter | Place of Marks (Chapter 11) |

## Return the unsaved file?

`:e!` = Discard changes and read from disk. But with Local History you never have to worry—snapshots are separate.

Next: [Chapter 9 - Run and debug](09-run-debug.md)
