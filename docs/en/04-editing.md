# Chapter 4 - Professional editing

## Multicursor (Ctrl+Click Webstorm)

By selecting a single word or text, its exact matches are highlighted in the same dim window; When the selection is finished, the highlight will be deleted. Ctrl+Click in normal mode and Insert adds or removes the cursor; If the terminal captures clicks for links, check the terminal's mouse settings.

Vertical and horizontal scrolling of the mouse preserves the editing and selection of the text, even if the cursor line leaves the screen. By continuing to type or move with the keyboard, the view will return to the editing place; By clicking on the visible text, you select the new location. `Ctrl+Click` It also adds a cursor after scrolling. Scrolling on the side window does not change the type focus.

The scrolled view stays in place when you pause after using the mouse wheel.

| the key | work |
|---|---|
| **Ctrl+Click** | Add a new cursor on the same point (exactly the same as the webstorm!) |
| `Ctrl+n` | Add the cursor to the next match of the word below the cursor (like Webstorm's Ctrl+G) |
| `Space m a` In Visual | Select all matches of the selected text in the visible part of the file |
| `Space m n` In Visual | Add next matching; Repeat to select multiple items |
| `Space m s` In Visual | Reject the current match and go to the next match |
| `Ctrl+Down` / `Ctrl+Up` | Add a line up/down cursor (Alt+Shift+Click webstorm) |
| `Esc` | Back to single cursor |

Now whatever you type/delete is applied to all cursors at the same time. It is faster than LSP to rename simple variables; for intelligent rename (such as Shift+F6) from `<S-F6>` Use Chapter 6.

To replace text, first with `v` Select it, then `Space m a` or
`Space m n` hit then with `c` Enter new text. Accurate matches and
are sensitive to the capitalization of letters; The selection must be on one line. `Esc` From edit mode
It goes out and `Esc` The second removes the extra cursors.

## Flash — light jump inside the file

| the key | work |
|---|---|
| `s` + 2 letters | Jump anywhere in open files (labeled) |
| `S` | Smart selection of Treesitter node |
| `r` (in operator mode) | Remote operations: eg `yr`+destination = yank from destination |
| `/` | Normal search, but with jump labels |

Fast work cycle: `d` to remove? no — `ds`+ destination Copy? `ys`+ destination

## Commenting (Ctrl+/ and Ctrl+Shift+/ Webstorm)

| the key | work |
|---|---|
| `gcc` | Comment/uncomment the current line |
| `gc` + Motion | Comment range: `gcap` = whole paragraph, `gcG` = to the end of the file |
| `gc` In Visual | Selection comment |

Smart is: in JSX of `{/* */}` and in `<script>` from `//` And in HTML from `<!-- -->` It uses itself (ts-context-commentstring).

## Surround — Management of brackets and quotation marks

| the key | work |
|---|---|
| `sa` + object + character | Add: `saiw"` → the word in quotation marks; `saa)` |
| `sd` + character | remove around: `sd"` |
| `sr` + old + new | Replacement: `sr")` → Quotation marks are enclosed in parentheses |
| `sh` / `sf` / `sF` | Highlight / Find around |

Everyday use: `cs` is not `sr` It is — it sticks after a day!

## align

- `ga` + Character in Visual: `=`Ha or `:`Aligns multiple lines (mini.align, interactive).

## HTML/JSX tags

- nvim-ts-autotag: the tag you close `</div>` comes automatically; and **rename changes the opening tag and the closing tag**.
- emmet_ls: Write in insert mode `div.container>ul>li*3` and then `Ctrl+y ,` (server dependent) — HTML is generated.

## Moving lines (Alt+Shift+Up/Down Webstorm)

| the key | work |
|---|---|
| `J` / `K` In Visual | Selectable lines up/down |

## More bases

| the key | work |
|---|---|
| `Ctrl+a` / `Ctrl+x` | Increase/decrease the number under the cursor |
| `~` | Change uppercase/lowercase letters |
| `gU` / `gu` / `g~` + Motion | uppercase / lowercase / vice versa |
| `>` / `<` In Visual | indentation |
| `J` | Paste the next line |
| `za` / `zo` / `zc` | Open/Close Fold (Chapter 12) |

Next: [Chapter 5 — File and Search](05-file-navigation.md)
