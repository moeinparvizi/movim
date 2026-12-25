local api = vim.api
local group = api.nvim_create_augroup('MovimDashboardLayout', { clear = true })
local ns = api.nvim_create_namespace('MovimDashboard')
local configs, layouts = {}, {}

local function run(item)
  if item then vim.cmd(item.action) end
end

local function draw(win, buf, config)
  local width, height = api.nvim_win_get_width(win), api.nvim_win_get_height(win)
  local old = layouts[buf]
  if old and old.width == width and old.height == height then return end
  local selected = old and old.actions[api.nvim_win_get_cursor(win)[1]] or 1
  local header, footer = config.header, config.footer[1]
  if vim.fn.strdisplaywidth(footer) > width then footer = 'Movim documentation' end
  local count = #config.center
  local gap = height >= #header + count * 2 + 1 and 1 or 0
  if height < #header + count + 1 then header = height > count and { 'movim' } or {} end
  if height < #header + count + 1 then footer = nil end
  local total = #header + count + gap * (count - 1) + (footer and 1 or 0)
  local lines, actions, highlights, rows = {}, {}, {}, {}
  local function add(label, hl, block)
    local padding = math.max(0, math.floor((width - (block or vim.fn.strdisplaywidth(label))) / 2))
    lines[#lines + 1] = label == '' and '' or string.rep(' ', padding) .. label
    highlights[#lines] = hl
  end
  for _ = 1, math.floor((height - total) / 2) do add('') end
  local logo_width = 0
  for _, line in ipairs(header) do logo_width = math.max(logo_width, #line) end
  for _, line in ipairs(header) do add(line, 'DashboardHeader', line:match('^%s') and logo_width or nil) end
  local longest = 0
  for _, item in ipairs(config.center) do longest = math.max(longest, #vim.trim(item.desc)) end
  for index, item in ipairs(config.center) do
    local desc = vim.trim(item.desc)
    local available = math.max(0, math.min(longest, width - 5))
    add(desc:sub(1, available) .. string.rep(' ', math.max(0, available - #desc)) .. '  [' .. item.key .. ']', 'DashboardDesc')
    actions[#lines], rows[index] = index, #lines
    if gap == 1 and index < count then add('') end
  end
  if footer then add(footer, 'DashboardFooter') end
  layouts[buf] = { width = width, height = height, actions = actions, rows = rows }
  vim.bo[buf].modifiable = true
  api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  api.nvim_buf_clear_namespace(buf, ns, 0, -1)
  for row, hl in pairs(highlights) do api.nvim_buf_add_highlight(buf, ns, hl, row - 1, 0, -1) end
  vim.bo[buf].modifiable, vim.bo[buf].modified = false, false
  api.nvim_win_call(win, function()
    vim.wo.wrap, vim.wo.scrolloff, vim.wo.sidescrolloff = false, 0, 0
    vim.fn.winrestview({ lnum = rows[selected or 1], col = 0, topline = 1, leftcol = 0 })
  end)
end

local function bind(buf, config)
  configs[buf] = config
  local function map(key, action, desc)
    vim.keymap.set('n', key, action, { buffer = buf, silent = true, nowait = true, desc = desc })
  end
  for _, item in ipairs(config.center) do map(item.key, function() run(item) end, vim.trim(item.desc)) end
  map('<CR>', function() run(config.center[layouts[buf].actions[vim.fn.line('.')]]) end, 'Run selected action')
  for key, step in pairs({ j = 1, k = -1, ['<Down>'] = 1, ['<Up>'] = -1 }) do
    map(key, function()
      local layout = layouts[buf]
      local index = ((layout.actions[vim.fn.line('.')] or 1) - 1 + step) % #config.center + 1
      api.nvim_win_set_cursor(0, { layout.rows[index], 0 })
    end, step == 1 and 'Next dashboard action' or 'Previous dashboard action')
  end
  api.nvim_create_autocmd('BufWipeout', { buffer = buf, once = true, callback = function() configs[buf], layouts[buf] = nil, nil end })
end

local pending = false
local function refresh()
  if pending then return end
  pending = true
  vim.schedule(function()
    pending = false
    local seen = {}
    for _, win in ipairs(api.nvim_list_wins()) do
      local buf = api.nvim_win_get_buf(win)
      local config = configs[buf]
      if config then
        if seen[buf] then
          buf = api.nvim_create_buf(false, true)
          vim.bo[buf].bufhidden, vim.bo[buf].filetype = 'wipe', 'dashboard'
          api.nvim_win_set_buf(win, buf)
          bind(buf, config)
        end
        seen[buf] = true
        draw(win, buf, config)
      end
    end
  end)
end
api.nvim_create_autocmd({ 'VimResized', 'WinResized', 'BufWinEnter', 'WinNew', 'TabEnter' }, { group = group, callback = refresh })
return function(config)
  if not api.nvim_buf_is_valid(config.bufnr) then return end
  if not configs[config.bufnr] then bind(config.bufnr, config) end
  if api.nvim_win_is_valid(config.winid) and api.nvim_win_get_buf(config.winid) == config.bufnr then draw(config.winid, config.bufnr, config) end
  refresh()
end
