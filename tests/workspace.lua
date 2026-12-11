local repo = vim.fn.getcwd()
vim.opt.rtp:prepend(repo)
vim.o.hidden, vim.o.equalalways = true, false
vim.o.columns, vim.o.lines = 180, 48
local root = vim.env.MOVIM_WORKSPACE_TEST_DIR:gsub('\\', '/')
local phase = vim.env.MOVIM_WORKSPACE_TEST_PHASE
local W = require('utils.workspace')
if phase == 'auto' then vim.cmd('cd ' .. vim.fn.fnameescape(root .. '/B')) end
local options = { directory = root .. '/state' }
if phase ~= 'auto' and phase ~= 'headless' then options.auto_restore = false end
if phase == 'legacy' then options.legacy_directory = root .. '/legacy' end
W.setup(options)
local A, B = root .. '/A', root .. '/B'
local function check(value, message) assert(value, message); print('PASS ' .. message) end
local function text(buf) return table.concat(vim.api.nvim_buf_get_lines(buf, 0, -1, true), '\n') end
local function named(path) return vim.fn.bufnr(vim.fn.fnamemodify(path, ':p')) end
local function statefile(project)
  return project .. '/.movim/settings.json'
end
if phase == 'write' then
  assert(W.open(A, { startup = true }))
  check(vim.fn.filereadable(statefile(A)) == 1, 'opening a folder creates .movim/settings.json immediately')
  check(vim.tbl_contains(W.search('files').exclude, '*.mrt') and vim.tbl_contains(W.search('grep').exclude, '*.woff2'), 'new searches exclude report and font files by default')
  vim.cmd('edit ' .. vim.fn.fnameescape(A .. '/one.txt'))
  vim.api.nvim_buf_set_lines(0, 0, -1, false, { 'unsaved فارسی', 'second' })
  vim.api.nvim_win_set_cursor(0, { 2, 2 })
  vim.cmd('vsplit ' .. vim.fn.fnameescape(A .. '/two.txt'))
  vim.api.nvim_win_set_width(0, 55)
  vim.cmd('tab split'); vim.cmd('enew')
  vim.t.movim_name = 'Backend'
  vim.api.nvim_buf_set_lines(0, 0, -1, false, { 'unnamed draft فارسی' })
  vim.cmd('badd ' .. vim.fn.fnameescape(A .. '/cold.txt'))
  local files = W.search('files'); files.query, files.cwd, files.exclude = 'one', A .. '/src', { 'node_modules/**', '*.lock' }
  files.dirs = { A .. '/src', B }
  W.search('grep').query = 'hello.*world'
  W.preference('explorer_width', 32, 46); W.preference('terminal_height', 15, 12)
  W.preference('explorer_hidden', {}, { 'dist', '*.log' })
  vim.cmd('botright 12new')
  vim.bo.buftype = 'nofile'
  vim.b.movim_terminal_panel = true
  vim.cmd('wincmd p')
  check(W.save(), 'save unsaved buffers and layout')
  check(vim.fn.readfile(A .. '/one.txt')[1] == 'disk', 'workspace save never overwrites source files')
  local before = vim.uv.fs_stat(statefile(A)).mtime
  vim.wait(30); assert(W.save())
  local after = vim.uv.fs_stat(statefile(A)).mtime
  check(before.sec == after.sec and before.nsec == after.nsec, 'unchanged state does not rewrite storage')
  vim.api.nvim_buf_set_lines(0, 0, -1, false, { 'unnamed draft فارسی', 'debounced' })
  W.queue()
  check(vim.wait(2500, function()
    local value = table.concat(vim.fn.readfile(statefile(A)), '\n')
    return value:find('debounced', 1, true) ~= nil
  end), 'debounced checkpoint saves edits before exit')
