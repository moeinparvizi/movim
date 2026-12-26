local api = vim.api
local archive = require('movim_ai.archive')
local editor = require('movim_ai.editor')
local M = {}
local policy = { sensitive_patterns = { '/%.env', '%.env$', '/%.npmrc$', '^%.npmrc$', '%.pem$', '%.key$', '/id_rsa', '/id_ed25519',
  '/credentials', '/secrets?[%./]', '/%.ssh/', '/auth%.json$', '/%.git/', '/%.movim/' } }

local function safe(snapshot)
  local valid, reason = require('movim_ai.context').check(snapshot, policy)
  assert(valid, reason)
  assert(#snapshot.text <= 512 * 1024, 'File exceeds 512 KiB')
end

local function attempt(action)
  local ok, err = pcall(action)
  if not ok then vim.notify(tostring(err), vim.log.levels.WARN) end
end

function M.rules(folder)
  local data = archive.read(folder .. '/rules.json')
  return data and type(data.rules) == 'table' and data.rules or {}
end

function M.manage(folder)
  local rules = M.rules(folder)
  local options = { '+ Add rule' }
  vim.list_extend(options, rules)
  vim.ui.select(options, { prompt = 'Project rules · sent with Inline requests' }, function(_, index)
    if not index then return end
    vim.ui.input({ prompt = 'Rule (empty to delete): ', default = rules[index - 1] or '' }, function(text)
      if text == nil then return end
      text = vim.trim(text)
      if #text > 4096 then return vim.notify('Rule exceeds 4096 bytes') end
      if text ~= '' then rules[index == 1 and #rules + 1 or index - 1] = text
      elseif index > 1 then table.remove(rules, index - 1) end
      archive.save(folder .. '/rules.json', { rules = rules })
    end)
  end)
end

function M.new(snapshot)
  safe(snapshot)
  return { source = snapshot, root = vim.fn.getcwd(), folder = archive.folder(), files = {}, notes = {} }
end

function M.relative(root, path)
  local full = vim.uv.fs_realpath(path)
  root = vim.uv.fs_realpath(root)
  if not full or not root then return end
  full, root = vim.fs.normalize(full), vim.fs.normalize(root)
  local prefix = root:gsub('/$', '') .. '/'
  local parent = full:sub(1, #prefix)
  if vim.fn.has('win32') == 1 then parent, prefix = parent:lower(), prefix:lower() end
  if parent == prefix then return full:sub(#prefix + 1), full end
end

function M.add(project, path)
  assert(vim.fn.getcwd() == project.root, 'Project changed. Start a new Inline conversation.')
  local name, full = M.relative(project.root, vim.fn.fnamemodify(path, ':p'))
  assert(name, 'Choose a file inside this project')
  local stat = vim.uv.fs_stat(full)
  assert(stat and stat.type == 'file' and stat.size <= 512 * 1024, 'Expected a text file up to 512 KiB')
  assert(not require('movim_ai.context').sensitive(full, policy), 'Sensitive file blocked')
  local buf = vim.fn.bufadd(full)
  vim.fn.bufload(buf)
  assert(buf ~= project.source.buf, 'The selection is already included')
  local snapshot = editor.capture(buf, { 0, 0, api.nvim_buf_line_count(buf), 0 }, 'line')
  safe(snapshot)
  project.files[name] = snapshot
  vim.notify('Attached ' .. name .. ' · preview with Ctrl+G')
end

function M.payload(project, instruction, history)
  local files = {}
  assert(vim.fn.getcwd() == project.root, 'Project changed. Start a new Inline conversation.')
  for _, name in ipairs(vim.fn.sort(vim.tbl_keys(project.files))) do
    local snapshot = project.files[name]
    local valid, reason = editor.current(snapshot)
    assert(valid, name .. ': ' .. (reason or ''))
    table.insert(files, { path = name, content = snapshot.text, language = snapshot.language })
  end
  local data = vim.json.encode({ instruction = instruction, language = project.source.language,
    selection = project.source.original, history = history, files = files, context = project.notes,
    rules = M.rules(project.folder) })
  assert(#data <= 1024 * 1024, 'Inline context exceeds 1 MiB. Remove attachments or start a new conversation.')
  return data
end

local function preview(text)
  local buf = api.nvim_create_buf(false, true)
  api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(text, '\n', { plain = true }))
  vim.bo[buf].bufhidden, vim.bo[buf].modifiable = 'wipe', false
  local width, height = math.floor(vim.o.columns * .8), math.floor(vim.o.lines * .7)
  local win = api.nvim_open_win(buf, true, { relative = 'editor', row = 2, col = 4,
    width = width, height = height, border = 'rounded', title = ' Inline context · q close ', style = 'minimal' })
  vim.wo[win].wrap = true
  vim.keymap.set('n', 'q', function() api.nvim_win_close(win, true) end, { buffer = buf, desc = 'Close context preview' })
end

function M.menu(project, history, draft)
  local options = { 'Preview outgoing context', 'Add file by path', 'Add definition at selection',
    'Add diagnostics', 'Add terminal output', 'Manage project rules' }
  local files = vim.fn.sort(vim.tbl_keys(project.files))
  for _, name in ipairs(files) do table.insert(options, 'Remove file · ' .. name) end
  for _, note in ipairs(project.notes) do table.insert(options, 'Remove · ' .. note.kind) end
  local function note(kind, text)
    assert(text ~= '', 'Nothing to attach')
    table.insert(project.notes, { kind = kind, text = text })
    vim.notify('Added ' .. kind .. ' · preview with :AIContext')
  end
  vim.ui.select(options, { prompt = 'Inline context · ' .. #files .. ' files · ' .. #project.notes .. ' notes' },
    function(_, index)
      if not index then return end
      attempt(function()
        if index == 1 then
          preview(vim.inspect(vim.json.decode(M.payload(project, draft or '', history))))
        elseif index == 2 then
          vim.ui.input({ prompt = 'Project file: ', completion = 'file' }, function(path)
            if path and path ~= '' then attempt(function() M.add(project, path) end) end
          end)
        elseif index == 3 then
          local s = project.source
          local win = vim.fn.bufwinid(s.buf)
          assert(win ~= -1, 'Open the source file first')
          api.nvim_win_call(win, function()
            local cursor = api.nvim_win_get_cursor(win)
            api.nvim_win_set_cursor(win, { s.range[1] + 1, s.range[2] })
            local ok, err = pcall(vim.lsp.buf.definition, { on_list = function(list)
              vim.ui.select(list.items, { prompt = 'Attach definition file', format_item = function(item)
                return (item.filename or api.nvim_buf_get_name(item.bufnr)) .. ':' .. item.lnum
              end }, function(item)
                if item then attempt(function() M.add(project, item.filename or api.nvim_buf_get_name(item.bufnr)) end) end
              end)
            end })
            api.nvim_win_set_cursor(win, cursor)
            assert(ok, err)
          end)
        elseif index == 4 then
          local messages = {}
          for _, d in ipairs(vim.diagnostic.get(project.source.buf)) do
            table.insert(messages, ('L%d: %s'):format(d.lnum + 1, d.message))
          end
          note('diagnostics', table.concat(messages, '\n'))
        elseif index == 5 then
          local terminals = vim.tbl_filter(function(buf)
            return api.nvim_buf_is_loaded(buf) and vim.bo[buf].buftype == 'terminal' and not vim.b[buf].pi_terminal
          end, api.nvim_list_bufs())
          vim.ui.select(terminals, { prompt = 'Attach last 80 lines · review before sending',
            format_item = function(buf) return api.nvim_buf_get_name(buf) end }, function(buf)
            if buf then attempt(function()
              note('terminal', table.concat(api.nvim_buf_get_lines(buf, -81, -1, false), '\n'))
            end) end
          end)
        elseif index == 6 then M.manage(project.folder)
        elseif index <= 6 + #files then project.files[files[index - 6]] = nil
        else table.remove(project.notes, index - 6 - #files) end
      end)
    end)
end
return M
