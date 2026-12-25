# Launch the workspace-local installation without modifying the user's Neovim.
$workspace = Split-Path -Parent $PSScriptRoot
$tools = Join-Path $workspace '.tools'
$state = Join-Path $workspace '.isolated'
$nvim = Join-Path $tools 'nvim-win64\bin\nvim.exe'
$node = Get-ChildItem -LiteralPath $tools -Directory -Filter 'node-v*-win-x64' | Select-Object -First 1
if (!(Test-Path -LiteralPath $nvim) -or !$node) { throw 'Portable Neovim or Node.js is missing in the workspace .tools directory.' }
$env:NVIM_APPNAME = 'nvim'
$env:LOCALAPPDATA = $state
$env:XDG_DATA_HOME = Join-Path $state 'data'
$env:XDG_STATE_HOME = Join-Path $state 'state'
$env:XDG_CACHE_HOME = Join-Path $state 'cache'
$git = 'C:\Program Files\Git\cmd'
$bin = Join-Path $state 'runtime\node_modules\.bin'
$architecture = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
$lazyGitArch = if ($architecture -eq 'ARM64') { 'arm64' } else { 'x86_64' }
$lazyGitBin = Join-Path $workspace "bin\$lazyGitArch"
if (!(Test-Path -LiteralPath (Join-Path $lazyGitBin 'lazygit.exe'))) {
  $lazyGitBin = Join-Path $tools "movim-lazygit\windows\$lazyGitArch"
}
$bundledBin = Join-Path $tools 'bin'
# Resolve GapGPT's bundled ripgrep from the original profile, when available.
$gapBin = Join-Path $env:USERPROFILE 'AppData\Local\Programs\GapGPT\resources\bin'
$env:PATH = "$($node.FullName);$bin;$git;$bundledBin;$gapBin;$env:PATH;$lazyGitBin"
$zigNpm = Join-Path $tools 'compiler\node_modules\@ryoppippi\zig-win32-x64'
if (Test-Path (Join-Path $zigNpm 'zig.exe')) { $env:PATH = "$zigNpm;$env:PATH" }
$zig = Get-ChildItem -LiteralPath $tools -Directory -Filter 'zig-*-windows-*' | Select-Object -First 1
if ($zig) { $env:PATH = "$($zig.FullName);$env:PATH" }
$forwardArgs = @($args)
if ($forwardArgs.Count -gt 0 -and (Test-Path -LiteralPath $forwardArgs[0] -PathType Container)) {
  Set-Location -LiteralPath $forwardArgs[0]
  $env:MOVIM_PROJECT_DIR = (Get-Location).Path
  $forwardArgs = @($forwardArgs | Select-Object -Skip 1)
}
& $nvim -u (Join-Path $PSScriptRoot 'init.lua') @forwardArgs
exit $LASTEXITCODE
