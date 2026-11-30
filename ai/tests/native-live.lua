vim.opt.runtimepath:prepend(vim.fn.getcwd() .. '/ai')
require('movim_ai.native').setup()
local archive = require('movim_ai.archive')
local path = archive.folder() .. '/model.json'
local previous = archive.read(path)
local picker = vim.ui.select
local selected
vim.ui.select = function(items, _, done)
  local settings = archive.read(vim.fn.stdpath('state') .. '/movim-ai/chatgpt/settings.json') or {}
  local preferred = (settings.defaultProvider or '') .. '/' .. (settings.defaultModel or '')
  selected = vim.list_contains(items, preferred) and preferred or items[2]
  done(selected)
end
vim.cmd('AIModel')
assert(vim.wait(15000, function() return selected ~= nil end), 'model picker missing')
vim.ui.select = picker
assert(archive.read(path).model == selected)
local source = vim.api.nvim_get_current_buf()
local source_win = vim.api.nvim_get_current_win()
vim.api.nvim_buf_set_lines(source, 0, -1, true, { 'left alone', 'number = 1', 'also untouched' })
vim.api.nvim_win_set_cursor(0, { 2, 0 })
vim.cmd('AISelection')
vim.api.nvim_buf_set_lines(0, 0, -1, false, { 'Replace 1 with 2. Keep everything else identical.' })
vim.fn.maparg('<CR>', 'i', false, true).callback()
assert(vim.wait(125000, function() return vim.b.pi_review == true end, 100), 'Inline proposal missing')
assert(vim.api.nvim_buf_get_lines(source, 1, 2, true)[1] == 'number = 1')
assert(vim.api.nvim_win_get_position(0)[2] > 0)
vim.fn.maparg('y', 'n', false, true).callback()
assert(vim.deep_equal(vim.api.nvim_buf_get_lines(source, 0, -1, true), { 'left alone', 'number = 2', 'also untouched' }))
vim.api.nvim_set_current_win(source_win)
vim.cmd('undo')
assert(vim.api.nvim_buf_get_lines(source, 1, 2, true)[1] == 'number = 1')
print('PASS live Pi inline change and undo (synthetic source)')
local snapshot = require('movim_ai.editor').capture(source, { 1, 0, 2, 0 }, 'line')
require('movim_ai.right').review(snapshot, 'discarded')
vim.fn.maparg('n', 'n', false, true).callback()
assert(vim.api.nvim_buf_get_lines(source, 1, 2, true)[1] == 'number = 1')
print('PASS proposal rejected without modifying source')
assert(require('movim_ai.right').visible() == vim.api.nvim_get_current_win())
vim.api.nvim_set_current_win(source_win)
vim.api.nvim_win_set_cursor(0, { 2, 0 })
vim.cmd('AISelection')
vim.api.nvim_buf_set_lines(0, 0, -1, false, { 'What number is assigned here? Answer with the number only. Do not edit.' })
vim.fn.maparg('<CR>', 'i', false, true).callback()
local answer = vim.api.nvim_get_current_buf()
assert(vim.wait(125000, function() return vim.api.nvim_buf_get_lines(answer, 0, 1, false)[1]:find('Answer') end, 100))
assert(table.concat(vim.api.nvim_buf_get_lines(answer, 4, -1, false)):find('1'))
require('movim_ai.native').toggle()
local select = vim.ui.select
vim.ui.select = function(items, _, done) done(items[1]) end
vim.cmd('AIHistory')
vim.ui.select = select
assert(vim.api.nvim_get_current_buf() == answer)
print('PASS live question, visible answer and session history')
if previous then archive.save(path, previous) else vim.fn.delete(path) end
