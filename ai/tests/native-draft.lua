vim.opt.runtimepath:prepend(vim.fn.getcwd() .. '/ai')
require('movim_ai.native').setup()
vim.o.lines, vim.o.columns = 50, 110
vim.api.nvim_buf_set_lines(0, 0, -1, false, { 'movim-draft-probe' })
vim.cmd('AIAttach')
local buf = vim.api.nvim_get_current_buf()
assert(vim.bo[buf].buftype == 'terminal')
local function contents() vim.cmd('redraw'); return table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, false), '\n') end
local appeared = vim.wait(20000, function() return contents():find('movim%-draft%-probe') ~= nil end, 80)
assert(appeared, 'Pi draft not displayed: ' .. vim.trim(contents()):sub(-1200))
print('PASS selected text appears in the real Pi terminal draft')
