# Chapter 16 — Troubleshooting

## Are the icons square?

Nerd Font is not installed or the terminal does not use it.
`brew install --cask font-jetbrains-mono-nerd-font` and change the terminal font.

## Farsi is rendered separately/broken?

The problem is the terminal, not nvim. Use kitty or WezTerm or iTerm2 (Chapter 13).

## LSP not working after initial installation?

```vim
:Mason          " vtsls و angularls نصب‌اند؟ اگر نه: MasonInstall vtsls angularls
:checkhealth
:LspInfo        " آیا سرور به فایل attach شده؟
```

The first run will take a while (Mason is downloading). Wait and reopen nvim.

## Autocomplete didn't come?

`:Lazy` — See blink.cmp status (must be installed). `:checkhealth blink` There is also

## "Smart money" did not show the conflict?

Make sure you are in the git root (`:pwd`). A network/access error comes in the notification. If rebase remains incomplete: `:Gabort` Returns are safe.

## lazygit won't open?

Start with `movim` and check `:echo exepath('lazygit')`. If the path is empty, rerun the Movim installer. Git is also required for `Space gg`.

## Fold not working / all fold?

`zR` open all; `zM` close all If ufo fails to load: `:Lazy` → nvim-ufo → status.

## Terminal punch (Ctrl+Click and Alt+Click) not working?

Some terminals swallow these events themselves:
- **kitty**: Default is OK. If Ctrl+Click is to open the URL, `mouse_map left press ...` check the
- **iTerm2**: Excellent (Default). Ctrl+Click = link possible; Do not bind to it in Settings → Pointer.
- **WezTerm**: `mouse_bindings` check the

## Debug did not start?

`:Mason` → `js-debug-adapter` be installed For Attach: Server with `--inspect`/`--inspect-brk` is up (port 9229).

## Is LocalHistory empty?

Snapshots after each `:w` are taken New file? Save first. Route: `:lua print(vim.fn.stdpath('state'))` → folder `local-history`.

## The theme could not be saved?

`<leader>ut` → Enter on the theme → File `~/.local/state/nvim/colorscheme.txt` The theme name should be:
`:lua print(io.open(vim.fn.stdpath('state')..'/colorscheme.txt'):read('a'))`

## Full reset

```bash
mv ~/.config/nvim ~/.config/nvim.broken
git clone https://github.com/moeinparvizi/movim.git ~/.config/nvim
rm -rf ~/.local/share/nvim ~/.local/state/nvim   # پاک کردن پلاگین‌ها (اختیاری، سنگین است)
nvim
```

## "Query error ... Invalid node type" error when opening the file?

The error text usually looks like this: `Invalid node type "static_member_expression"` (or any other node).

**Reason:** Treesitter's compiled parsers are left on disk from an older config and are not compatible with plugin query files (usually in `~/.local/share/nvim/site/parser/`).

**Solution:**

```bash
# پارسرهای قدیمی را کنار بگذارید
mv ~/.local/share/nvim/site/parser ~/.local/share/nvim/site/parser.old-$(date +%Y%m%d)

# پارسرها را از نو با نسخهٔ درست کامپایل کنید
nvim --headless "+TSInstallSync! angular python javascript tsx typescript" +qa
nvim   # بعد باز کردن فایل، دیگر خطا نمی‌بینید
```

A quick check that all queries are healthy `fails=0` print):

```bash
nvim --headless "+lua vim.defer_fn(function() local f=0 for _,l in ipairs({'javascript','typescript','tsx','angular','python','lua'}) do if not pcall(vim.treesitter.query.get,l,'highlights') then f=f+1 print('FAIL '..l) end end print('fails='..f) vim.cmd('qa') end, 4000)"
```

## Diagnostic tools

```vim
:checkhealth         " سلامت کل سیستم
:Lazy                " وضعیت پلاگین‌ها (خطاها قرمز)
:Mason               " نصب/وضعیت ابزارها
:messages            " لاگ پیام‌ها
:LspInfo             " سرورهای فایل جاری
:ConformInfo         " وضعیت فرمتر
:Notifications       " تاریخچه نوتیفیکیشن‌ها
```

Back to [List](README.md)
