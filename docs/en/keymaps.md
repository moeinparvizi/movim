# Adapting WebStorm shortcuts to movim

comparison reference, [The official WebStorm default shortcut card for Windows and Linux](https://resources.jetbrains.com/storage/products/webstorm/docs/WebStorm_ReferenceCard_Windows_Linux.pdf) is In movim, the Leader key is the same **Space** is Sending key combinations depends on the capabilities of the terminal; Some terminals do not recognize Ctrl+Shift, Alt or Shift with F keys from simpler combinations. In this case, use the "Alternate" column. Pressing Shift again is not available as a separate event in the terminal.

## Matching table

| work | WebStorm shortcut | movim shortcut | mode | substitute | Prerequisite or limitation |
|---|---|---|---|---|---|
| Search everywhere | Shift twice | Separate browsers | Normal | `Space ff` / `fg` / `sc` / `sS` | It does not have unified results |
| Find the file | `Ctrl+Shift+N` | `Ctrl+Shift+N` | Normal، Insert | `Space ff` | The terminal must send the key |
| Parameter information | `Ctrl+P` | `Ctrl+P` | Normal، Insert | `:lua vim.lsp.buf.signature_help()` | Requires LSP |
| Symbol documentation | `Ctrl+Q` | `Ctrl+Q` | Normal، Insert | `K` | The terminal may receive Ctrl+Q |
| Find command | `Ctrl+Shift+A` | `Ctrl+Shift+A` | Normal، Insert | `Space sc` | Telescope commands; Not all IDE settings |
| Project search | `Ctrl+Shift+F` | `Ctrl+Shift+F` | Normal، Insert | `Space fg` | Requires ripgrep |
| Recent files | `Ctrl+E` | `Ctrl+E` | Normal، Insert | `Space fr` | Overrides Vim's default scrolling behavior |
| Next or previous error | `F2` / `Shift+F2` | `]d` / `[d` | Normal | `Shift+F2` for the former | requires diagnostics; F2 is rename in movim |
| Action according to the code | `Alt+Enter` | `Alt+Enter` | Normal، Insert | `Space ca` | Requires LSP support |
| name change | `Shift+F6` | `Shift+F6` / `F2` | Normal، Insert | `Space cr` / `:RenameSymbol` | Semantic renaming through the language server |
| Find uses | `Alt+F7` | `Alt+F7` | Normal، Insert | `gr` | LSP referrals |
| Go to definition | `Ctrl+B` | `Ctrl+B` | Normal، Insert | `gd` | Replaces page-up behavior in Vim |
| Type implementation/definition | `Ctrl+Alt+B` / `Ctrl+Shift+B` | The same combinations | Normal، Insert | `gi` / `gy` | Requires language server support |
| File structure | `Ctrl+F12` | `Ctrl+F12` | Normal، Insert | `Space ss` | LSP symbols |
| Continuation of debugging | `F9` | `F9` | Normal | `F5` | F9 in Insert changes the Farsi input |
| Next step / entering the function | `F8` / `F7` | `F8` / `F7` | Normal، Insert | `F10` / `F11` | Debug adapter required |
| Exit function / breakpoint | `Shift+F8` / `Ctrl+F8` | The same combinations | Normal، Insert | `Shift+F11` / `Space db` | Dependent on terminal support |
| Sort imports | `Ctrl+Alt+O` | `Space so` | Normal | `Space cA` | Need server support |
| Run test near / file / collection | `Ctrl+Shift+F10` or project setting | `Space tn` / `tf` / `tT` | Normal | `Space rr` For the project script | Jest or Vitest; Read the test guide |

## Key modes and interactions

IDE keys in Insert mode first return to Normal. with `Esc` to Normal and with `i` Go to Insert. To exit terminal mode `Ctrl+\` And then `Ctrl+N` hit `j` and `k` They move on the display lines. `n`، `N` and `Ctrl+D/U` The view is centered again. `Q` is inactive; In visual selection, `J/K` Lines are moved and paste preserves the register.

`Ctrl+H/J/K/L` They move between windows. `Ctrl+B` It goes to the icon prompt and is no longer Vim's default page-up. To see active shortcuts, `Space sk` or `:Telescope keymaps` run the On older terminals, Ctrl+Shift may be the same as Ctrl; Use space alternatives.

To disable the WebStorm key layer, before loading `config.keymaps` Put this setting:

```lua
vim.g.webstorm_keymaps = false
```

For the daily table of all keys, [Complete cheat sheet](14-keymaps-cheatsheet.md) and for testing and debugging, [Practical implementation guide](run-debug-test.md) read the
