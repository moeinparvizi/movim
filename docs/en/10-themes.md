# Chapter 10 - Theme and appearance

Notifications fade in and out slowly, and their animation rate is limited to 24 frames. If you want less movement, `vim.g.movim_reduce_motion = true` in `user.lua` put and open the program again; Notifications are displayed without animation. This option does not affect the terminal's own animations or custom plugins.

## Default theme: TokyoNight

main theme **tokyonight-night** is (the same famous blue-purple color). It has four variants:

- `tokyonight-night` — main color (default)
- `tokyonight-moon` - Darker with warmer colors
- `tokyonight-storm` — Softer than night
- `tokyonight-day` - bright

## Theme selection (persists!)

| the key | work |
|---|---|
| `<leader>ut` or `:Themes` | Theme gallery with preview and installation |

Search for themes by typing the name and using the arrow keys or `Ctrl+j/k` Move between them.
The sample gallery code is compressed so that it can be seen fully in smaller windows.
Themes installed with `✓` are specified and previewed live on the editor when selected
they become For marked items `↓`, an approximate sample of colors is displayed;
`Enter` It installs and activates the theme with Git. `Enter` Activate it on the installed theme
does and `Esc` Goes back to the previous theme without saving. Installation requires Internet and Git.
To install another theme from GitHub, in the gallery `Ctrl+G` Click and name the reservoir in the form
`owner/repository` enter After installation, the gallery will open again to select the theme.

The confirmed selection is saved for the next run. The path of the settings file depends on the system
And the installation is different; To see it from `:echo stdpath('state')` use

Gallery In addition to installed themes, such as Dracula, Nordic, Everforest, VS Code
and shows the GitHub themes to install.

## UI components

| section | plugin | setting |
|---|---|---|
| Tabs bar | bufferline | With icon, number, diagnostic |
| status bar | lualine | Branch, gate changes, errors, Farsi typing status! |
| Gutter icons | gitsigns + diagnostic | |
| Indentation lines | indent-blankline | Guide line + highlight scope |
| Notifications | nvim-notify | Bottom right corner, history: `<leader>sn` |
| start page | dashboard | Logo + quick shortcuts |
| breadcrumbs | dropbar | The path of symbols above the window |

## Appearance tricks

| the key | work |
|---|---|
| `<leader>ul` | Relative numbers on/off |
| `<leader>uL` | On/off numbers |
| `<leader>uw` | wrap (good for Farsi text) |
| `<leader>us` | spell |
| `<leader>ui` | inlay hints |

Next: [Chapter 11 — TODO and bookmarks](11-todo-bookmarks.md)

## Restore the theme on another system

Before loading plugins, the built-in palette `movim` is executed; Therefore, the lack of internet or selected theme does not cause loss of basic colors. If no saved theme is available, TokyoNight will be used if installed, otherwise the built-in palette will be used. The previous selection is retained. The editor interface is English and the input indicator is Farsi `FA` is displayed.
