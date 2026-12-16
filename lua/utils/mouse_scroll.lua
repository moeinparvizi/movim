-- Neovim requires the active window cursor to remain visible. Scroll a passive
-- view of the same buffer instead, leaving the editing window and marks intact.
local M = {}
local api = vim.api
local views, by_window = {}, {}
local internal = false
local namespace = api.nvim_create_namespace('movim-mouse-scroll')
local function valid(win) return win and api.nvim_win_is_valid(win) end
local function in_window(win, fn)
  local ignored = vim.o.eventignore
  vim.o.eventignore = 'all'
  internal = true
  local ok, result = pcall(api.nvim_win_call, win, fn)
  internal = false
  vim.o.eventignore = ignored
  if not ok then error(result) end
  return result
end

local function close_view(saved, click)
  views[saved.source], by_window[saved.win] = nil, nil
  if click and valid(saved.win) and valid(saved.source) then
    local mouse = vim.fn.getmousepos()
    if mouse.winid == saved.win and mouse.line > 0 then
      local scrolled = in_window(saved.win, vim.fn.winsaveview)
      scrolled.lnum, scrolled.col = mouse.line, math.max(0, mouse.column - 1)
      in_window(saved.source, function() vim.fn.winrestview(scrolled) end)
    end
  end
  for _, bar in pairs(saved.bars) do
    if valid(bar) then api.nvim_win_close(bar, true) end
  end
  if valid(saved.win) then api.nvim_win_close(saved.win, true) end
  if saved.cursor then vim.o.guicursor = saved.cursor end
end

function M.close(click)
  for _, saved in ipairs(vim.tbl_values(views)) do close_view(saved, click) end
end

local function thumb(view, axis, size, total, offset)
  local bar = view.bars[axis]
  if total <= size or size < 2 then
    if valid(bar) then api.nvim_win_close(bar, true) end
    view.bars[axis] = nil
    return
  end
  local length = math.min(size - 1, math.max(1, math.floor(size * size / total)))
  local start = math.floor((size - length) * math.min(1, offset / (total - size)) + .5)
  local vertical = axis == 'vertical'
  local config = { relative = 'win', win = view.win, focusable = false, mouse = false,
    row = vertical and start or api.nvim_win_get_height(view.win) - 1,
    col = vertical and api.nvim_win_get_width(view.win) - 1 or start,
    width = vertical and 1 or length, height = vertical and length or 1, zindex = 41 }
  if valid(bar) then api.nvim_win_set_config(bar, config); return end
  local scratch = api.nvim_create_buf(false, true)
  vim.bo[scratch].bufhidden = 'wipe'
  config.style, config.noautocmd, config.border = 'minimal', true, 'none'
  bar = api.nvim_open_win(scratch, false, config)
  view.bars[axis] = bar
  vim.wo[bar].winhighlight = 'Normal:MovimScrollThumb,NormalFloat:MovimScrollThumb,EndOfBuffer:MovimScrollThumb'
  vim.wo[bar].winblend = 38
end

local function progress(view)
  local win = view.win
  local info = vim.fn.getwininfo(win)[1]
  local state = in_window(win, vim.fn.winsaveview)
  local height = api.nvim_win_get_height(win)
  thumb(view, 'vertical', height, api.nvim_buf_line_count(view.buf), state.topline - 1)
  local width = math.max(1, api.nvim_win_get_width(win) - info.textoff)
  local longest = 0
  if not vim.wo[win].wrap then
    for _, line in ipairs(api.nvim_buf_get_lines(view.buf, state.topline - 1, state.topline + height - 1, false)) do
      longest = math.max(longest, vim.fn.strdisplaywidth(line))
    end
  end
  thumb(view, 'horizontal', width, math.max(longest, width + state.leftcol), state.leftcol)
end

local function create(source)
  local position = vim.fn.win_screenpos(source)
  local winbar = vim.fn.getwininfo(source)[1].winbar or 0
  local buf = api.nvim_win_get_buf(source)
  local original = in_window(source, vim.fn.winsaveview)
  local win = api.nvim_open_win(buf, false, { relative = 'editor', row = position[1] - 1 + winbar,
    col = position[2] - 1, width = api.nvim_win_get_width(source), height = api.nvim_win_get_height(source),
    focusable = false, mouse = true, border = 'none', zindex = 40, noautocmd = true })
  for _, name in ipairs({ 'number', 'numberwidth', 'signcolumn', 'foldcolumn', 'foldenable', 'foldmethod',
    'foldexpr', 'foldtext', 'foldlevel', 'wrap', 'linebreak', 'breakindent', 'showbreak', 'list', 'listchars',
    'conceallevel', 'concealcursor', 'tabstop', 'winhighlight', 'statuscolumn' }) do
    pcall(function() vim.wo[win][name] = vim.wo[source][name] end)
  end
  vim.wo[win].winhighlight = 'NormalFloat:Normal,FloatBorder:Normal'
  vim.wo[win].winbar = ''
  vim.wo[win].relativenumber, vim.wo[win].cursorline, vim.wo[win].cursorcolumn = false, false, false
  vim.wo[win].scrolloff, vim.wo[win].sidescrolloff = 0, 0
  in_window(win, function() vim.fn.winrestview(original) end)
  local view = { source = source, win = win, buf = buf, position = api.nvim_win_get_cursor(source), bars = {} }
  views[source], by_window[win] = view, view
  -- Do not paint a cursor over unrelated text while its editing window is covered.
  if source == api.nvim_get_current_win() then
    view.cursor = vim.o.guicursor
    api.nvim_set_hl(0, 'MovimScrollCursor', { blend = 100, reverse = false })
    vim.o.guicursor = 'a:MovimScrollCursor/MovimScrollCursor-blinkon0'
  end
  return view
