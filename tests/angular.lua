local api = vim.api
assert(vim.filetype.match({ filename = 'example.component.html' }) == 'htmlangular', 'Angular template filetype')
assert(vim.filetype.match({ filename = 'index.html' }) == 'html', 'regular HTML keeps its filetype')
local buf = api.nvim_create_buf(true, false)
api.nvim_set_current_buf(buf)
api.nvim_buf_set_lines(buf, 0, -1, false, {
  '@if (ready) {',
  '  <mat-form-field><input matInput [value]="name" (input)="save($event)"></mat-form-field>',
  '}',
  '<app-sama-table plain="yes" [value]="name" (click)="go()"></app-sama-table>',
  '<app-sama-filter [(value)]="filters" *ngIf="ready" />',
  '<div class="ordinary"></div>',
  '<div [title]="user?.name ?? (ready ? yes : no)"></div>',
})
vim.bo[buf].filetype = 'htmlangular'
local parser = vim.treesitter.get_parser(buf, 'angular')
assert(parser and parser:parse(), 'bundled Angular parser loads')
local tree = parser:parse()[1]:root()
assert(not tree:has_error(), 'Angular control flow and Material template parse cleanly: ' .. tree:sexpr())
local function has_capture(row, col, capture)
  for _, item in ipairs(vim.treesitter.get_captures_at_pos(buf, row, col)) do
    if item.capture == capture then return true end
  end
  return false
end
assert(has_capture(0, 1, 'keyword.conditional'), '@if keyword is highlighted')
assert(has_capture(1, 3, 'tag'), 'Material component tag is highlighted')
local call = assert(api.nvim_buf_get_lines(buf, 1, 2, false)[1]:find('save', 1, true)) - 1
assert(has_capture(1, call, 'function'), 'Angular expression call is highlighted')
local function col(row, word)
  return assert(api.nvim_buf_get_lines(buf, row, row + 1, false)[1]:find(word, 1, true)) - 1
end
assert(has_capture(3, col(3, 'app-sama-table'), 'tag.component'))
assert(has_capture(3, col(3, '</app-sama-table') + 2, 'tag.component'))
assert(has_capture(4, col(4, 'app-sama-filter'), 'tag.component'))
for row, words in pairs({ [3] = { 'plain', 'value', 'click' }, [4] = { 'value', 'ngIf' } }) do
  for _, word in ipairs(words) do
    assert(has_capture(row, col(row, word), 'tag.attribute.component'), 'Missing component attribute ' .. word)
  end
end
assert(not has_capture(5, 1, 'tag.component') and not has_capture(5, 5, 'tag.attribute.component'))
for _, operator in ipairs({ '?.', '??', '? yes' }) do
  assert(has_capture(6, col(6, operator), 'operator.question'), 'Missing Angular operator ' .. operator)
end
for _, name in ipairs({ 'movim', 'tokyonight-night', 'catppuccin-macchiato', 'gruvbox', 'kanagawa', 'rose-pine', 'onedark', 'nightfox' }) do
  local ok = pcall(vim.cmd.colorscheme, name)
  assert(ok, 'Cannot load theme ' .. name)
  assert(has_capture(0, 1, 'keyword.conditional') and has_capture(1, 3, 'tag'), 'Angular captures missing in ' .. name)
  local tag = api.nvim_get_hl(0, { name = '@tag.component.angular', link = false }).fg
  local attribute = api.nvim_get_hl(0, { name = '@tag.attribute.component.angular', link = false }).fg
  assert(tag and attribute and tag ~= attribute, 'Component colors must differ in ' .. name)
  local question = api.nvim_get_hl(0, { name = '@operator.question', link = false }).fg
  assert(question and question ~= tag and question ~= attribute, 'Question-mark color must differ in ' .. name)
end
local inline = api.nvim_create_buf(false, true)
api.nvim_set_current_buf(inline)
api.nvim_buf_set_lines(inline, 0, -1, false, {
  '@Component({ template: `@if (ready) { <mat-button>OK</mat-button> }` })',
  'export class Demo { name?: string; }',
  'const name = demo?.name ?? (ready ? yes : no);',
})
vim.bo[inline].filetype = 'typescript'
local ts = vim.treesitter.get_parser(inline, 'typescript')
ts:parse(true)
local angular_child = false
ts:for_each_tree(function(_, language_tree) if language_tree:lang() == 'angular' then angular_child = true end end)
assert(angular_child, 'Inline Angular component template is parsed as Angular')
buf = inline
vim.treesitter.start(buf)
assert(has_capture(0, col(0, 'mat-button'), 'tag.component'), 'Inline template retains component colors')
assert(has_capture(1, col(1, '?:'), 'operator.question'), 'Optional TypeScript property is highlighted')
for _, operator in ipairs({ '?.', '??', '? yes' }) do
  assert(has_capture(2, col(2, operator), 'operator.question'), 'Missing TypeScript operator ' .. operator)
end
print('PASS Angular control flow, Material tags, bindings and eight themes')
vim.cmd('qa!')
