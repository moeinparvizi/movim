-- Angular templates need the Angular grammar, including when they use @if.
local M = {}

local function syntax_colors()
  local function foreground(group)
    return vim.api.nvim_get_hl(0, { name = group, link = false, create = false }).fg
  end
  local taken = {}
  for _, group in ipairs({ '@tag.angular', '@tag', '@tag.attribute.angular', '@tag.attribute',
    '@keyword.angular', '@keyword', '@operator', '@punctuation.delimiter', '@punctuation.special',
    '@tag.builtin', '@tag.builtin.tsx', '@tag.builtin.javascript',
    '@number', '@number.tsx', 'Number', '@constant', 'Constant', '@string', 'String',
    '@property', '@property.tsx', '@lsp.type.property', 'Normal' }) do
    local color = foreground(group)
    if color then taken[color] = true end
  end
  local function set(group, candidates, fallbacks, bold)
    for _, candidate in ipairs(vim.list_extend(candidates, fallbacks)) do
      local color = type(candidate) == 'number' and candidate or foreground(candidate)
      if color and not taken[color] then
        vim.api.nvim_set_hl(0, group, { fg = color, bold = bold })
        taken[color] = true
        return
      end
    end
  end
  local light = vim.o.background == 'light'
  set('@tag.component.angular', { '@type', 'Type', 'Special' },
    light and { 0x005a86, 0x00594c, 0x234bb0 } or { 0x76d9ff, 0x7ae2c1, 0x9eb7ff })
  set('@tag.attribute.component.angular', { '@property', 'Identifier', 'Constant' },
    light and { 0x8a3766, 0x903e00, 0x7244a3 } or { 0xffb3d9, 0xffb574, 0xd5a8ff })
  set('@operator.question', {},
    light and { 0x875000, 0x713b04, 0x955217 } or { 0xffd477, 0xffcb65, 0xffc257 }, true)
  set('@tag.component.jsx', {},
    light and { 0x7044a6, 0x61348f, 0x7846a6 } or { 0xdab6ff, 0xd1a5ff, 0xe4c6ff }, true)
  set('@tag.attribute.jsx', {},
    light and { 0x923c61, 0x87314f, 0x993c66 } or { 0xffb3d2, 0xffa4c7, 0xffc1da })
  set('@property.jsx.style', {},
    light and { 0x176457, 0x0b5548, 0x216858 } or { 0x85e2d3, 0x74d9c8, 0x9debdc })
end

function M.setup()
  vim.filetype.add({ pattern = {
    ['.*%.component%.html'] = 'htmlangular',
    ['.*%.html'] = { function(path)
      if path and vim.fs.root(path, 'angular.json') then return 'htmlangular' end
    end, { priority = 1 } },
  } })
  local system = vim.uv.os_uname().sysname
  local osname = system == 'Windows_NT' and 'windows' or system == 'Darwin' and 'macos' or system == 'Linux' and 'linux'
  local arch = jit.arch == 'x64' and 'x64' or jit.arch == 'arm64' and 'arm64'
  local root = vim.fn.fnamemodify(debug.getinfo(1, 'S').source:sub(2), ':p:h:h')
  vim.opt.runtimepath:prepend(vim.fs.joinpath(root, 'movim-syntax'))
  vim.api.nvim_create_autocmd('ColorScheme', {
    group = vim.api.nvim_create_augroup('MovimSyntaxColors', { clear = true }),
    callback = syntax_colors,
  })
  syntax_colors()
  local path = osname and arch and vim.fs.joinpath(root, 'parsers', osname .. '-' .. arch, 'angular.so')
  local ok, loaded = false, false
  if path and vim.fn.filereadable(path) == 1 then ok, loaded = pcall(vim.treesitter.language.add, 'angular', { path = path }) end
  if ok and loaded then
    vim.treesitter.language.register('angular', 'htmlangular')
  else
    -- Standard HTML highlighting remains available on unsupported platforms.
    vim.treesitter.language.register('html', 'htmlangular')
  end
end
return M
