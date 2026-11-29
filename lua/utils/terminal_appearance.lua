local function setup()
  local config = vim.api.nvim_get_runtime_file('lua/movim-terminal/wezterm.lua', false)[1]
  vim.api.nvim_create_user_command('MovimTerminal', function()
    local gui = vim.fn.exepath('wezterm')
    if vim.fn.has('win32') == 1 then
      local bundled = vim.fs.normalize(vim.fs.dirname(config) .. '/../../../.tools/movim-terminal/wezterm-gui.exe')
      if vim.fn.filereadable(bundled) == 1 then gui = bundled end
      if gui == '' then
        local runtime = vim.fn.expand('~/.movim/runtime')
        local portable = runtime .. '/WezTerm-windows-20240203-110809-5046fc22/wezterm-gui.exe'
        if vim.fn.filereadable(portable) == 0 then
          vim.notify('Downloading and verifying Movim Terminal…')
          vim.system({ 'powershell.exe', '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', vim.fs.dirname(config) .. '/prepare-terminal.ps1', '-ToolsDir', runtime }, {}, vim.schedule_wrap(function(result)
            if result.code == 0 then vim.cmd('MovimTerminal') else vim.notify(result.stderr or 'Terminal installation failed', vim.log.levels.ERROR) end
          end))
          return
        end
        gui = portable
      end
    elseif vim.fn.has('macunix') == 1 and gui == '' then
      for _, path in ipairs({ '/Applications/WezTerm.app', vim.fn.expand('~/Applications/WezTerm.app') }) do
        local bin = path .. '/Contents/MacOS/wezterm-gui'
        if vim.fn.executable(bin) == 1 then gui = bin; break end
      end
    elseif gui == '' then
      local launcher = vim.fn.expand('~/.local/bin/movim-terminal')
      if vim.fn.executable(launcher) == 1 then vim.fn.jobstart({ launcher }, { detach = true }); return end
    end
    if gui == '' then return vim.notify('Install WezTerm or run the Movim installer to enable the desktop terminal.', vim.log.levels.WARN) end
    vim.fn.jobstart({ gui, '--config-file', config, 'start', '--always-new-process', '--cwd', vim.fn.getcwd() }, { detach = true })
  end, { desc = 'Open the dedicated Movim Terminal' })
  vim.api.nvim_create_user_command('MovimOpacity', function(args)
    local percent = tonumber(args.args)
    if not percent or percent ~= math.floor(percent) or percent < 30 or percent > 100 then
      return vim.notify('MovimOpacity expects 30–100 (100 is opaque)', vim.log.levels.WARN)
    end
    local directory = vim.fn.expand('~/.movim')
    vim.fn.mkdir(directory, 'p')
    if vim.fn.writefile({ tostring(percent) }, directory .. '/terminal-opacity') ~= 0 then
      return vim.notify('Cannot save terminal opacity', vim.log.levels.ERROR)
    end
    vim.notify(('Movim Terminal opacity: %d%%'):format(percent))
  end, { nargs = 1, desc = 'Set Movim Terminal opacity from 30 to 100 percent' })
end
return { setup = setup }
