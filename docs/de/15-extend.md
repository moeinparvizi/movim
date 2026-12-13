# Kapitel 15 – Anpassung und Entwicklung

Konfigurationsstruktur:

```
~/.config/nvim/
├── init.lua              # نقطه ورود
├── keymap/persian.vim    # چیدمان فارسی
├── lua/
│   ├── config/
│   │   ├── options.lua   # تنظیمات پایه
│   │   ├── keymaps.lua   # کلیدهای سراسری
│   │   ├── autocmds.lua  # رخدادها (ذخیره خودکار LocalHistory و...)
│   │   ├── theme.lua     # سیستم تم
│   │   └── lazy.lua      # بوت‌استرپ lazy.nvim
│   ├── utils/            # ماژول‌های اختصاصی (git, runner, local_history, ...)
│   └── plugins/          # هر پلاگین یک فایل
└── docs/                 # همین آموزش
```

## Neues Plugin hinzufügen

Erstellen Sie eine Datei `lua/plugins/my-plugin.lua`:

```lua
return {
  "نام-کاربر/پلاگین",
  keys = {
    { "<leader>mz", function() print("hi") end, desc = "My thing" },
  },
  opts = {}, -- تنظیمات پلاگین
}
```

Weiter: `:Lazy sync`. all – lazy.nvim findet sich selbst (weil `import = "plugins"` ist).

## Fügen Sie eine Tastenkombination hinzu

Wenn es sich nicht um ein spezielles Plugin handelt → `lua/config/keymaps.lua`:

```lua
vim.keymap.set("n", "<leader>zz", "<cmd>Telescope oldfiles<CR>", { desc = "Recent" })
```

`desc` Achten Sie darauf, so zu schreiben, dass ersichtlich ist, in welcher Tonart.

## Thema hinzufügen

```lua
-- lua/plugins/themes.lua یک خط اضافه کنید:
{ "نام-کاربر/تم", lazy = false, priority = 800, opts = {} },
```

als nächstes `<leader>ut` - Es erscheint in der Liste und bleibt bestehen.

## Eine neue Sprache hinzufügen (z. B. Go)

1. Parser: An `ensure_installed` in `lua/plugins/treesitter.lua` hinzufügen: `"go"`
2. Server: auf zwei Listen in `lua/plugins/lsp.lua` hinzufügen: `"gopls"` (sowohl in mason-lspconfig als auch in table `servers`)
3. Formatierer: In `lua/plugins/format-lint.lua`: `go = { "gofmt" }`
4. `:Lazy sync` Und beim Öffnen von nvim – Mason installiert sich selbst

## Einstellungen für ein Projekt

Im Stammverzeichnis der Projektdatei `.nvim.lua` Bauen:

```lua
-- فقط همین پروژه
vim.opt.shiftwidth = 4
vim.b.my_flag = true
```

Das erste Mal fragt Nvim: „Vertrauen Sie?“ (`exrc` aktiv)

## Ändern Sie den Debugger (z. B. Chrome für React).

in `lua/plugins/dap.lua` hinzufügen:

```lua
dap.adapters.chrome = {
  type = "executable",
  command = "node",
  args = { os.getenv("HOME") .. "/.local/share/nvim/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js", "${port}" },
}
dap.configurations.javascriptreact = {
  { type = "chrome", request = "attach", name = "Attach Chrome", port = 9222, webRoot = "${workspaceFolder}" },
}
```

Chrom mit `--remote-debugging-port=9222` offen

## Aktualisieren

- `:Lazy` → `U` (Alle Plugins aktualisieren)
- `:Mason` → Server aktualisieren
- `:TSUpdate` - Parser-Update
- Laden Sie die neueste Konfigurationsversion herunter: `cd ~/.config/nvim && git pull`

Weiter: [Kapitel 16 – Fehlerbehebung](16-troubleshooting.md)
