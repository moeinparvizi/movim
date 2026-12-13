# Chapter 14 - Keys Cheat Sheet (Printable)

`<leader>` = key **Space**

## Move and jump

| the key | work |
|---|---|
| `s` + 2 letters | Flash jump |
| `S` | Select Treesitter node |
| `gd` / `gi` / `gr` / `gy` | definition / implementation / references / type |
| **Alt+Click** | Definition with the mouse |
| `%` | Pair of parentheses |
| `f/t` + letter | in line (;, for next/prev) |
| `n` / `N` | Search results |
| `g;` / `g,` | Previous/next edit location |
| `Ctrl+d/u` | half page (center) |
| `zz` | Current line in the middle of the page |

## edit

| the key | work |
|---|---|
| `Ctrl+Click` | additional cursor (multicursor) |
| `Ctrl+n` | Cursor on next match |
| `Ctrl+Up/Down` | Cursor up/down |
| `gcc` | Comment line |
| `gc` + Motion | Comment range |
| `sa/sd/sr` | add/remove/replace surround |
| `ci"`, `ci{`, `cit`, `dih` | Text objects |
| `J`/`K` (visual) | Move the selection |
| `p` (visual) | track without destroying the register |
| `u` / `Ctrl+r` | undo / redo |
| `<S-F6>` / `F2` / `<leader>cr` | Smart Rename |
| `<leader>ca` | Quick fix (Alt+Enter) |
| `<leader>cA` | Source action (organize imports, fix all) |
| `<leader>cR` | Refactor |
| `<leader>cf` | File format |
| `K` | documentation (hover) |
| `ga` | align (visual) |

## File / search / replace

| the key | work |
|---|---|
| `<leader>ff` / `fr` | file / recent |
| `<leader>fg` / `fw` | Text in the project / word cursor |
| `<leader>f/` | in the current file |
| `<leader>sr` / `sw` | Substitution in project / word |
| `<leader>e` | explorer |
| `<leader>fb` / `Ctrl+^` | List of previous buffers / temporary file |
| `<S-h>` / `<S-l>` | Previous/next buffer |
| `<leader>1-9` | Buffer no |

## window / tab / terminal

| the key | work |
|---|---|
| `Ctrl+h/j/k/l` | between the windows |
| `<leader>wv` / `ws` | Vertical/horizontal split |
| `<leader>wq` / `wo` | close / close the rest |
| `<leader>wh/wj/wk/wl` | Move window left/down/up/right |
| `Ctrl+Arrow` | Resize |
| `<leader>w=` | same size |
| `Ctrl+/` | floating terminal |
| `<leader>th` / `tv` / `ts` | Terminal horizontal/vertical/selection |

## gate

| the key | work |
|---|---|
| `<leader>gp` | **Smart Money (Ctrl+T)** |
| `<leader>gP` | Posh |
| `<leader>gc` / `gC` | Commit / all+commit |
| `<leader>gS` / `gs` | stash / pop |
| `<leader>gg` | lazygit |
| `<leader>gd` / `gq` | Diffview open/close |
| `<leader>gf` / `gF` | File/Repo History |
| `<leader>gu` / `ge` | changed+unversioned |
| `<leader>gb` / `ghb` | inline blame / blame line |
| `]h` / `[h` | Next/Previous hunk |
| `<leader>ghs` / `ghr` / `ghu` | stage / reset / undo-stage hunk |
| `<leader>ga` / `gr` | stage / reset the whole file |
| `co` / `ct` / `cb` / `c0` | Conflict: ours/theirs/both/none |
| `]x` / `[x` | Next/previous conflict |
| `:Gcontinue` / `:Gabort` | Continue/cancel rebase |

## History / Bookmark / TODO

| the key | work |
|---|---|
| `<leader>hl` | **Local History** (Enter: diff، Ctrl+r: restore) |
| `<leader>hu` / `hU` | undotree / undo telescope |
| `m` + letter | Bookmark |
| `'` + letter | jump |
| `Space k l` | List of movim bookmarks |
| `<leader>st` | Project TODOs |
| `<leader>xt` / `xx` / `xX` | TODO panel / file errors / project |

## Run/Debug

| the key | work |
|---|---|
| `<leader>rr` | Select npm script |
| `<leader>rt` | Open the project tasks panel (`tasks.json` and npm scripts) |
| `<leader>rd` | dev server |
| `<leader>rf` / `rs` | File Run / Stop |
| `<leader>db` / `dB` | breakpoint / conditional |
| `F5` / `F10` / `F11` / `S-F11` | Debug: continue/over/into/out |
| `<leader>du` / `de` / `dr` | UI / eval / REPL |

## UI / Theme / Farsi

| the key | work |
|---|---|
| `<leader>ut` | **Choose a theme** (persist) |
| `<leader>ul` / `uL` / `uw` / `us` / `ui` / `ua` | Relative numbers/numbers/wrap/spell/inlay/autosave |
| `F9` (insert) | **Farsi ↔ English** |
| `Alt+Space` (insert) | half distance |
| `<leader>qs` / `<leader>ql` | Recover project meeting / last meeting |
| `<leader>qd` | Disable saving the current session on exit |
| `<leader>?` | The keys of this buffer |
| `Space` (short stop) | which-key menu |

## Unix-like

| order | work |
|---|---|
| `:w` / `:wq` / `:q` | Save / Save+Exit / Exit |
| `:e file` | open |
| `:%s/a/b/g` | Replace entire file (live preview!) |
| `:noh` | Clear Highlight (or Esc) |
| `:LocalHistory` | Chapter 8 |
| `:DiffClipboard` / `:'<,'>DiffSel` | Comparison with clipboard |
| `:Gpull` / `:Gpush` | money/clothing |
| `:PersianToggle` | Persian switch |

Workspace and drafts are automatically registered; `Space qp` project selection, `Space qS` Instant registration and `Space qq` Draft registration and exit. Guide [Work spaces](workspaces.md) Explains retrieval behavior, search and window sizes. To see the active mapping in the current buffer, from `Space ?` or `:Telescope keymaps` use Language tools and git mappings may be enabled after the plugin is connected to the buffer.
