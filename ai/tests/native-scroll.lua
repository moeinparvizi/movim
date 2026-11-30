local api = vim.api
vim.opt.runtimepath:prepend(vim.fn.getcwd() .. '/ai')
local fixture = vim.fn.tempname()
vim.fn.mkdir(fixture, 'p')
vim.cmd.cd(vim.fn.fnameescape(fixture))
local native = require('movim_ai.native')
native.setup()
vim.o.lines, vim.o.columns = 45, 130
local cwd = vim.fn.getcwd()
local safe = '--' .. cwd:gsub('^[/\\]', ''):gsub('[/\\:]', '-') .. '--'
local dir = vim.fn.stdpath('state') .. '/movim-ai/chatgpt/sessions/' .. safe
vim.fn.mkdir(dir, 'p')
local stamp = '2026-11-30T20:00:00.000Z'
local lines = { vim.json.encode({ type = 'session', version = 3, id = 'synthetic', cwd = cwd, timestamp = stamp }) }
local previous = vim.NIL
for idx = 1, 80 do
  local id = ('%08x'):format(idx)
  table.insert(lines, vim.json.encode({ type = 'message', id = id, parentId = previous, timestamp = stamp,
    message = { role = 'user', content = ('scroll-probe-%03d'):format(idx), timestamp = 1796068800000 } }))
  previous = id
end
vim.fn.writefile(lines, dir .. '/synthetic.jsonl')
native.open('fixed-composer')
local buf = api.nvim_get_current_buf()
local function screen()
  return table.concat(api.nvim_buf_get_lines(buf, 0, -1, false), '\n')
end
assert(vim.wait(20000, function() return screen():find('fixed%-composer') and screen():find('scroll%-probe%-080') end), 'chat resume failed')
local initial = screen():match('scroll%-probe%-(%d+)')
local win = api.nvim_get_current_win()
local pos = api.nvim_win_get_position(win)
vim.fn.getmousepos = function() return { winid = win, screenrow = pos[1] + 6, screencol = pos[2] + 9 } end
local wheel = vim.fn.maparg('<ScrollWheelUp>', 't', false, true).callback
for _ = 1, 12 do wheel() end
assert(vim.wait(5000, function()
  local first = screen():match('scroll%-probe%-(%d+)')
  return first and tonumber(first) < tonumber(initial) and screen():find('fixed%-composer')
end), 'wheel did not move the transcript independently: first=' .. initial .. ' now=' .. tostring(screen():match('scroll%-probe%-(%d+)')) .. ' draft=' .. tostring(screen():find('fixed%-composer')))
print('PASS restored long Pi session, scrolled transcript, kept composer visible')
