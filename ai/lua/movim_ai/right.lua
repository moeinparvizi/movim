local api = vim.api
local M = {}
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
function M.review(snapshot, replacement)
  local request = { id = 'inline', snapshot = snapshot, status = 'review' }
  local proposal = { requestId = request.id, snapshotId = snapshot.id, replacementText = replacement, explanation = 'Pi inline edit' }
  local apply = require('movim_ai.apply')
  local buf = api.nvim_create_buf(false, true)
  local win = M.show(buf)
  vim.cmd('stopinsert')
  vim.bo[buf].bufhidden = 'wipe'
  local lines = { 'Pi  ·  Apply this change?', '', 'y  Apply     n  Reject', '', vim.fn.fnamemodify(snapshot.path, ':t') .. '  ·  line ' .. (snapshot.range[1] + 1), '' }
  vim.list_extend(lines, vim.split(apply.diff(request, proposal), '\n', { plain = true }))
  api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  vim.bo[buf].filetype, vim.bo[buf].modifiable = 'diff', false
  local function finish(accept)
    if accept then
      local ok, reason = pcall(apply.apply, request, proposal)
      if not ok then vim.notify(tostring(reason), vim.log.levels.WARN) end
    end
    if api.nvim_win_is_valid(win) and api.nvim_win_get_buf(win) == buf then api.nvim_win_close(win, false) end
  end
  vim.keymap.set('n', 'y', function() finish(true) end, { buffer = buf })
  for _, key in ipairs({ 'n', 'q', '<Esc>' }) do vim.keymap.set('n', key, function() finish(false) end, { buffer = buf }) end
  vim.b[buf].pi_review = true
end
return M
