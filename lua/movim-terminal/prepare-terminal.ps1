param([Parameter(Mandatory=$true)][string]$ToolsDir)
$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory -Force -Path $ToolsDir | Out-Null
$tag = '20240203-110809-5046fc22'
$name = "WezTerm-windows-$tag"
$archive = Join-Path $ToolsDir "$name.zip"
$digest = '57e5d03b585303d81e8b8e96d1230362852eb39aca92b3b29c7a42cfb82f9ac4'
if (!(Test-Path $archive) -or (Get-FileHash $archive).Hash -ne $digest) {
  & curl.exe --fail --location --retry 3 --connect-timeout 15 --max-time 180 "https://github.com/wezterm/wezterm/releases/download/$tag/$name.zip" --output "$archive.part"
  if ($LASTEXITCODE -ne 0 -or (Get-FileHash "$archive.part").Hash -ne $digest) { throw 'Failed to obtain the verified Movim Terminal runtime.' }
  Move-Item -Force -LiteralPath "$archive.part" -Destination $archive
}
& tar.exe -xf $archive -C $ToolsDir
if ($LASTEXITCODE -ne 0 -or !(Test-Path "$ToolsDir/$name/wezterm-gui.exe")) { throw 'Missing terminal executable.' }