end

function M.scroll(key)
  local mouse = vim.fn.getmousepos()
  local target = mouse.winid
  if by_window[target] then target = by_window[target].source end
  if not valid(target) then return end
  local buf = api.nvim_win_get_buf(target)
  if vim.bo[buf].buftype ~= '' or api.nvim_win_get_config(target).relative ~= '' then
    M.close()
    api.nvim_feedkeys(vim.keycode(key), 'n', false)
    return
  end
  local current = views[target] or create(target)
  local vertical = key == '<ScrollWheelDown>' or key == '<ScrollWheelUp>'
  local direction = (key == '<ScrollWheelDown>' or key == '<ScrollWheelRight>') and 1 or -1
  local amount = tonumber(vim.o.mousescroll:match((vertical and 'ver:' or 'hor:') .. '(%d+)')) or (vertical and 3 or 6)
  if amount == 0 then M.close(); return end
  in_window(current.win, function()
    vim.wo[current.win].virtualedit = 'all'
    if vertical then
      local left = vim.fn.winsaveview().leftcol
      vim.cmd('normal! ' .. amount .. (direction == 1 and '\005' or '\025'))
      if left > 0 then
        vim.cmd('normal! ' .. (left + 1) .. '|')
        vim.fn.winrestview({ leftcol = left })
      end
    else
      vim.wo[current.win].wrap = false
      vim.cmd('normal! ' .. amount .. (direction == 1 and 'zl' or 'zh'))
    end
  end)
  progress(current)
end

function M.setup()
  api.nvim_set_hl(0, 'MovimScrollThumb', { bg = '#68c997', fg = '#68c997' })
  api.nvim_set_decoration_provider(namespace, { on_win = function(_, win, buf)
    local view = by_window[win]
    if not view or win ~= view.win or api.nvim_get_current_win() ~= view.source then return false end
    local row, col = view.position[1] - 1, view.position[2]
    local line = api.nvim_buf_get_lines(buf, row, row + 1, false)[1] or ''
    local char = vim.fn.strcharpart(line:sub(col + 1), 0, 1)
    api.nvim_buf_set_extmark(buf, namespace, row, col, { ephemeral = true,
      virt_text = { { char ~= '' and char or ' ', 'Cursor' } }, virt_text_pos = 'overlay', priority = 250 })
    return false
  end })
  for _, key in ipairs({ '<ScrollWheelDown>', '<ScrollWheelUp>', '<ScrollWheelLeft>', '<ScrollWheelRight>' }) do
    vim.keymap.set({ 'n', 'i', 'x' }, key, function() M.scroll(key) end, { silent = true, desc = 'Scroll without moving edit cursor' })
  end
  for _, direction in ipairs({ 'Up', 'Down', 'Left', 'Right' }) do
    local horizontal = (direction == 'Down' or direction == 'Right') and 'Right' or 'Left'
    vim.keymap.set({ 'n', 'i', 'x' }, '<S-ScrollWheel' .. direction .. '>', function()
      M.scroll('<ScrollWheel' .. horizontal .. '>')
    end, { silent = true, desc = 'Scroll horizontally' })
  end
  vim.on_key(function(key, typed)
    if not next(views) or internal then return end
    -- Idle and UI events can reach on_key without a physical keypress.
    if typed == '' then return end
    local name = vim.fn.keytrans((typed ~= '' and typed) or key)
    if name:find('ScrollWheel', 1, true) or name:find('MouseMove', 1, true) or name == '<Cmd>'
        or name == '<Ignore>' or name == '<CursorHold>' or name == '<FocusGained>' then return end
    -- The multicursor mapping reads the passive view's mouse coordinates while
    -- keeping the real editing cursor where it was.
    if name:find('C%-LeftMouse') or name:find('C%-LeftRelease') then return end
    M.close(name:find('Mouse', 1, true) ~= nil)
  end, namespace)
  api.nvim_create_autocmd({ 'WinLeave', 'BufLeave', 'VimResized', 'TabLeave', 'TextChanged', 'TextChangedI' }, {
    group = api.nvim_create_augroup('movim-mouse-scroll', { clear = true }), callback = function() M.close() end,
  })
  api.nvim_create_autocmd('WinResized', { group = 'movim-mouse-scroll', callback = function()
    -- The scrollbar floats also emit WinResized when their thumbs change size.
    for _, win in ipairs(vim.v.event.windows) do
      if valid(win) and api.nvim_win_get_config(win).relative == '' then M.close(); return end
    end
  end })
  api.nvim_create_autocmd('WinClosed', { group = 'movim-mouse-scroll', callback = function(event)
    local id = tonumber(event.match)
    local saved = views[id] or by_window[id]
    if saved then close_view(saved) end
  end })
end

return M
