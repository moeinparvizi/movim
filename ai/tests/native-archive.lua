vim.opt.runtimepath:prepend(vim.fn.getcwd() .. '/ai')
local right = require('movim_ai.right')
local native = require('movim_ai.native')
native.setup()
if arg[1] == 'write' then
  local entry = right.record('archive probe', 'selection · test:3')
  right.write(entry, 'Answer', { 'persisted answer' })
else
  vim.ui.select = function(items, _, done)
    for _, item in ipairs(items) do
      if item.prompt == 'archive probe' then return done(item) end
    end
    error('Saved request missing after restart')
  end
  vim.cmd('AIHistory')
  assert(vim.api.nvim_buf_get_lines(0, -2, -1, true)[1] == 'persisted answer')
  assert(vim.wo.winbar:find('Inline', 1, true))
  print('PASS restored inline answer after restart')
end
