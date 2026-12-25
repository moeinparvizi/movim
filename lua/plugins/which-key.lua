-- which-key — popup cheat-sheet for every keybinding group
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    delay = function(ctx)
      return ctx.plugin and 0 or 400
    end,
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Show shortcuts for this buffer",
    },
  },
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)
    wk.add({
      { "g", group = "Go to / navigate / edit", mode = { "n", "x", "o" } },
      { "z", group = "Folds / scroll / spelling", mode = { "n", "x" } },
      { "[", group = "Previous item", mode = { "n", "x", "o" } },
      { "]", group = "Next item", mode = { "n", "x", "o" } },
      { "<C-w>", group = "Manage windows" },
      { "<leader>a", group = "AI: chat / edit / attach line" },
      { "<leader>a", group = "AI: edit / attach selection", mode = "x" },
      { "<leader>c", group = "Format / surround selection", mode = "x" },
      { "<leader>d", group = "Evaluate selection", mode = "x" },
      { "<leader>D", group = "Compare selection with clipboard", mode = "x" },
      { "<leader>g", group = "Git: stage / reset selection", mode = "x" },
      { "<leader>gh", group = "Stage / reset selection", mode = "x" },
      { "<leader>t", group = "Terminal / tests" },
      { "<leader>x", group = "Problems / symbols / TODOs" },
      { "<leader>b", group = "Buffer" },
      { "<leader>c", group = "Code / LSP" },
      { "<leader>d", group = "Debug (DAP)" },
      { "<leader>D", group = "Diff with clipboard" },
      { "<leader>f", group = "Find files / search text" },
      { "<leader>f", group = "Search using selection", mode = "x" },
      { "<leader>g", group = "Git" },
      { "<leader>gh", group = "Git hunk" },
      { "<leader>h", group = "History" },
      { "<leader>k", group = "Bookmarks" },
      { "<leader>m", group = "Multiple cursors", mode = { "n", "x" } },
      { "<leader>r", group = "Run / tasks / services" },
      { "<leader>s", group = "Search / replace / commands" },
      { "<leader>u", group = "Display / themes / updates" },
      { "<leader>w", group = "Window" },
      { "<leader>q", group = "Workspace / quit" },
    })
  end,
}
