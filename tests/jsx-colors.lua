local buf = vim.api.nvim_create_buf(true, false)
vim.api.nvim_set_current_buf(buf)
local lines = {
  '<form onSubmit={handleSubmit}>',
  '  <input minLength={signup ? 12 : 1} style={{ marginBottom: "16px" }} />',
  '  <Icons.User size={16} /><SmartSearch value={name}></SmartSearch>',
  '</form>',
  'const name = user?.name ?? fallback;',
}
vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)

local function capture(row, token, name, offset)
  local col = assert(lines[row]:find(token, 1, true)) - 1 + (offset or 0)
  local captures = vim.treesitter.get_captures_at_pos(buf, row - 1, col)
  for _, item in ipairs(captures) do
    if item.capture == name and tonumber(item.metadata.priority) == 130 then return end
  end
  error('Missing JSX highlight for ' .. token .. ': ' .. vim.inspect(captures))
end

for _, language in ipairs({ 'tsx', 'javascript' }) do
  vim.treesitter.stop(buf)
  vim.treesitter.start(buf, language)
  vim.treesitter.get_parser(buf, language):parse(true)
  capture(1, 'onSubmit', 'tag.attribute.jsx')
  capture(2, 'minLength', 'tag.attribute.jsx')
  capture(2, 'marginBottom', 'property.jsx.style')
  capture(2, '?', 'operator.question')
  capture(3, 'Icons.User', 'tag.component.jsx')
  capture(3, 'Icons.User', 'tag.component.jsx', 6)
  capture(3, '</SmartSearch', 'tag.component.jsx', 2)
  capture(5, '?.', 'operator.question')
  capture(5, '??', 'operator.question')
end

local function fg(group)
  return vim.api.nvim_get_hl(0, { name = group, link = false, create = false }).fg
end

for _, theme in ipairs({ 'movim', 'tokyonight-night', 'tokyonight-day', 'catppuccin-macchiato',
  'gruvbox', 'kanagawa', 'rose-pine', 'onedark', 'nightfox' }) do
  vim.cmd.colorscheme(theme)
  local reserved = {}
  for _, group in ipairs({ '@tag.builtin', '@tag.builtin.tsx', '@number', '@number.tsx', 'Number', 'Normal' }) do
    local color = fg(group)
    if color then reserved[color] = true end
  end
  for _, group in ipairs({ '@tag.component.jsx', '@tag.attribute.jsx', '@property.jsx.style', '@operator.question' }) do
    local color = fg(group)
    assert(color and not reserved[color], group .. ' needs a distinct color in ' .. theme)
    reserved[color] = true
  end
end
print('PASS JSX and TSX captures and distinct colors in nine themes')
vim.cmd('qa!')
