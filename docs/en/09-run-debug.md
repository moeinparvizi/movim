# Chapter 9 - Project execution and debugging

## Run Configurations — Runner

| the key | work |
|---|---|
| `<leader>rr` | Select npm script from package.json (full list with explanation) |
| `<leader>rd` | execution `dev` (If it wasn't `start`/`serve`) — a key, server up |
| `<leader>rf` | Run current file (node/tsx/python/bash — detects based on file type) |
| `<leader>rs` | Stop the runner |

Output in **floating terminal** comes `Esc` To navigate in the editor (the terminal remains open).

## Terminals

| the key | work |
|---|---|
| `Ctrl+/` | Floating terminal toggle |
| `<leader>th` / `<leader>tv` | Horizontal/vertical terminal |
| `<leader>ts` | Switch between terminals |

### Multiple terminal panel

with `Space tt` or order `:TerminalPanel` Open or hide the bottom panel. `Ctrl+/` It also does the same on terminals that support this combination. Click on the name of each terminal in the top bar of the panel; A cross next to any name will immediately close that terminal and process it. `+` Creates a new terminal, `rename` Changes the name of the active terminal. `split` It opens a new terminal next to it and `hide` Hides all panel windows without stopping sessions. In each section, you can display the desired meeting by clicking on the name. Each session opens in the current working folder and continues working by hiding the panel.

| the key | work |
|---|---|
| `Space t+` | Construction of a new terminal |
| `Space t]` / `Space t[` | Next / previous terminal |
| `Space tx` | Close the active terminal and stop its processing |
| `Space tr` | Change the name of the active terminal |
| `Space t\|` | Open a new terminal in the sidebar |
| `Alt+n` | Building a new terminal inside the panel |
| `Alt+]` / `Alt+[` | Switch between tabs within the panel |

To use shortcuts `Space` First with `Ctrl+\` And then `Ctrl+n` Exit the terminal typing mode. Support for Alt shortcuts varies by terminal program; Panel bar buttons and shortcuts `Space` are alternatives.

Each project has its own terminal.

## Debugger (DAP) — like Webstorm

| the key | work |
|---|---|
| `<leader>db` | breakpoint on the line (red circle) |
| `<leader>dB` | Conditional breakpoint |
| `F5` | Start Debug/Continue |
| `F10` | step over |
| `F11` | step into |
| `S-F11` | step out |
| `<leader>dx` | Stop debugging |
| `<leader>du` | Debug panels (Variables/Watch/Stack) |
| `<leader>de` | evaluate the expression under the cursor (in visual: selection) |
| `<leader>dr` | REPL |

Panels open automatically when debugging: variables, stack frames, breakpoints and preview.

### Ready scenarios (Node/TS/Next/Express/Nest)

after `F5` You have these options:

1. **Launch current file** - Run open file with inspect
2. **Attach to :9229** — Connecting to the server being debugged (eg `npm run dev` that with `--inspect` Up — Next/Nest ditto)
3. **npm run dev (debug)** — himself dev with `--inspect-brk` raises

> For React in the browser: dev server with `<leader>rd` Bring it up, then attach it to the node process, or add Chrome debug separately (Chapter 15).

## Tests

The fastest way for now: `<leader>rr` → Selection `test`. (Added in future versions of neotest — Chapter 15)

Next: [Chapter 10 - Theme and appearance](10-themes.md)
