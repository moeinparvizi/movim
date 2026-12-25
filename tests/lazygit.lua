local root = vim.fn.fnamemodify(debug.getinfo(1, 'S').source:sub(2), ':p:h:h')
if not vim.env.MOVIM_LAZYGIT_CHILD then
  local child = vim.fn.jobstart({ vim.v.progpath, '--embed', '--clean' }, {
    rpc = true, env = { MOVIM_LAZYGIT_CHILD = '1' },
  })
  assert(child > 0)
  vim.rpcrequest(child, 'nvim_ui_attach', 120, 40, { rgb = true })
  local ok, err = pcall(function()
    vim.rpcrequest(child, 'nvim_exec_lua',
      'vim.o.runtimepath = ...; dofile(' .. string.format('%q', root .. '/tests/lazygit.lua') .. ')',
      { vim.o.runtimepath })
    assert(vim.wait(15000, function()
      return vim.rpcrequest(child, 'nvim_exec_lua', 'return _G.lazygit_opened()', {})
    end, 100), 'Space gg failed to render LazyGit')
  end)
  vim.fn.jobstop(child)
  assert(ok, err)
  print('Space gg passed')
  vim.cmd('qa!')
end
vim.opt.rtp:prepend(root)
vim.g.mapleader = ' '
local spec = require('plugins.toggleterm')
spec.opts.close_on_exit = false
spec.config(nil, spec.opts)
for _, mapping in ipairs(spec.keys) do
  if mapping[1] == '<leader>gg' then
    vim.keymap.set('n', mapping[1], mapping[2], { desc = mapping.desc })
  end
end
local repo = vim.fn.tempname()
vim.fn.mkdir(repo, 'p')
assert(vim.system({ 'git', 'init', repo }):wait().code == 0)
vim.cmd.cd(repo)
require('utils.workspace').root = repo
local executable = vim.fn.exepath('lazygit')
assert(executable ~= '', 'Missing LazyGit')
local version = vim.system({ executable, '--version' }, { text = true }):wait()
assert(version.code == 0 and version.stdout:find('version=0.68.0', 1, true), version.stdout)
vim.api.nvim_feedkeys(' gg', 'mx', false)
function _G.lazygit_opened()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].buftype == 'terminal' then
      local text = table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, false), '\n')
      if text:find('Status', 1, true) and text:find('Branches', 1, true) then return true end
    end
  end
end
