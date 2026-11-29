local editor = vim.fn.jobstart({ vim.v.progpath, '--embed', '--clean' }, { rpc = true })
local function call(method, ...) return vim.rpcrequest(editor, method, ...) end
local function lua(code, ...) return call('nvim_exec_lua', code, { ... }) end
local function wait_for(code)
  if not vim.wait(3000, function() return lua(code) end, 20) then
    error(code .. ': ' .. vim.inspect(lua("return {vim.fn.mode(), vim.bo.buftype, vim.fn.getmousepos(), vim.v.errmsg, vim.o.mouse}")))
  end
end
call('nvim_ui_attach', 90, 32, { rgb = true })
lua([[
  vim.opt.rtp:prepend(...)
  vim.o.mouse = 'a'
  vim.o.mousetime = 0
  require('config.keymaps')
  package.loaded['utils.workspace'] = { preference = function(_, default) return default end }
  require('utils.terminal_panel').new()
]], vim.fn.fnamemodify(debug.getinfo(1, 'S').source:sub(2), ':p:h:h'))
wait_for("return vim.fn.mode() == 't'")
local position = lua("return vim.fn.win_screenpos(0)")
local function click()
  for _, action in ipairs({ 'press', 'release' }) do
    call('nvim_input_mouse', 'left', action, '', 0, position[1] + 2, 8)
  end
end
click()
wait_for("return vim.fn.mode() == 't'")
for _, key in ipairs({ 'k', '<Up>' }) do
  call('nvim_input', '<C-w>' .. key)
  wait_for("return vim.bo.buftype ~= 'terminal'")
  click()
  wait_for("return vim.bo.buftype == 'terminal' and vim.fn.mode() == 't'")
end
call('nvim_input', 'echo movim-focus-test<CR>')
wait_for("return table.concat(vim.api.nvim_buf_get_lines(0, 0, -1, false), '\\n'):find('movim%-focus%-test')")
vim.fn.jobstop(editor)
print('PASS terminal mouse focus and window navigation')
