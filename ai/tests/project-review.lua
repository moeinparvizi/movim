local api = vim.api
local repo = vim.fn.getcwd()
vim.opt.runtimepath:prepend(repo .. '/ai')
local editor = require('movim_ai.editor')
local project = require('movim_ai.project')
local review = require('movim_ai.review')
local archive = require('movim_ai.archive')
local temp = vim.fn.tempname()
vim.fn.mkdir(temp, 'p')
vim.cmd.cd(temp)
archive.folder = function() return temp .. '/.movim' end
local function write(file, lines) assert(vim.fn.writefile(lines, file) == 0) end
local function content(buf) return table.concat(api.nvim_buf_get_lines(buf, 0, -1, false), '\n') end
write('a.ts', { 'const a: number = 1;', 'const b = 2;', 'const c = 3;', 'const d = 4;' })
write('b.ts', { 'const e = 5;' })
write('existing.ts', { 'const old: string = 1;' })
write('tsconfig.json', { '{"compilerOptions":{"types":[],"skipLibCheck":true},"include":["*.ts"]}' })
write('sample.test.cjs', {
  "const test = require('node:test');",
  "test('a stays numeric', () => require('node:assert').match(require('node:fs').readFileSync('a.ts','utf8'), /number = 1/));",
})
write('.env', { 'TOKEN=TEST' })
vim.cmd.edit('a.ts')
local source = api.nvim_get_current_buf()
local snapshot = editor.capture(source, { 0, 0, 4, 0 }, 'line')
local context = project.new(snapshot)
project.add(context, 'b.ts')
assert(not pcall(project.add, context, '.env'))
assert(not pcall(project.add, context, repo .. '/init.lua'))
local other = context.files['b.ts'].buf
local select, input = vim.ui.select, vim.ui.input
vim.ui.select = function(items, _, done) done(items[1], 1) end
vim.ui.input = function(_, done) done('Use strict types') end
project.manage(context.folder)
local payload = vim.json.decode(project.payload(context, 'Change numbers', {}))
assert(payload.rules[1] == 'Use strict types' and payload.files[1].content == 'const e = 5;')
vim.ui.select = function(items, _, done) done(items[2], 2) end
vim.ui.input = function(_, done) done('Use strict types and tests') end
project.manage(context.folder)
assert(project.rules(context.folder)[1] == 'Use strict types and tests')
vim.ui.input = function(_, done) done('') end
project.manage(context.folder)
assert(#project.rules(context.folder) == 0)
vim.ui.select, vim.ui.input = select, input
assert(not pcall(review.create, snapshot, { files = { { path = 'existing.ts', replacement = 'x' } } }, context.files))
local proposal = {
  replacement = 'const a: number = "bad";\nconst b = 2;\nconst c = 3;\nconst d = 6;',
  files = { { path = 'b.ts', replacement = 'const e = 8;' } },
}
local plan = review.create(snapshot, proposal, context.files)
if vim.fn.has('win32') == 1 then plan.root = plan.root:lower() end
assert(#plan.files[1].hunks == 2)
plan.files[1].hunks[2].enabled = false
assert(review.selected(plan.files[1]):find('d = 4;', 1, true))
local result
require('movim_ai.check').run(plan, function(lines) result = table.concat(lines, '\n') end)
assert(vim.wait(60000, function() return result ~= nil end, 50))
assert(result:find('node --test · exit 0 → 1', 1, true), result)
assert(result:find('added · a.ts', 1, true), result)
assert(result:find('existing · existing.ts', 1, true), result)
assert(content(source) == snapshot.text and vim.fn.readfile('a.ts')[1] == 'const a: number = 1;')
assert(content(other) == 'const e = 5;')
plan.root = vim.fn.getcwd()
vim.bo[other].readonly = true
assert(not pcall(review.apply, plan) and content(source) == snapshot.text)
vim.bo[other].readonly = false
review.apply(plan)
assert(content(source):find('d = 4;', 1, true) and content(other) == 'const e = 8;')
assert(not pcall(review.apply, plan))
review.undo()
assert(content(source) == snapshot.text and content(other) == 'const e = 5;')
local fresh = editor.capture(source, { 0, 0, 4, 0 }, 'line')
local second = review.create(fresh, { replacement = 'before\n' .. fresh.original .. '\nafter' }, {})
assert(review.selected(second.files[1]) == 'before\n' .. fresh.original .. '\nafter')
review.apply(second)
api.nvim_buf_set_lines(source, 0, 1, false, { 'user change' })
assert(not pcall(review.undo) and content(source):find('user change', 1, true))
print('PASS project rules, context, comparison, selective multi-file apply, rollback and stale protection')
