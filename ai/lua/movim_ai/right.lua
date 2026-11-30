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
  local lines = { '  ' .. entry.status, entry.context or '', '', entry.prompt:gsub('[\r\n]+', ' '), '' }
  vim.list_extend(lines, entry.details)
  vim.bo[entry.buf].modifiable = true
  api.nvim_buf_set_lines(entry.buf, 0, -1, false, lines)
  api.nvim_buf_clear_namespace(entry.buf, ns, 0, -1)
  for row, group in pairs({ [0] = 'Title', [1] = 'Comment', [3] = 'Question' }) do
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
  opts.winbar = tab('Chat', 'Pi', not inline) .. tab('Inline', 'Inline', inline) .. tab('History', 'History') .. tab('Model', 'Model') .. '%#WinBar#'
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
  archive.save(entry.path, { prompt = entry.prompt, context = entry.context, status = status, details = details })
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
function M.review(snapshot, replacement, entry)
  local request = { id = 'inline', snapshot = snapshot, status = 'review' }
  local proposal = { requestId = request.id, snapshotId = snapshot.id, replacementText = replacement, explanation = 'Pi inline edit' }
  local apply = require('movim_ai.apply')
  entry = entry or M.record('Inline edit')
  local buf = entry.buf
  local lines = { 'y  Apply     n  Reject', '', vim.fn.fnamemodify(snapshot.path, ':t') .. '  ·  line ' .. (snapshot.range[1] + 1), '' }
  vim.list_extend(lines, vim.split(apply.diff(request, proposal), '\n', { plain = true }))
  M.write(entry, 'Apply this change?', lines)
  vim.bo[buf].filetype, vim.bo[buf].modifiable = 'diff', false
  local function finish(accept)
    if entry.status ~= 'Apply this change?' then return end
    if accept then
      local ok, reason = pcall(apply.apply, request, proposal)
      if not ok then return M.write(entry, 'Could not apply', { tostring(reason) }) end
    end
    M.write(entry, accept and 'Applied' or 'Rejected', vim.list_slice(lines, 3))
  end
  vim.keymap.set('n', 'y', function() finish(true) end, { buffer = buf })
  for _, key in ipairs({ 'n', 'q', '<Esc>' }) do vim.keymap.set('n', key, function() finish(false) end, { buffer = buf }) end
  vim.b[buf].pi_review = true
end
return M
