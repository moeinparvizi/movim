local api = vim.api
local editor = require('movim_ai.editor')
local apply = require('movim_ai.apply')
local M = {}
local undo = {}

local function split(text)
  return vim.split(text, '\n', { plain = true })
end

local function file(snapshot, replacement, name)
  assert(type(replacement) == 'string' and #replacement <= 1024 * 1024, 'Invalid or oversized replacement')
  assert(not replacement:find('\0', 1, true) and not replacement:find('\r', 1, true), 'Invalid replacement')
  local before, after = split(snapshot.original), split(replacement)
  local hunks = {}
  for _, range in ipairs(vim.diff(snapshot.original .. '\n', replacement .. '\n', {
    result_type = 'indices', algorithm = 'histogram',
  })) do
    local old, count, new, length = unpack(range)
    local offset = count == 0 and old or old - 1
    local hunk = { offset = offset, count = count, lines = {}, enabled = true }
    for i = new, new + length - 1 do table.insert(hunk.lines, after[i]) end
    hunk.label = ('%s · L%d · -%d +%d · %s'):format(name, snapshot.range[1] + offset + 1,
      count, length, vim.fn.strcharpart(vim.trim(hunk.lines[1] or before[offset + 1] or ''), 0, 80))
    table.insert(hunks, hunk)
  end
  return { snapshot = snapshot, name = name, hunks = hunks }
end

function M.create(snapshot, value, attachments)
  local files, seen = {}, { [snapshot.buf] = true }
  if value.replacement ~= nil then
    table.insert(files, file(snapshot, value.replacement, vim.fn.fnamemodify(snapshot.path, ':t')))
  end
  if value.files ~= nil then
    assert(vim.islist(value.files) and #value.files <= 12, 'Invalid file list')
    for _, edit in ipairs(value.files) do
      assert(type(edit) == 'table' and type(edit.path) == 'string', 'Invalid file edit')
      local attached = attachments[edit.path]
      assert(attached and not seen[attached.buf], 'File was not attached or is duplicated: ' .. edit.path)
      seen[attached.buf] = true
      table.insert(files, file(attached, edit.replacement, edit.path))
    end
  end
  assert(#files > 0, 'No changes proposed')
  local count = 0
  for _, item in ipairs(files) do count = count + #item.hunks end
  assert(count > 0, 'No differences from the original')
  return { files = files, status = 'review', root = vim.fn.getcwd() }
end

function M.selected(file)
  local lines, any = split(file.snapshot.original), false
  for i = #file.hunks, 1, -1 do
    local h = file.hunks[i]
    if h.enabled then
      any = true
      for _ = 1, h.count do table.remove(lines, h.offset + 1) end
      for j = #h.lines, 1, -1 do table.insert(lines, h.offset + 1, h.lines[j]) end
    end
  end
  if any then return table.concat(lines, '\n') end
end

function M.preview(plan)
  local lines = { 'y Apply · n Reject · s Select changes · t Test · i Reply', '' }
  for _, item in ipairs(plan.files) do
    table.insert(lines, item.name .. ' · line ' .. (item.snapshot.range[1] + 1))
    for _, h in ipairs(item.hunks) do
      table.insert(lines, (h.enabled and '[x] ' or '[ ] ') .. h.label)
    end
    local replacement = M.selected(item)
    if replacement then
      local diff = vim.diff(item.snapshot.original .. '\n', replacement .. '\n', { result_type = 'unified', ctxlen = 3 })
      vim.list_extend(lines, vim.split(diff, '\n', { plain = true }))
    end
    table.insert(lines, '')
  end
  return lines
end

local function sequence(buf)
  return api.nvim_buf_call(buf, function() return vim.fn.undotree().seq_cur end)
end

local function restore(change, seq)
  api.nvim_buf_call(change.before.buf, function() vim.cmd('silent undo ' .. seq) end)
end

function M.apply(plan)
  assert(plan.status == 'review', 'Proposal is no longer active')
  local changes = {}
  for _, item in ipairs(plan.files) do
    local replacement = M.selected(item)
    if replacement then
      local s = item.snapshot
      local valid, reason = editor.current(s)
      assert(valid, reason)
      assert(vim.bo[s.buf].modifiable and not vim.bo[s.buf].readonly, 'Read-only file: ' .. item.name)
      local levels = vim.bo[s.buf].undolevels
      assert((levels == -123456 and vim.go.undolevels or levels) >= 1, 'Undo is disabled')
      table.insert(changes, { before = s, seq = sequence(s.buf), replacement = replacement })
    end
  end
  assert(#changes > 0, 'Select at least one change')
  local done = {}
  local ok, err = pcall(function()
    for _, change in ipairs(changes) do
      local s = change.before
      apply.apply({ id = 'inline', snapshot = s, status = 'review' }, {
        requestId = 'inline', snapshotId = s.id, replacementText = change.replacement, explanation = 'Pi inline edit',
      })
      table.insert(done, change)
      change.after = editor.snapshot(s.buf)
      change.applied_seq = sequence(s.buf)
    end
  end)
  if not ok then
    for i = #done, 1, -1 do restore(done[i], done[i].seq) end
    error(err)
  end
  plan.status = 'applied'
  undo[plan.root] = done
end

function M.undo()
  local root = vim.fn.getcwd()
  local changes = assert(undo[root], 'No applied Inline change in this project')
  for _, change in ipairs(changes) do
    local valid, reason = editor.current(change.after)
    assert(valid, reason)
    assert(vim.bo[change.before.buf].modifiable and not vim.bo[change.before.buf].readonly, 'Read-only file')
    assert(sequence(change.before.buf) == change.applied_seq, 'Undo history changed')
  end
  local restored = {}
  local ok, err = pcall(function()
    for i = #changes, 1, -1 do
      local change = changes[i]
      restore(change, change.seq)
      table.insert(restored, change)
      assert(editor.snapshot(change.before.buf).text == change.before.text, 'Undo failed')
    end
  end)
  if not ok then
    for i = #restored, 1, -1 do restore(restored[i], restored[i].applied_seq) end
    error(err)
  end
  undo[root] = nil
end
return M
