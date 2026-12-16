# Chapter 13 — Farsi support (very important!)

## Farsi typing inside the code — F9

Vim's internal keymap system is used: **Same layout as ISIRI 9147 standard** that your OS has; That is, the letters are where you are used to on your physical Persian keyboard (q/s/th/...).

| the key | work |
|---|---|
| `F9` (in insert mode) | Switch Farsi ↔ English — without leaving insert! The layout is ready from scratch. |
| `:PersianOn` / `:PersianOff` / `:PersianToggle` | command |
| status bar | When it is Farsi, `فارسی` It is shown in orange |

- `Shift+B` = **half distance** (ZWNJ) — right in the standard layout (Z Save? No, `b` = z and `Shift+b` = half space, according to Windows/Mac keyboard)
- `Shift+Space`... and the rest of the symbols (, % × ÷ and...) are also mapped according to the standard arrangement
- `Ctrl+^` is equivalent to F9 (Vim shortcut)
- In command line mode (after `:`) F9 also works

Important note: keymap is effective only in insert mode; movements (`j/k/w/b`, `dd`, `yy`...) are always in English - that is, you can edit in the middle of the Persian text as usual.

## Comparison with Webstorm solution

In Webstorm, the language switch is the OS keyboard switch (Cmd+Space on Mac). In Vim, Switch **Inside the editor** and the rest of the system remains in English — practically faster.

## Fast half distance anywhere

| the key | work |
|---|---|
| `Alt+Space` (in insert) | Direct insertion of ZWNJ even when the keymap is English |

## Display letters and terminal restrictions

movim enables the formatting of Persian letters in the text editor and saves the file with the original Unicode text. The terminal program itself selects the fonts and draws the final image; So no setting in Neovim can guarantee correct display on all terminals and fonts. If square or separate letters are displayed, use a font that has Persian characters and shapes or the fallback option of the terminal program. Persian and English mixed text may not be displayed like a word processor due to the limitation of Neovim bidirectional support.

The internal terminal panel shows the output of programs; The layout of F9 is for the editor. To type Farsi in shell, change the keyboard language of the operating system. The right-to-left display and formatting of shell output also depends on the running program and the host terminal.

### Display modification in code files

For common Persian expressions in left-right lines, movim automatically corrects the shape and display order of the letters. This display is temporary: the text, unicode order, search and cached content do not change. At the time of editing, the letter under the cursor is specified in its display place. with `:PersianDisplayToggle` or `Space uP` This display can be turned on or off.

Half-space, Common Arabic, Farsi numerals and commas are supported in phrases like "I'm going 12.50". The rendering selection is saved separately for each terminal type. Display correction is not applied to visual selection, diff, internal terminal and lines with direction control.

## font

Mobile font **DejaVuSansM Nerd Font Mono** It has both Nerd Font icons and Persian shapes. The new Windows installer installs it for the user; You must choose the same name in the font settings of the terminal program. Mac and Linux installers also install font files for the user; After installation, select the font in the terminal settings. Then open the terminal again.

If the terminal has the possibility of font mapping for Farsi characters, you can also choose a font like Vazirmatn for Farsi. For example in kitty:

```
font_family      JetBrainsMono Nerd Font
bold_font        auto
italic_font      auto
bold_italic_font auto
# fallback خودکار برای فارسی:
symbol_map U+0600-U+06FF,U+FB50-U+FDFF,U+FE70-U+FEFF Vazirmatn
```

After installing the font, check its exact name in the terminal settings. Fallback facilities are different in different terminal programs.

## Right-to-Left (RTL) text

- `Space ur` or `:setlocal rightleft!` changes the display direction of the current window; For Farsi writing, you can use it with `<leader>uw` Combine for wrap.
- For code, LTR is usually more appropriate. The direction of mixed Persian and English text may not be complete; This option does not change the content of the file.

## Search in Farsi text

`/` and `<leader>fg` and Specter work with full Persian UTF-8 text (ripgrep is unicode). only `smartcase` It has no effect on Farsi (no upper/lower case letters).

## Farsi scroll (spell).

`:setlocal spell spelllang=fa` — Persian dictionary (requires automatic download; `zg` add words).

Next: [Chapter 14 - Keys cheat sheet](14-keymaps-cheatsheet.md)

### Selection of Persian rendering manager

If the order of the letters is correct in the terminal, but the letters are seen separately, `:PersianRenderer shape` try the In this case, Neovim determines the shape of the letters and leaves the display order to the terminal.

in mode `editor`, modification of display in file, search input and terminal panel is enabled. Phrases like "Hello movim world" and "Version 2.0.5" are displayed without changing the original text. This mode does not replace the Persian font.

order `:PersianRenderer terminal` leaves text formatting and orientation to the terminal and disables movim display modification; This selection is saved for the next run. Only use it when the terminal actually has two-way rendering. To return to the movim demo modification, `:PersianRenderer editor` run the

Starting with iTerm2 3.6, movim uses iTerm2 for Persian shaping and text ordering by default. If **Enable support for right-to-left scripts** is off in iTerm2, run `:PersianRenderer editor`. A saved renderer choice takes precedence.

In Windows Terminal 1.18, the old DirectWrite mode with setting `"experimental.useAtlasEngine": false` In the profile, it can be accompanied by the status `terminal` be used To apply the rendering engine change, open a new instance of the profile. This setting is specific to the old engine; Do not assume its existence or support in new versions. Synchronizing the terminal rendering and rendering the text again in the editor can break the Farsi order. Selecting the font alone does not resolve this conflict.
