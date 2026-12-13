# Chapter 2 — Vim basics

WebStorm has one mode: you type or you take the mouse. Vim has three modes and that's where its power comes from:

| mode | What does he do? | How do you get into it? |
|---|---|---|
| **Normal** | Move, delete, copy — the king of modes | `Esc` |
| **Insert** | Type text | `i` `a` `o` |
| **Visual** | selection (like mouse drag) | `v` (character) / `V` (linear) / `Ctrl+v` (blocky) |

## Golden formula: operator + number + motion

```
[count][operator][motion]
```

| Operator | meaning |
|---|---|
| `d` | delete (delete → goes to register = cut) |
| `c` | change (delete + go to insert mode) |
| `y` | yank (copy) |
| `p` / `P` | paste after/before cursor |

| motion | meaning |
|---|---|
| `w` / `b` | Next / previous word |
| `e` / `ge` | End of next/current word |
| `0` / `$` | Start/end of line |
| `^` / `g_` | The first / last non-blank character of the line |
| `f` + x | jump to first x in line (`;` Next, `,` previous) |
| `t` + x | before the first x |
| `}` / `{` | Next/previous paragraph |
| `gg` / `G` | Start/end of file |
| `%` | Jump to parenthesis/bracket/bracket pairs |
| `*` / `#` | The word under the cursor in the file (next/previous) |

so `d2w` = Delete 2 words. `ci"` = change the content inside the quotation marks. `yap` = Copy the entire paragraph.

## TexObject — Vim's superpower

| object | meaning |
|---|---|
| `iw` / `aw` | word (internal / spaced) |
| `i"` `a"` | Inside quotation marks / with quotation marks |
| `i(` `a(` | In parentheses / with parentheses (same `ib`/`ab`) |
| `i{` `a{` | Inside the bracket (function body/block!) |
| `it` / `at` | HTML/JSX tag (content only / with tag) |
| `ih` | **hunk gate** (current block changes — with gitsigns) |

Actual example: cursor somewhere inside `console.log("hello")` is:
- `ci"` → The text inside the quotation marks is changed
- `da(` → Total `("hello")` It will be cleared
- `diw` → Only `log` It will be cleared

## Undo / Redo — Return to previous changes

| the key | work |
|---|---|
| `u` | undo |
| `Ctrl+r` | redo |
| `U` | Undo all changes of the last line |

because `undofile` active **The history remains even after closing nvim** (Like Webstorm's Local History).
To see the complete history graph: `<leader>hu` (Chapter 8).

## Search inside the file

| the key | work |
|---|---|
| `/متن` | Search forward |
| `?متن` | Search backward |
| `n` / `N` | Next / previous result (it will automatically be in the middle of the page) |
| `<leader>f/` | Fuzzy search in the current file |
| `Esc` | Delete highlight |

> search `/` This configuration is enhanced with flash: you see the letters of the results and jump with a letter.

## Fast movement with Flash (like AceJump / EasyMotion)

the key `s` Tap and type 2 letters of destination — in all matching places **All open pages** The label falls; Click the label to jump. It works in Visual mode (selection bypasses) and in Operator mode (`ds` destination dimension = delete from cursor to destination).

`S` (big) = Treesitter node selection: intelligently selects the function name, argument, tag, etc.

## Registers — Multiple clipboards

This config changes the system clipboard to the registry `"+` connected (`clipboard=unnamedplus`); That is, copy/paste is the same as the operating system.

| the key | work |
|---|---|
| `"+y` | Copy to system clipboard |
| `"ay` | Copy to register a (later `"ap`) |
| `"_d` | Delete without messing up the register (blackhole) |
| `:reg` | View all registers |
| `Ctrl+r` + letter | Enter the content of the register into the insert mode |

Note: paste on selection does not destroy the registry (in this config `p` in visual mode `"_dp` is).

## 10 minute workout

۱. Open a JS file. 2. `ci{` Try on a function block. 3. `s` + two letters to jump. 4. `u` and `Ctrl+r` hit several times. 5. `:help text-objects` Open (with `q` close).

Next: [Chapter 3 — Windows, Buffers, and Tabs](03-windows-buffers-tabs.md)