elseif phase == 'read' then
  local command_height = vim.o.cmdheight
  assert(W.open(A, { startup = true }))
  check(vim.o.cmdheight == command_height, 'closed terminal space belongs to the restored editor')
  local one = named(A .. '/one.txt')
  check(one > 0 and text(one) == 'unsaved فارسی\nsecond' and vim.bo[one].modified, 'fresh process restores unsaved named buffer')
  check(named(A .. '/cold.txt') > 0 and not vim.api.nvim_buf_is_loaded(named(A .. '/cold.txt')), 'hidden clean files stay unloaded during workspace restore')
  local draft
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_get_name(buf) == '' and vim.bo[buf].buflisted and text(buf):find('unnamed draft', 1, true) then draft = buf end
  end
  check(draft and text(draft):find('debounced', 1, true), 'fresh process restores unnamed draft')
  check(#vim.api.nvim_list_tabpages() == 2, 'editor tabpages restored')
  check(vim.t[vim.api.nvim_list_tabpages()[2]].movim_name == 'Backend', 'named workspace survives a fresh process')
  local first = vim.api.nvim_list_tabpages()[1]
  check(#vim.api.nvim_tabpage_list_wins(first) == 2, 'split layout restored')
  local two = named(A .. '/two.txt'); local sized, cursor = false, false
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(first)) do
    if vim.api.nvim_win_get_buf(win) == two then sized = math.abs(vim.api.nvim_win_get_width(win) - 55) <= 1 end
    if vim.api.nvim_win_get_buf(win) == one then cursor = vim.api.nvim_win_get_cursor(win)[1] == 2 end
  end
  check(sized and cursor, 'split width and cursor restored')
  check(W.search('files').query == 'one' and #W.search('files').exclude == 2 and W.search('files').cwd == A .. '/src', 'find query, scope and exclusions survive restart')
  check(vim.deep_equal(W.search('files').dirs, { A .. '/src', B }), 'multiple search folders survive restart')
  check(W.search('grep').query == 'hello.*world', 'grep has independent persistent state')
  check(W.preference('explorer_width', 32) == 46 and W.preference('terminal_height', 15) == 12, 'explorer and terminal sizes survive restart')
  check(vim.deep_equal(W.preference('explorer_hidden', {}), { 'dist', '*.log' }), 'hidden explorer names survive application restart')
  assert(W.open(B)); vim.cmd('edit ' .. vim.fn.fnameescape(B .. '/other.txt'))
  vim.api.nvim_buf_set_lines(0, 0, -1, false, { 'B unsaved' }); W.search('files').query = 'other'
  assert(W.save()); assert(W.open(A))
  check(W.search('files').query == 'one' and text(named(A .. '/one.txt')) == 'unsaved فارسی\nsecond', 'switching projects restores independent drafts and queries')
  local select = vim.ui.select
  vim.ui.select = function(items, _, callback)
    check(#items >= 2, 'previous projects appear in workspace chooser')
    for _, item in ipairs(items) do if item.root:sub(-2) == '/B' then callback(item); return end end
    error('B missing from chooser')
  end
  W.select(); vim.ui.select = select
  check(W.search('files').query == 'other' and text(named(B .. '/other.txt')) == 'B unsaved', 'workspace chooser restores selected project')
  assert(W.open(A))
elseif phase == 'auto' then
  local uis = vim.api.nvim_list_uis
  vim.api.nvim_list_uis = function() return { {} } end
  vim.api.nvim_exec_autocmds('VimEnter', {})
  check(vim.wait(1000, function() return W.ready and named(B .. '/other.txt') > 0 end), 'normal startup restores launch folder instead of another recent project')
  vim.api.nvim_list_uis = uis
  check(text(named(B .. '/other.txt')) == 'B unsaved' and named(A .. '/one.txt') == -1, 'automatic startup only recovers this folder drafts')
elseif phase == 'portable' then
  local E = root .. '/E'
  assert(W.open(E, { startup = true }))
  check(named(A .. '/one.txt') == -1 and text(named(E .. '/one.txt')) == 'unsaved فارسی\nsecond', 'copied workspace restores drafts using paths inside its new folder')
  check(W.search('files').cwd == E .. '/src', 'copied workspace search scope follows project folder')
  check(vim.deep_equal(W.search('files').dirs, { E .. '/src', B }), 'copied search folders relocate internal paths and keep external paths')
  local stored = vim.json.decode(table.concat(vim.fn.readfile(statefile(E)), '\n'))
  check(stored.buffers[1].name:sub(1, 1) ~= '/' and not stored.buffers[1].name:match('^%a:'), 'project files are stored as relative paths')
elseif phase == 'migration' then
  local F = root .. '/F'; vim.fn.mkdir(F, 'p')
  vim.fn.writefile({ 'legacy checkpoint' }, F .. '/old.txt')
  local old = root .. '/state/' .. vim.fn.sha256(vim.fn.has('win32') == 1 and F:lower() or F) .. '.json'
  local contents = vim.json.encode({ version = 1, root = F, buffers = { { key = '1', name = F .. '/old.txt' } }, tabs = {}, searches = {}, preferences = {} })
  vim.fn.writefile({ contents }, old)
  assert(W.open(F, { startup = true }))
  check(named(F .. '/old.txt') > 0 and vim.fn.filereadable(statefile(F)) == 1, 'central checkpoint migrates to project settings')
  check(vim.fn.readfile(old)[1] == contents, 'migration preserves the original checkpoint')
  W.search('files').exclude = {}; assert(W.save()); assert(W.open(A)); assert(W.open(F))
  check(#W.search('files').exclude == 0, 'deliberately cleared excludes stay empty after project switch')
  vim.cmd('cd ' .. vim.fn.fnameescape(B))
  check(vim.wait(1000, function() return W.root == B end) and named(F .. '/old.txt') == -1, 'changing global directory switches projects without carrying old tabs')
elseif phase == 'conflict' then
  assert(W.open(A, { startup = true }))
  local recovery
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do if vim.b[buf].movim_recovery_origin == A .. '/one.txt' then recovery = buf end end
  check(recovery and text(recovery) == 'unsaved فارسی\nsecond' and vim.bo[recovery].modified, 'externally changed file keeps a separate recovered draft')
  check(vim.fn.readfile(A .. '/one.txt')[1] == 'external disk change', 'external disk change is preserved')
elseif phase == 'corrupt' then
  assert(W.open(A, { startup = true }))
  vim.fn.writefile({ '{ invalid json' }, statefile(B))
  local current = vim.api.nvim_get_current_buf()
  check(not W.open(B), 'corrupt workspace refuses to restore')
  check(vim.api.nvim_buf_is_valid(current) and vim.fn.readfile(statefile(B))[1] == '{ invalid json', 'corrupt state and current editor are preserved')
  vim.fn.writefile({ vim.json.encode({ version = 1, root = B, buffers = {}, tabs = { { layout = { kind = 'leaf', buffer = 'missing' } } } }) }, statefile(B))
  check(not W.open(B) and vim.api.nvim_buf_is_valid(current), 'invalid layout is rejected before closing current buffers')
elseif phase == 'exit-write' then
  assert(W.open(root .. '/C', { startup = true }))
  vim.cmd('edit ' .. vim.fn.fnameescape(root .. '/C/exit.txt'))
  vim.api.nvim_buf_set_lines(0, 0, -1, false, { 'draft saved by exit hook' })
  vim.cmd('qa!') -- Deliberately no explicit save, timer or stop before shutdown.
elseif phase == 'exit-read' then
  assert(W.open(root .. '/C', { startup = true }))
  check(text(named(root .. '/C/exit.txt')) == 'draft saved by exit hook', 'exit hook preserves last edits without an explicit checkpoint')
elseif phase == 'legacy' then
  assert(W.open(root .. '/D', { startup = true }))
  check(named(root .. '/D/old.txt') > 0 and text(named(root .. '/D/old.txt')) == 'old project', 'previous persistence sessions import their open files')
  check(vim.g.workspace_should_not_run == nil, 'legacy migration never executes session Vimscript')
elseif phase == 'headless' then
  vim.api.nvim_exec_autocmds('VimEnter', {}); vim.wait(30)
  check(not W.ready, 'headless installer and CLI runs cannot overwrite user workspaces')
  W.stopped = true; vim.cmd('qa!')
end
assert(W.save())
W.stopped = true
vim.cmd('qa!')
