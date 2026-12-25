local api = vim.api
vim.opt.runtimepath:prepend(vim.fn.getcwd() .. '/ai')
local archive = require('movim_ai.archive')
local folder = vim.fn.tempname()
archive.folder = function() return folder end
local replies = {
  { answer = 'It is one.' }, { replacement = 'number = 2' },
  { replacement = 'number = 3' }, { replacement = 'number = 4' },
}
local requests = {}
vim.system = function(_, opts, done)
  table.insert(requests, vim.json.decode(opts.stdin))
  done({ code = 0, stdout = vim.json.encode(replies[#requests]) })
end
require('movim_ai.native').setup()
local source = api.nvim_get_current_buf()
api.nvim_buf_set_lines(source, 0, -1, false, { 'number = 1' })
local function send(text)
  api.nvim_buf_set_lines(0, 0, -1, false, { text })
  vim.fn.maparg('<CR>', 'i', false, true).callback()
  assert(vim.wait(1000, function()
    local win = require('movim_ai.right').visible()
    return win and api.nvim_buf_get_lines(api.nvim_win_get_buf(win), 0, 1, false)[1]:find('Waiting', 1, true) == nil
  end))
  assert(api.nvim_buf_get_lines(source, 0, 1, false)[1] == 'number = 1')
end
vim.cmd('AISelection')
send('What is the number?')
assert(api.nvim_win_get_config(0).relative == 'win')
local box = api.nvim_get_current_win()
local panel = require('movim_ai.right').visible()
api.nvim_win_set_width(panel, 30)
vim.cmd('doautocmd WinResized')
assert(api.nvim_win_get_width(box) == api.nvim_win_get_width(panel) - 2)
api.nvim_buf_set_lines(0, 0, -1, false, { 'draft' })
require('movim_ai.native').toggle()
assert(vim.wait(1000, function() return not api.nvim_win_is_valid(box) end))
require('movim_ai.native').toggle()
assert(vim.wait(1000, function() return #api.nvim_list_wins() == 3 end))
vim.fn.maparg('i', 'n', false, true).callback()
assert(api.nvim_get_current_line() == 'draft')
send('Change it to two')
assert(requests[2].history[1].reply == 'It is one.')
assert(vim.b.pi_review)
vim.fn.maparg('i', 'n', false, true).callback()
send('Make it three instead')
assert(requests[3].selection == 'number = 1' and requests[3].history[2].reply == 'number = 2')
vim.fn.maparg('n', 'n', false, true).callback()
assert(api.nvim_buf_get_lines(source, 0, 1, false)[1] == 'number = 1')
vim.fn.maparg('i', 'n', false, true).callback()
send('Try four')
vim.fn.maparg('y', 'n', false, true).callback()
assert(api.nvim_buf_get_lines(source, 0, 1, false)[1] == 'number = 4')
assert(not vim.b.pi_review)
local root = vim.fn.tempname()
vim.fn.mkdir(root, 'p')
vim.cmd.cd(root)
vim.fn.writefile({ 'const a = 1;', 'keep', 'const b = 2;' }, 'first.js')
vim.fn.writefile({ 'const c = 3;' }, 'second.js')
vim.cmd('edit first.js')
local first = api.nvim_get_current_buf()
replies[5] = { replacement = 'const a = 4;\nkeep\nconst b = 5;',
  files = { { path = 'second.js', replacement = 'const c = 6;' } } }
vim.cmd('1,3AISelection')
local select, input = vim.ui.select, vim.ui.input
vim.ui.select = function(items, _, done) done(items[2], 2) end
vim.ui.input = function(_, done) done('second.js') end
vim.fn.maparg('<C-g>', 'i', false, true).callback()
vim.ui.select, vim.ui.input = select, input
api.nvim_buf_set_lines(0, 0, -1, false, { 'Edit both files' })
vim.fn.maparg('<CR>', 'i', false, true).callback()
assert(vim.wait(1000, function() return vim.b.pi_review end))
assert(requests[5].files[1].path == 'second.js')
assert(api.nvim_get_current_buf() ~= first)
vim.ui.select = function(items, _, done) done(items[2], 2) end
vim.fn.maparg('s', 'n', false, true).callback()
vim.ui.select = select
vim.fn.maparg('y', 'n', false, true).callback()
assert(api.nvim_buf_get_lines(first, 0, 1, false)[1] == 'const a = 4;')
assert(api.nvim_buf_get_lines(first, 2, 3, false)[1] == 'const b = 2;')
assert(api.nvim_buf_get_lines(vim.fn.bufnr('second.js'), 0, 1, false)[1] == 'const c = 6;')
vim.cmd('AIUndo')
assert(api.nvim_buf_get_lines(first, 0, 1, false)[1] == 'const a = 1;')
assert(api.nvim_buf_get_lines(vim.fn.bufnr('second.js'), 0, 1, false)[1] == 'const c = 3;')
print('PASS inline conversation, revision, rejection and approval')
