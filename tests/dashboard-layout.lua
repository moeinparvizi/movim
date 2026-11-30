local api = vim.api
vim.opt.runtimepath:prepend('.')
vim.opt.runtimepath:append('../.isolated/data/nvim-data/lazy/dashboard-nvim')
local spec = dofile('lua/plugins/session-dashboard.lua')[2]
spec.config(nil, spec.opts)
vim.o.lines, vim.o.columns = 45, 120
require('dashboard'):instance()
local function verify(win)
  local width, height = api.nvim_win_get_width(win), api.nvim_win_get_height(win)
  local first, last, row
  for index, line in ipairs(api.nvim_buf_get_lines(api.nvim_win_get_buf(win), 0, -1, false)) do
    if line:find('%S') then first, last = first or index, index end
    if line:find('Find file', 1, true) then
      row = index
      assert(math.abs(#line:match('^ *') - (width - #line)) <= 1, 'horizontal margins differ')
    end
  end
  assert(row and math.abs(first - 1 - (height - last)) <= 1, 'vertical margins differ')
end
local function settle()
  api.nvim_exec_autocmds('WinResized', {})
  vim.wait(40, function() return false end)
end
settle()
verify(api.nvim_get_current_win())
vim.cmd('vsplit')
vim.cmd('vertical resize 35')
settle()
for _, win in ipairs(api.nvim_tabpage_list_wins(0)) do verify(win) end
vim.cmd('belowright 8new')
settle()
for _, win in ipairs(api.nvim_tabpage_list_wins(0)) do
  if vim.bo[api.nvim_win_get_buf(win)].filetype == 'dashboard' then verify(win) end
end
vim.cmd('close')
settle()
verify(api.nvim_get_current_win())
print('PASS dashboard centering on startup, asymmetric splits and panel open/close')
