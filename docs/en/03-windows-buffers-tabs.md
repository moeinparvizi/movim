# Chapter 3 - Window, Buffer and Tab Management

The start page of the movie stays in the center of the same window by changing the size of the window or opening and closing the panels.

## Concept: buffer ≠ window ≠ tab

- **Buffer**: an open file in memory (webstorm: editor tab)
- **Window**: a display frame (Webstorm: split)
- **Tab**: an arrangement of windows (webstorm: project/workspace)

The top bar (bufferline) = your webstorm editor tabs.

## Switch between windows

| the key | work |
|---|---|
| `Ctrl+h/j/k/l` | Left / Down / Up / Right (also works in the terminal!) |
| `<leader>ww` | Rotate between windows |

## Making and closing the split

| the key | work |
|---|---|
| `<leader>wv` | Vertical split |
| `<leader>ws` | Horizontal split |
| `<leader>wq` | close the window |
| `<leader>wo` | Close all other windows (only this one) |
| `<leader>w=` | Equalize all |

## Resize

| the key | work |
|---|---|
| `Ctrl+Up/Down` | taller/shorter |
| `Ctrl+Left/Right` | Wider/narrower |

## Moving the window itself (like dragging)

| the key | work |
|---|---|
| `<leader>wH` | Throw the window to the left of the whole |
| `<leader>wJ` | to the bottom of the whole |
| `<leader>wK` | to the top of the whole |
| `<leader>wL` | to the right of the whole |

## Buffers (editor tabs)

| the key | work |
|---|---|
| `Shift+h` / `Shift+l` | previous/next tab |
| `<leader>1..9` | Jump to buffer no |
| `<leader>bb` | previous buffer (alternate) |
| `<leader>bd` | Close the buffer (without ruining the layout) |
| `<leader>bo` | Close the rest of the buffers |
| `<leader>fb` | Fuzzy search between buffers |
| `<leader>bp` / `<leader>bP` | PIN/buffer selection |

## Fevers

click on `x` File tab, right click or middle mouse button, the same as safe closing `Space bd` does You will be prompted to save, discard, or cancel the changed file. Closing the file does not close the windows and does not exit the program. Closing the last file shows the movim startup dashboard; Explorer can stay open next to it.

| the key | work |
|---|---|
| `:tabnew [فایل]` | New fever |
| `gt` / `gT` | Next / Previous tab |
| `:tabonly` | Close other tabs |

## Terminal

| the key | work |
|---|---|
| `Ctrl+/` | floating terminal (toggle) |
| `<leader>th` | Lower horizontal terminal |
| `<leader>tv` | Vertical terminal |
| `<leader>ts` | Choose between open terminals |
| `Esc` | Exiting terminal mode (moving with normal keys) |

Inside the terminal too `Ctrl+h/j/k/l` Works for jumping between windows.

## File Explorer

| the key | work |
|---|---|
| `<leader>e` | Open/Close Explorer |
| `<leader>ge` | Floating git status window (unversioned files here too!) |
| `<leader>be` | List of floating buffers |

Inside neo-tree: `l` open, `h` close the folder `a` new file, `d` delete, `r` rename، `y/x/p` copy/cut/paste, `P` preview

> Create a new file with the nested path: `a` → `src/components/Header.tsx` - Folders are created automatically (even when saving).

Next: [Chapter 4 - Professional editing](04-editing.md)
