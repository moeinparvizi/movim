local api = vim.api
local review = require('movim_ai.review')
local editor = require('movim_ai.editor')
local script = vim.fn.fnamemodify(debug.getinfo(1, 'S').source:sub(2), ':p:h') .. '/check.cjs'
local M = {}

local function payload(plan)
  local root = vim.fs.normalize(plan.root):gsub('/$', '') .. '/'
  local baseline, proposed = {}, {}
  for _, buf in ipairs(api.nvim_list_bufs()) do
    if api.nvim_buf_is_loaded(buf) and vim.bo[buf].buftype == '' and vim.bo[buf].modified then
      local s = editor.snapshot(buf)
      local path = vim.fs.normalize(s.path)
      if path:sub(1, #root) == root then
        table.insert(baseline, { path = path:sub(#root + 1), text = s.text .. (vim.bo[buf].endofline and '\n' or '') })
      end
    end
  end
  for _, item in ipairs(plan.files) do
    local replacement = review.selected(item)
    if replacement then
      local s = item.snapshot
      local valid, reason = editor.current(s)
      assert(valid, reason)
      local path = vim.fs.normalize(s.path)
      assert(path:sub(1, #root) == root, 'Save the file inside the project first')
      local lines, range = vim.deepcopy(s.lines), s.range
      local tail = vim.bo[s.buf].endofline and '\n' or ''
      local first, last = range[1] + 1, range[3]
      if s.kind == 'character' then
        last = last + 1
        replacement = lines[first]:sub(1, range[2]) .. replacement .. lines[last]:sub(range[4] + 1)
      end
      for _ = first, last do table.remove(lines, first) end
      if replacement ~= '' or s.kind == 'character' then
        table.insert(lines, first, replacement)
      end
      table.insert(proposed, { path = path:sub(#root + 1), text = table.concat(lines, '\n') .. tail })
    end
  end
  assert(#proposed > 0, 'Select at least one change')
  return vim.json.encode({ root = plan.root, baseline = baseline, proposed = proposed })
end

function M.run(plan, done)
  local ok, input = pcall(payload, plan)
  if not ok then return done({ tostring(input) }) end
  local started, err = pcall(vim.system, { 'node', script }, { stdin = input, text = true }, vim.schedule_wrap(function(result)
    local parsed, reports = pcall(vim.json.decode, result.stdout or '')
    if result.code ~= 0 or not parsed then return done({ 'Check failed: ' .. (result.stderr or '') }) end
    local lines = {}
    for _, report in ipairs(reports) do
      table.insert(lines, ('%s · exit %d → %d'):format(report.name, report.before, report.after))
      for _, key in ipairs({ 'added', 'existing', 'resolved' }) do
        for _, issue in ipairs(report[key]) do table.insert(lines, key .. ' · ' .. issue) end
      end
      table.insert(lines, 'Before')
      vim.list_extend(lines, vim.split(report.baseline, '\n'))
      table.insert(lines, 'Proposed')
      vim.list_extend(lines, vim.split(report.proposed, '\n'))
    end
    done(lines)
  end))
  if not started then done({ 'Check failed: ' .. tostring(err) }) end
end
return M
