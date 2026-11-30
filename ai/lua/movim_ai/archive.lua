local M = {}
function M.folder()
  local cwd = vim.fs.normalize(vim.fn.getcwd())
  if vim.fn.has('win32') == 1 then cwd = cwd:lower() end
  return vim.fn.expand('~/.movim') .. '/ai/' .. vim.fn.sha256(cwd)
end
function M.save(path, value)
  vim.fn.mkdir(vim.fs.dirname(path), 'p', 448)
  local tmp = path .. '.' .. vim.fn.getpid() .. '.tmp'
  local fd, err = vim.uv.fs_open(tmp, 'w', 384)
  if not fd then return vim.notify(tostring(err), vim.log.levels.ERROR) end
  local data = vim.json.encode(value)
  local written = vim.uv.fs_write(fd, data, 0)
  vim.uv.fs_close(fd)
  if written ~= #data or not vim.uv.fs_rename(tmp, path) then
    vim.uv.fs_unlink(tmp)
    vim.notify('Could not save Pi history or preferences.', vim.log.levels.ERROR)
  end
end
function M.read(path)
  if vim.fn.filereadable(path) ~= 1 then return end
  local ok, result = pcall(function() return vim.json.decode(table.concat(vim.fn.readfile(path), '\n')) end)
  if ok and type(result) == 'table' then return result end
end
return M
