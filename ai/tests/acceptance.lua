vim.opt.runtimepath:prepend(vim.fn.getcwd() .. '/ai')
local E = require('movim_ai.editor')
local S = require('movim_ai.sessions')
local V = require('movim_ai.validator')
local C = require('movim_ai.context')
local P = require('movim_ai.pi')
local fake = dofile('ai/tests/fake.lua')
local config = { adapter = fake.new, context_window = 100000, output_tokens = 4096, sensitive_policy = 'deny', sensitive_patterns = { '/%.env', '%.pem$' } }
local tests = 0
local function test(name, fn)
  local ok, err = pcall(fn)
  if not ok then print('FAIL ' .. name .. ': ' .. tostring(err)); vim.cmd('cquit 1'); return end
  tests = tests + 1; print('PASS ' .. name)
end
local function buffer(text)
  local b = vim.api.nvim_create_buf(true, false)
  vim.api.nvim_set_current_buf(b)
  vim.api.nvim_buf_set_lines(b, 0, -1, false, vim.split(text, '\n', { plain = true }))
  return b
end
local function text(b) return table.concat(vim.api.nvim_buf_get_lines(b, 0, -1, true), '\n') end
local function result(r, replacement)
  return vim.json.encode({ requestId = r.id, snapshotId = r.snapshot.id, replacementText = replacement, explanation = 'Only selection changed' })
end
local function request(b, range, kind)
  local t = S.new(); local r = S.send(t, 'Improve selection', E.capture(b, range, kind), config)
  return t, r
