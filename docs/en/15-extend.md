# Chapter 15 - Customization and development

Configuration structure:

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

## Add new plugin

Create a file `lua/plugins/my-plugin.lua`:

```lua
return {
  "نام-کاربر/پلاگین",
  keys = {
    { "<leader>mz", function() print("hi") end, desc = "My thing" },
  },
  opts = {}, -- تنظیمات پلاگین
}
```

Next: `:Lazy sync`. all — lazy.nvim finds itself (because `import = "plugins"` is).

## Add a shortcut key

If it is not a special plugin → `lua/config/keymaps.lua`:

```lua
vim.keymap.set("n", "<leader>zz", "<cmd>Telescope oldfiles<CR>", { desc = "Recent" })
```

`desc` Be sure to write so that it can be seen in which-key.

## Add theme

```lua
-- lua/plugins/themes.lua یک خط اضافه کنید:
{ "نام-کاربر/تم", lazy = false, priority = 800, opts = {} },
```

next `<leader>ut` - It appears in the list and persists.

## Add a new language (eg Go)

1. Parser: To `ensure_installed` in `lua/plugins/treesitter.lua` add: `"go"`
2. Server: to two lists in `lua/plugins/lsp.lua` add: `"gopls"` (both in mason-lspconfig and table `servers`)
3. Formatter: In `lua/plugins/format-lint.lua`: `go = { "gofmt" }`
4. `:Lazy sync` And opening nvim — Mason installs itself

## Settings for a project

In the root of the project file `.nvim.lua` Build:

```lua
-- فقط همین پروژه
vim.opt.shiftwidth = 4
vim.b.my_flag = true
```

The first time nvim asks do you trust? (`exrc` active)

## Change the debugger (e.g. Chrome for React)

in `lua/plugins/dap.lua` add:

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

Chrome with `--remote-debugging-port=9222` open

## Update

- `:Lazy` → `U` (update all plugins)
- `:Mason` → Update servers
- `:TSUpdate` - Parsers update
- Download the latest config version: `cd ~/.config/nvim && git pull`

Next: [Chapter 16 — Troubleshooting](16-troubleshooting.md)
