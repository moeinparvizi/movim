for _, name in ipairs({ 'AIChat', 'AILogin', 'AISelection', 'AIAttach' }) do
  assert(vim.fn.exists(':' .. name) == 2, name .. ' missing')
end
vim.cmd('enew!')
vim.api.nvim_buf_set_lines(0, 0, -1, false, { 'source' })
local source = vim.api.nvim_get_current_buf()
vim.cmd('AISelection')
assert(vim.api.nvim_win_get_config(0).relative == 'win')
vim.api.nvim_win_close(0, true)
assert(vim.api.nvim_buf_get_lines(source, 0, -1, false)[1] == 'source')
print('PASS installed Pi commands and inline input')
vim.cmd('qa!')