end
test('Full unsaved buffer and exact selection are sent; no writes before Apply/Reject', function()
  local path = vim.fn.tempname() .. '.lua'; vim.fn.writefile({ 'disk contents' }, path)
  local b = buffer('prefix\nunsaved فارسی\nsuffix'); vim.api.nvim_buf_set_name(b, path)
  local t, r = request(b, { 1, 0, 2, 0 }, 'line')
  local payload = vim.json.decode(t.client.messages[1]); assert(payload.fullBuffer == text(b)); assert(payload.selection == 'unsaved فارسی')
  t.client:emit('done', result(r, 'replacement'))
  assert(r.status == 'review' and text(b) == 'prefix\nunsaved فارسی\nsuffix')
  S.resolve(t, 'reject'); assert(text(b) == 'prefix\nunsaved فارسی\nsuffix')
  assert(table.concat(vim.fn.readfile(path), '\n') == 'disk contents'); vim.fn.delete(path)
end)
test('Unicode multiline replacement only touches selected bytes; Apply is single use', function()
  local b = buffer('پیش سلام دنیا\nخط دوم پایان')
  local t, r = request(b, { 0, #'پیش ', 1, #'خط دوم' })
  t.client:emit('done', result(r, 'جدید\n🙂'))
  S.resolve(t, 'apply'); assert(text(b) == 'پیش جدید\n🙂 پایان')
  assert(not pcall(S.resolve, t, 'apply')); assert(vim.bo[b].modified)
end)
test('Changed buffer and renamed buffer block stale Apply', function()
  local b = buffer('one\ntwo'); local t, r = request(b, { 0, 0, 0, 3 })
  t.client:emit('done', result(r, 'new')); vim.api.nvim_buf_set_lines(b, 1, 2, true, { 'changed' })
  assert(not pcall(S.resolve, t, 'apply')); assert(text(b) == 'one\nchanged')
  local t2, r2 = request(b, { 0, 0, 0, 3 }); t2.client:emit('done', result(r2, 'new'))
  vim.api.nvim_buf_set_name(b, vim.fn.tempname()); assert(not pcall(S.resolve, t2, 'apply'))
end)
test('Apply refuses disabled Undo rather than making an irreversible buffer edit', function()
  local b = buffer('stay'); local t, r = request(b, { 0, 0, 0, 4 })
  t.client:emit('done', result(r, 'new')); vim.bo[b].undolevels = -1
  assert(not pcall(S.resolve, t, 'apply')); assert(text(b) == 'stay')
  vim.bo[b].undolevels = -123456
end)
test('Concurrent tabs never cross responses, attachments or history', function()
  local a, b = buffer('alpha'), buffer('beta')
  local t1, r1 = request(a, { 0, 0, 0, 5 }); local t2, r2 = request(b, { 0, 0, 0, 4 })
  S.attach(t1, E.snapshot(a)); assert(#t2.attachments == 0)
  t2.client:emit('done', result(r2, 'B')); t1.client:emit('done', result(r1, 'A'))
  assert(r1.proposal.replacementText == 'A' and r2.proposal.replacementText == 'B')
  S.resolve(t1, 'apply'); assert(text(a) == 'A' and text(b) == 'beta')
end)
test('Cancellation, network errors and malformed/wrong-ID responses cannot apply', function()
  for _, scenario in ipairs({ 'cancel', 'network', 'partial', 'wrong' }) do
    local b = buffer('untouched'); local t, r = request(b, { 0, 0, 0, 9 }); local client = t.client
    if scenario == 'cancel' then S.cancel(t); client:emit('done', result(r, 'bad'))
    elseif scenario == 'network' then client:emit('error', 'Offline')
    elseif scenario == 'partial' then client:emit('done', '{"requestId":')
    else local data = vim.json.decode(result(r, 'bad')); data.requestId = 'another'; client:emit('done', vim.json.encode(data)) end
    assert(not pcall(S.resolve, t, 'apply')); assert(text(b) == 'untouched')
  end
end)
test('Closing active tab cancels process and fences late events', function()
  local b = buffer('stay'); local t, r = request(b, { 0, 0, 0, 4 }); local client = t.client
  S.close(t); client:emit('done', result(r, 'bad')); assert(client.closed and r.status == 'cancelled' and text(b) == 'stay')
end)
test('Attachments use live unsaved buffers and stale context stops before send', function()
  local b = buffer('unsaved'); local t = S.new(); S.attach(t, E.snapshot(b))
  local r = S.send(t, 'Question', nil, config)
  assert(vim.json.decode(t.client.messages[1]).attachments[1].content == 'unsaved')
  t.client:emit('done', 'Answer'); vim.api.nvim_buf_set_lines(b, 0, -1, true, { 'new' })
  assert(not pcall(S.send, t, 'Next question', nil, config)); assert(#t.client.messages == 1)
end)
test('Oversized and sensitive context are blocked without truncation', function()
  local b = buffer(string.rep('a', 100000)); local t = S.new()
  assert(not pcall(S.send, t, 'Prompt', E.capture(b, { 0, 0, 0, 1 }), config)); assert(not t.client)
  vim.api.nvim_buf_set_name(b, vim.fn.tempname() .. '/.env')
  assert(not C.check(E.snapshot(b), config))
end)
test('Follow-up detects stale selection context and carries Apply/Reject outcome', function()
  local b = buffer('original'); local t, r = request(b, { 0, 0, 0, 8 })
  t.client:emit('done', result(r, 'changed')); S.resolve(t, 'apply')
  assert(not pcall(S.send, t, 'Explain more', nil, config))
  t.contexts[b] = E.snapshot(b)
  S.send(t, 'Explain more', nil, config)
  local payload = vim.json.decode(t.client.messages[2])
  assert(payload.previousEditorOutcome:find('applied', 1, true))
  assert(payload.attachments[1].content == 'changed')
  S.cancel(t)
end)
test('JSONL handles arbitrary chunks, CRLF and Unicode line separators', function()
  local received, errors = {}, {}
  local decode = P.decoder(function(v) received[#received + 1] = v end, function(e) errors[#errors + 1] = e end)
  local stream = vim.json.encode({ text = 'فارسی still same record yes' }) .. '\r\n' .. '{"next":true}\n'
  for i = 1, #stream do decode(stream:sub(i, i)) end
  decode(nil); assert(#received == 2 and #errors == 0 and received[2].next)
  local bad = P.decoder(function() error('invalid callback') end, function(e) errors[#errors + 1] = e end)
  bad('{'); bad(nil); assert(#errors == 1)
end)
test('Visual Unicode, reverse, line and block selections', function()
  local b = buffer('abc فارسی xyz\nsecond')
  vim.api.nvim_win_set_cursor(0, { 1, 4 }); vim.cmd('normal! v2l')
  local s = E.visual(); assert(s.original == 'فار', s.original); vim.cmd('normal! \27')
  vim.api.nvim_win_set_cursor(0, { 1, 8 }); vim.cmd('normal! v2h')
  s = E.visual(); assert(s.original == 'فار', s.original); vim.cmd('normal! \27')
  vim.cmd('normal! Vj'); s = E.visual(); assert(s.kind == 'line' and s.original == text(b)); vim.cmd('normal! \27')
  vim.cmd('normal! \22'); assert(not pcall(E.visual)); vim.cmd('normal! \27')
end)
test('Panel hide/show retains tabs and does not create editor tabpages', function()
  require('movim_ai').setup(vim.tbl_extend('force', { adapter = fake.new, context_window = 100000 }, { keys = { toggle = false, selection = false, attach = false } }))
  local ui = require('movim_ai.ui'); local tab = S.current(); local count = #vim.api.nvim_list_tabpages()
  ui.open(); ui.hide(); ui.open(); assert(S.current() == tab and #vim.api.nvim_list_tabpages() == count)
  for _, position in ipairs({ 'left', 'top', 'bottom', 'right' }) do ui.move(position); ui.resize(20) end
  ui.hide()
end)
test('Sensitive file names are blocked before AI requests', function()
  local defaults = require('movim_ai').config
  for _, name in ipairs({ 'prod.env', '.npmrc', 'PROD.ENV', '.env.local' }) do
    local b = buffer('synthetic-test-value')
    vim.api.nvim_buf_set_name(b, vim.fn.tempname() .. '/' .. name)
    local snapshot = E.capture(b, { 0, 0, 0, 1 })
    local tab = S.new()
    local ok, err = pcall(S.send, tab, 'Prompt', snapshot, defaults)
    assert(not ok and err:find('Sensitive file blocked', 1, true) and not tab.client)
    S.attach(tab, snapshot)
    ok, err = pcall(S.send, tab, 'Prompt', nil, defaults)
    assert(not ok and err:find('Sensitive file blocked', 1, true) and not tab.client)
    ok, err = pcall(require('movim_ai.project').new, snapshot)
    assert(not ok and err:find('Sensitive file blocked', 1, true))
  end
end)
test('Cancelling prompt creates neither request nor tab', function()
  local before = #S.tabs; local original = vim.ui.input
  vim.ui.input = function(_, callback) callback(nil) end
  require('movim_ai').prompt(E.capture(buffer('abc'), { 0, 0, 0, 3 }), true)
  vim.ui.input = original; assert(#S.tabs == before)
end)
test('Confirmed selection prompt always creates an independent new tab', function()
  local before = #S.tabs; local previous = S.current(); local original = vim.ui.input
  vim.ui.input = function(_, callback) callback('Change this') end
  require('movim_ai').prompt(E.capture(buffer('abc'), { 0, 0, 0, 3 }), true)
  vim.ui.input = original
  assert(#S.tabs == before + 1 and S.current() ~= previous and S.current().status == 'processing')
  S.cancel(S.current()); require('movim_ai.ui').hide()
end)
test('Hidden API key is session-only; cancellation preserves it and busy tabs block changes', function()
  local ai = require('movim_ai')
  local name, original_key = ai.config.api_key_env, vim.env[ai.config.api_key_env]
  local input, save, restore = vim.fn.inputsecret, vim.fn.inputsave, vim.fn.inputrestore
  local saved, restored, prompts = 0, 0, 0
  vim.fn.inputsave = function() saved = saved + 1 end
  vim.fn.inputrestore = function() restored = restored + 1 end
  vim.fn.inputsecret = function() prompts = prompts + 1; return 'synthetic-session-secret' end
  local tab = S.new(); local client = fake.new({}, tab.id); tab.client = client
  ai.key()
  assert(vim.env[name] == 'synthetic-session-secret' and client.closed and tab.client == nil)
  vim.fn.inputsecret = function() return '' end
  ai.key(); assert(vim.env[name] == 'synthetic-session-secret')
  vim.fn.inputsecret = function() error('cancelled') end
  ai.key(); assert(vim.env[name] == 'synthetic-session-secret' and saved == restored)
  tab.status = 'processing'; assert(not pcall(ai.key)); tab.status = 'idle'
  assert(prompts == 1)
  if vim.fn.filereadable(ai.settings_path) == 1 then
    assert(not table.concat(vim.fn.readfile(ai.settings_path), '\n'):find('synthetic-session-secret', 1, true))
  end
  vim.fn.inputsecret, vim.fn.inputsave, vim.fn.inputrestore = input, save, restore
  vim.env[name] = original_key
end)

test('Configuration automatically asks for a missing key and saves only provider settings', function()
  local ai = require('movim_ai')
  local original_config, original_path = ai.config, ai.settings_path
  local original_input, original_key = vim.ui.input, ai.key
  local name = 'MOVIM_AI_CONFIG_TEST_KEY'; local previous = vim.env[name]; vim.env[name] = nil
  ai.settings_path = vim.fn.tempname() .. '/provider.json'
  local answers = { 'https://openrouter.ai/api/v1', 'test/model', '32768', name }
  local index, asked = 0, false
  vim.ui.input = function(_, callback) index = index + 1; callback(answers[index]) end
  ai.key = function() asked = true; vim.env[name] = 'synthetic-config-secret' end
  ai.configure()
  local settings = table.concat(vim.fn.readfile(ai.settings_path), '\n')
  assert(asked and index == 4 and vim.json.decode(settings).api_key_env == name)
  assert(not settings:find('synthetic-config-secret', 1, true))
  vim.fn.delete(ai.settings_path); vim.fn.delete(vim.fn.fnamemodify(ai.settings_path, ':h'), 'd')
  ai.config, ai.settings_path, vim.ui.input, ai.key = original_config, original_path, original_input, original_key
  vim.env[name] = previous
end)

-- Cross the event-loop boundary like an actual Apply command to verify undo grouping.
local undo_buffer = buffer('before\nkeep')
vim.schedule(function()
  local t, r = request(undo_buffer, { 0, 0, 1, 0 }, 'line')
  t.client:emit('done', result(r, 'after\nnew'))
  vim.schedule(function()
    S.resolve(t, 'apply')
    vim.schedule(function()
      test('One Undo reverses the complete Apply', function()
        vim.api.nvim_set_current_buf(undo_buffer); vim.cmd('undo'); assert(text(undo_buffer) == 'before\nkeep', text(undo_buffer))
      end)
      S.shutdown(); print(('PASS %d AI acceptance tests'):format(tests)); vim.cmd('qa!')
    end)
  end)
end)
