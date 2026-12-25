local api = vim.api
local M = {}
local archive = require('movim_ai.archive')
local history, last = {}, {}
local ns = api.nvim_create_namespace('movim-pi-result')
local function entries()
  local folder = archive.folder()
  if not history[folder] then
    history[folder] = {}
    local paths = vim.fn.glob(folder .. '/entries/*.json', false, true)
    table.sort(paths, function(a,b) return a > b end)
    for _, path in ipairs(paths) do
      local item = archive.read(path)
      if item and type(item.prompt) == 'string' and type(item.details) == 'table' then
        if item.status == 'Apply this change?' then
          item.status = 'Archived proposal'
          item.details = vim.list_slice(item.details, 3)
        elseif item.status == 'Waiting for Pi…' then item.status = 'Interrupted' end
        table.insert(history[folder], item)
      end
    end
  end
  return history[folder]
end
local function render(entry)
  if not entry.buf or not api.nvim_buf_is_valid(entry.buf) then
    entry.buf = api.nvim_create_buf(false, true)
    vim.bo[entry.buf].bufhidden = 'hide'
  end
  local lines = { '  ' .. entry.status, entry.context or '', '' }
  for _, turn in ipairs(entry.turns or {}) do
    table.insert(lines, 'You  ·  ' .. turn.prompt)
    table.insert(lines, 'Pi  ·  ' .. turn.reply)
    table.insert(lines, '')
  end
  local prompt_row = #lines
  table.insert(lines, entry.current_prompt or entry.prompt)
  table.insert(lines, '')
  vim.list_extend(lines, entry.details)
  if entry.focus and not entry.finished then vim.list_extend(lines, { '', '', '', '', '' }) end
  vim.bo[entry.buf].modifiable = true
  api.nvim_buf_set_lines(entry.buf, 0, -1, false, lines)
  api.nvim_buf_clear_namespace(entry.buf, ns, 0, -1)
  for row, group in pairs({ [0] = 'Title', [1] = 'Comment', [prompt_row] = 'Question' }) do
    api.nvim_buf_set_extmark(entry.buf, ns, row, 0, { end_row = row + 1, hl_group = group })
  end
  vim.bo[entry.buf].modifiable = false
  return entry.buf
end
local function open_entry(entry)
  if not entry then return vim.notify('No inline requests in this project yet.') end
  last[archive.folder()] = entry
  local win = M.display(render(entry))
  vim.wo[win].wrap, vim.wo[win].linebreak = true, true
  vim.cmd('stopinsert')
end
function M.inline() open_entry(last[archive.folder()] or entries()[1]) end
function M.visible()
  for _, win in ipairs(api.nvim_tabpage_list_wins(0)) do
    if vim.w[win].movim_pi_side then return win end
  end
end
function M.display(buf)
  local win = M.show(buf)
  local opts = vim.wo[win]
  opts.number, opts.relativenumber, opts.cursorline, opts.cursorcolumn = false, false, false, false
  opts.signcolumn, opts.foldcolumn, opts.statuscolumn = 'no', '0', ''
  opts.scrolloff, opts.sidescrolloff, opts.wrap = 0, 0, false
  local inline = vim.bo[buf].buftype == 'nofile' and not vim.b[buf].pi_terminal
  local function tab(name, label, active)
    return (active and '%#TabLineSel#' or '%#TabLine#') .. '%@v:lua.MovimPi' .. name .. '@ ' .. label .. ' %X'
  end
  local tabs = tab('Chat', 'Pi', not inline) .. tab('Inline', 'Inline', inline) .. tab('History', 'History') .. tab('Model', 'Model') .. '%#WinBar#'
  vim.w[win].movim_pi_tabs = tabs
  opts.winbar = tabs .. (vim.b[buf].pi_review and '  y Apply · n Reject · s Select · t Test · i Reply' or '')
  return win
end
function M.record(prompt, context)
  local path = archive.folder() .. '/entries/' .. os.date('!%Y%m%d%H%M%S') .. '-' .. vim.uv.hrtime() .. '-' .. vim.fn.getpid() .. '.json'
  local entry = { path = path, prompt = prompt, context = context, status = 'Waiting for Pi…', details = {} }
  table.insert(entries(), 1, entry)
  open_entry(entry)
  M.write(entry, entry.status, {})
  return entry
