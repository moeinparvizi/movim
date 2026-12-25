local api = vim.api
local M = {}

function M.attach(entry, send)
  local input = api.nvim_create_buf(false, true)
  local panel, box
  local function hide()
    if box and api.nvim_win_is_valid(box) then api.nvim_win_close(box, true) end
    box = nil
  end
  local function layout()
    if entry.finished or not panel or not api.nvim_win_is_valid(panel) or api.nvim_win_get_buf(panel) ~= entry.buf then
      return hide()
    end
    local width, height = api.nvim_win_get_width(panel), api.nvim_win_get_height(panel)
    if height < 8 or width < 12 then return hide() end
    local config = {
      relative = 'win', win = panel, anchor = 'SW', row = height, col = 0,
      width = width - 2, height = 3, border = 'rounded', style = 'minimal',
      title = ' Reply · Enter send · Esc back · Ctrl+G context ',
    }
    if vim.fn.strdisplaywidth(config.title) > config.width then config.title = ' Reply · Enter send ' end
    if vim.fn.strdisplaywidth(config.title) > config.width then config.title = ' Reply ' end
    if box and api.nvim_win_is_valid(box) then
      api.nvim_win_set_config(box, config)
    else
      box = api.nvim_open_win(input, false, config)
      vim.wo[box].wrap, vim.wo[box].linebreak = true, true
      vim.wo[box].winhighlight = 'NormalFloat:Normal,FloatBorder:Comment,FloatTitle:Title'
    end
    vim.wo[panel].scrolloff = 5
  end
  local function show()
    panel = vim.fn.bufwinid(entry.buf)
    if panel ~= -1 then layout() end
  end
  local function focus()
    if box and api.nvim_win_is_valid(box) then
      api.nvim_set_current_win(box)
      vim.cmd('startinsert!')
    end
  end
  local function back()
    vim.cmd('stopinsert')
    if panel and api.nvim_win_is_valid(panel) then api.nvim_set_current_win(panel) end
  end
  local function submit()
    local text = table.concat(api.nvim_buf_get_lines(input, 0, -1, false), '\n')
    if not text:match('%S') or entry.status == 'Waiting for Pi…' or entry.finished then return end
    back()
    api.nvim_buf_set_lines(input, 0, -1, false, { '' })
    send(text)
  end
  vim.keymap.set('n', 'i', focus, { buffer = entry.buf, desc = 'Reply to Inline conversation' })
  api.nvim_create_autocmd('BufEnter', { buffer = input, callback = function() vim.cmd('startinsert!') end })
  vim.keymap.set({ 'n', 'i' }, '<CR>', submit, { buffer = input, desc = 'Send follow-up' })
  vim.keymap.set('i', '<S-CR>', '<CR>', { buffer = input, desc = 'Insert newline' })
  vim.keymap.set({ 'i', 'n' }, '<C-g>', function()
    entry.inspect(table.concat(api.nvim_buf_get_lines(input, 0, -1, false), '\n'))
  end, { buffer = input, desc = 'Inspect and attach project context' })
  vim.keymap.set({ 'n', 'i' }, '<Esc>', back, { buffer = input, desc = 'Return to Inline response' })
  api.nvim_create_autocmd('BufWinEnter', { buffer = entry.buf, callback = function() vim.schedule(show) end })
  api.nvim_create_autocmd('BufWinLeave', { buffer = entry.buf, callback = function() vim.schedule(layout) end })
  local resize = api.nvim_create_autocmd({ 'WinResized', 'VimResized' }, { callback = function()
    if not api.nvim_buf_is_valid(entry.buf) then return true end
    layout()
  end })
  api.nvim_create_autocmd('BufWipeout', { buffer = entry.buf, once = true, callback = function()
    api.nvim_del_autocmd(resize)
    vim.schedule(function()
      hide()
      if api.nvim_buf_is_valid(input) then api.nvim_buf_delete(input, { force = true }) end
    end)
  end })
  show()
  entry.hide_composer = hide
  return function()
    if box and api.nvim_win_is_valid(box) and api.nvim_get_current_win() == panel then focus() end
  end
end
return M
