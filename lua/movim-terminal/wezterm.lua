local wezterm = require 'wezterm'
local config = wezterm.config_builder()
local windows = wezterm.target_triple:find('windows') ~= nil
local root = wezterm.config_dir .. '/../..'
config.font_dirs = { root .. '/fonts' }
config.font = wezterm.font('DejaVuSansM Nerd Font Mono')
config.font_size = 12
config.bidi_enabled = true
config.bidi_direction = 'LeftToRight'
config.set_environment_variables = { MOVIM_TERMINAL = '1' }
if windows then
  config.default_prog = { 'powershell.exe', '-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', root .. '/start-webstorm.ps1' }
else
  config.default_prog = { wezterm.home_dir .. '/.local/bin/movim' }
end
config.keys = { { key = 't', mods = 'CTRL|SHIFT', action = wezterm.action.SpawnTab 'CurrentPaneDomain' } }
config.hide_tab_bar_if_only_one_tab = false
config.window_frame = { active_titlebar_bg = '#10251a', inactive_titlebar_bg = '#17241d' }
config.colors = { background = '#101010' }
local preference = wezterm.home_dir .. '/.movim/terminal-opacity'
local function opacity()
  local handle = io.open(preference, 'r')
  if not handle then return 1 end
  local percent = tonumber(handle:read('*l'))
  handle:close()
  return percent and percent >= 30 and percent <= 100 and percent / 100 or 1
end
config.window_background_opacity = opacity()
config.text_background_opacity = config.window_background_opacity < 1 and 0 or 1
wezterm.on('update-status', function(window)
  local value = opacity()
  if window:effective_config().window_background_opacity == value then return end
  local overrides = window:get_config_overrides() or {}
  overrides.window_background_opacity = value
  overrides.text_background_opacity = value < 1 and 0 or 1
  window:set_config_overrides(overrides)
end)
wezterm.on('format-window-title', function(_, pane) return 'Movim  ·  ' .. pane.title end)
return config