end
function M.write(entry, status, details)
  entry.status, entry.details = status, details
  render(entry)
  vim.b[entry.buf].pi_review = status == 'Apply this change?'
  archive.save(entry.path, { prompt = entry.prompt, context = entry.context, status = status, details = details,
    current_prompt = entry.current_prompt, turns = entry.turns })
  local win = vim.fn.bufwinid(entry.buf)
  if win ~= -1 and entry.focus then
    vim.wo[win].winbar = vim.w[win].movim_pi_tabs .. (vim.b[entry.buf].pi_review and '  y Apply · n Reject · s Select · t Test · i Reply' or '')
    if entry.finished then
      entry.hide_composer()
    else
      api.nvim_win_set_cursor(win, { math.max(1, api.nvim_buf_line_count(entry.buf) - 5), 0 })
      if status == 'Answer' then entry.focus() end
    end
  end
end
function M.history()
  if #entries() == 0 then return vim.notify('No inline requests in this project yet.') end
  vim.ui.select(entries(), { prompt = 'Pi inline history', format_item = function(item) return item.status .. ' · ' .. item.prompt end }, function(item)
    if item then open_entry(item) end
  end)
end
function M.show(buf)
  local tab = api.nvim_get_current_tabpage()
  for _, win in ipairs(api.nvim_tabpage_list_wins(tab)) do
    if vim.w[win].movim_pi_side then
      api.nvim_set_current_win(win)
      api.nvim_win_set_buf(win, buf)
      return win
    end
  end
  vim.cmd('botright vsplit')
  local win = api.nvim_get_current_win()
  api.nvim_win_set_buf(win, buf)
  vim.w[win].movim_pi_side = true
  api.nvim_win_set_width(win, math.max(24, math.floor(vim.o.columns * 0.40)))
  return win
end
function M.active()
  return last[archive.folder()]
end

function M.review(snapshot, replacement, entry)
  local review = require('movim_ai.review')
  entry = entry or M.record('Inline edit')
  local value = type(replacement) == 'table' and replacement or { replacement = replacement }
  local ok, plan = pcall(review.create, snapshot, value, entry.sent_files or {})
  if not ok then return M.write(entry, 'Invalid proposal', { tostring(plan) }) end
  entry.plan = plan
  local buf = entry.buf
  local function active()
    return entry.plan == plan and entry.status == 'Apply this change?' and plan.status == 'review'
  end
  local function update()
    local lines = review.preview(plan)
    if plan.results then
      table.insert(lines, 'Test results')
      vim.list_extend(lines, plan.results)
    end
    M.write(entry, 'Apply this change?', lines)
  end
  update()
  vim.bo[buf].filetype, vim.bo[buf].modifiable = 'diff', false
  local function finish(accept)
    if not active() then return end
    if accept then
      if entry.project and entry.project.root ~= vim.fn.getcwd() then return vim.notify('Project changed') end
      local applied, reason = pcall(review.apply, plan)
      if not applied then return vim.notify(tostring(reason), vim.log.levels.WARN) end
      entry.finished = true
    else
      plan.status = 'rejected'
    end
    M.write(entry, accept and 'Applied · :AIUndo to revert' or 'Rejected', vim.list_slice(review.preview(plan), 3))
  end
  local function choose()
    if not active() then return end
    local choices = {}
    for _, item in ipairs(plan.files) do vim.list_extend(choices, item.hunks) end
    vim.ui.select(choices, { prompt = 'Toggle a change · s to select again', format_item = function(h)
      return (h.enabled and '[x] ' or '[ ] ') .. h.label
    end }, function(h)
      if not h or not active() then return end
      h.enabled = not h.enabled
      plan.results = nil
      update()
    end)
  end
  local function test()
    if not active() or plan.running then return end
    vim.ui.select({ 'Run checks', 'Cancel' }, {
      prompt = 'Trust this project? Run npm test or node --test and tsconfig checks twice in temporary copies. Scripts have your permissions.',
    }, function(_, index)
      if index ~= 1 or not active() or plan.running then return end
      plan.running = true
      plan.results = { 'Testing original and proposed code…' }
      update()
      require('movim_ai.check').run(plan, function(results)
        plan.running = false
        if not active() or not plan.results then return end
        plan.results = results
        update()
      end)
    end)
  end
  vim.keymap.set('n', 's', choose, { buffer = buf, desc = 'Choose changes to apply' })
  vim.keymap.set('n', 't', test, { buffer = buf, desc = 'Compare tests before and after the proposal' })
  vim.keymap.set('n', 'y', function() finish(true) end, { buffer = buf, desc = 'Apply selected AI changes' })
  for _, key in ipairs({ 'n', 'q', '<Esc>' }) do
    vim.keymap.set('n', key, function() finish(false) end, { buffer = buf, desc = 'Reject AI edit' })
  end
end
return M
