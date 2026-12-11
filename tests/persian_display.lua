vim.opt.rtp:prepend(vim.fn.getcwd())
local display = require("utils.persian_display")
local function same(actual, expected)
  assert(vim.deep_equal(actual, expected), vim.inspect(actual) .. " ~= " .. vim.inspect(expected))
end

local source = "const a = 'سلام دنیا'; const b = 'خطا';"
local runs = display.runs(source)
assert(#runs == 2)
same(source:sub(runs[1].start_col + 1, runs[1].end_col), "سلام دنیا")
same(runs[1].text, "ﺎﯿﻧﺩ ﻡﻼﺳ")
same(runs[2].text, "ﺎﻄﺧ")
same(display.runs("return 'می‌روم';")[1].text, "ﻡﻭﺭﯽﻣ")
same(display.runs("return 'فارسی ۱۲۳';")[1].text, "۱۲۳ ﯽﺳﺭﺎﻓ")
same(display.runs("مبلغ ۱۲٫۵۰")[1].text, "۱۲٫۵۰ ﻎﻠﺒﻣ")
same(display.runs("نسخه 2.0.5")[1].text, "2.0.5 ﻪﺨﺴﻧ")
same(display.runs("سلام movim دنیا")[1].text, "ﺎﯿﻧﺩ movim ﻡﻼﺳ")
same(display.runs("دَر")[1].text, "ﺭﺩَ")
same(display.runs("const x = 1;"), {})
print("PASS: Persian visual forms, code boundaries and unsupported sequences")
display.setup()
vim.wo.wrap = true
vim.o.laststatus = 0
local sample = "x = 'می‌روم ۱۲۳';"
vim.api.nvim_buf_set_lines(0, 0, -1, false, {sample, "end"})
vim.api.nvim_win_set_cursor(0, {2, 0})
vim.cmd('redraw!')
local screen = {}
for col = 1, 45 do screen[#screen + 1] = vim.fn.screenstring(1, col) end
assert(table.concat(screen):find("۱۲۳ ﻡﻭﺭﯽﻣ", 1, true), vim.inspect(screen))
same(vim.api.nvim_buf_get_lines(0, 0, 1, true)[1], sample)
print("PASS: visible editor cells and unchanged Unicode source")
local function row_text(row)
  local cells = {}
  for col = 1, vim.api.nvim_win_get_width(0) do cells[col] = vim.fn.screenstring(row,col) end
  return table.concat(cells)
end
vim.api.nvim_win_set_cursor(0, {1, 5})
vim.cmd('redraw!')
assert(row_text(1):find("۱۲۳ ﻡﻭﺭﯽﻣ", 1, true))
vim.cmd('normal! iن')
vim.cmd('redraw!')
local edited = sample:gsub('می','نمی')
same(vim.api.nvim_get_current_line(), edited)
assert(row_text(1):find(display.runs(edited)[1].text, 1, true))
vim.wo.linebreak = false
local prefix = string.rep('x', vim.api.nvim_win_get_width(0)-2)
vim.api.nvim_buf_set_lines(0, 0, 1, false, {prefix .. 'کتبب'})
vim.cmd('redraw!')
assert(row_text(1):find('ﺘﮐ', 1, true),row_text(1))
assert(row_text(2):find('ﺐﺒ', 1, true),row_text(2))
print('PASS: live editing and multi-row Persian rendering')
for _, kind in ipairs({ 'prompt', 'terminal' }) do
  vim.cmd('enew!')
  if kind == 'terminal' then
    local channel = vim.api.nvim_open_term(0, {})
    vim.api.nvim_chan_send(channel, 'سلام دنیا')
    assert(vim.wait(1000, function() return vim.api.nvim_get_current_line():find('سلام دنیا', 1, true) end))
  else
    vim.bo.buftype = 'prompt'
    vim.api.nvim_buf_set_lines(0, 0, -1, false, { 'سلام دنیا' })
  end
  vim.cmd('redraw!')
  assert(row_text(1):find('ﺎﯿﻧﺩ ﻡﻼﺳ', 1, true), kind .. ': ' .. row_text(1))
end
vim.cmd("qa!")
