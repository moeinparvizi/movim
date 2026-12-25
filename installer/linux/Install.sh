#!/usr/bin/env bash
set -euo pipefail

if [ "$(uname -s)" != Linux ]; then echo 'This installer is for Linux.' >&2; exit 1; fi
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$SCRIPT_DIR/config"
if [ ! -f "$SOURCE/init.lua" ] || [ ! -f "$SOURCE/lazy-lock.json" ]; then
  echo 'Extract the entire movim-linux archive before running this installer.' >&2; exit 1
fi
for executable in nvim git node npm rg curl; do
  if ! command -v "$executable" >/dev/null 2>&1; then echo "Missing prerequisite: $executable. Install it using your Linux distribution, then retry." >&2; exit 1; fi
done
if ! nvim --headless -u NONE -c "lua if vim.fn.has('nvim-0.11') == 0 then vim.cmd.cquit(1) end" -c 'qa' >/dev/null 2>&1; then
  echo 'Neovim 0.11 or newer is required.' >&2; exit 1
fi
CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
CONFIG_DIR="$CONFIG_HOME/movim"
BIN_DIR="$HOME/.local/bin"
mkdir -p "$CONFIG_HOME" "$BIN_DIR"
if ! bash "$SCRIPT_DIR/install-lazygit.sh" "$SCRIPT_DIR/bin"; then
  echo 'Optional LazyGit installation failed. Continuing with Movim.' >&2
fi
if [ -f "$CONFIG_DIR/release.json" ]; then
  node "$SOURCE/lua/utils/update-engine.cjs" local "$CONFIG_DIR" "$SOURCE"
elif [ -e "$CONFIG_DIR" ] || [ -L "$CONFIG_DIR" ]; then
  BACKUP="$CONFIG_DIR.backup.$(date +%Y%m%d%H%M%S)"
  if [ -e "$BACKUP" ] || [ -L "$BACKUP" ]; then echo 'Backup already exists; retry shortly.' >&2; exit 1; fi
  mv "$CONFIG_DIR" "$BACKUP"
  printf 'Previous movim configuration backed up to %s\n' "$BACKUP"
fi
if [ ! -f "$CONFIG_DIR/release.json" ]; then
  mkdir -p "$CONFIG_DIR"
  cp -R "$SOURCE/." "$CONFIG_DIR/"
fi
if [ ! -d "$CONFIG_DIR/ai/runtime/node_modules" ]; then
  (cd "$CONFIG_DIR/ai/runtime" && npm ci --ignore-scripts --no-audit --no-fund)
fi
if [ -d "$SOURCE/fonts" ]; then
  FONT_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/fonts/movim"
  mkdir -p "$FONT_DIR"
  for font in "$SOURCE"/fonts/*.ttf; do
    [ -f "$font" ] || continue
    [ -e "$FONT_DIR/$(basename "$font")" ] || cp "$font" "$FONT_DIR/"
  done
  if command -v fc-cache >/dev/null 2>&1; then fc-cache -f "$FONT_DIR" || true; fi
fi
cat > "$BIN_DIR/movim" <<'LAUNCHER'
#!/usr/bin/env bash
export NVIM_APPNAME=movim
export PATH="$PATH:$HOME/.local/share/movim/bin"
if [ "$#" -gt 0 ] && [ -d "$1" ]; then cd "$1"; export MOVIM_PROJECT_DIR="$PWD"; shift; fi
exec nvim "$@"
LAUNCHER
chmod 755 "$BIN_DIR/movim"
TERMINAL_BIN="$(command -v wezterm || true)"
if [ -z "$TERMINAL_BIN" ] && [ "$(uname -m)" = x86_64 ]; then
  tag='20240203-110809-5046fc22'
  asset="WezTerm-$tag-Ubuntu20.04.AppImage"
  runtime="${XDG_DATA_HOME:-$HOME/.local/share}/movim-terminal/$tag"
  if [ ! -x "$runtime/squashfs-root/AppRun" ]; then
    mkdir -p "$runtime"
    staging="$(mktemp -d "$runtime/install.XXXXXX")"
    trap 'rm -rf "$staging"' EXIT
    (cd "$staging"
     base="https://github.com/wezterm/wezterm/releases/download/$tag/$asset"
     curl -fLSs --retry 3 "$base" -o "$asset"
     hash="$(curl -fLSs --retry 3 "$base.sha256" | awk 'NR==1 {print $1}')"
     [[ "$hash" =~ ^[[:xdigit:]]{64}$ ]]
     printf '%s  %s\n' "$hash" "$asset" | sha256sum -c -
     chmod 755 "$asset"; "./$asset" --appimage-extract >/dev/null
     mv squashfs-root "$runtime/")
  fi
  TERMINAL_BIN="$runtime/squashfs-root/AppRun"
fi
if [ -z "$TERMINAL_BIN" ]; then
  echo 'Install native WezTerm for this architecture and rerun Install.sh to enable the desktop launcher. The movim CLI is installed.' >&2
  exit 1
fi
printf '#!/usr/bin/env bash\nexec %q --config-file %q start --always-new-process "$@"\n' "$TERMINAL_BIN" "$CONFIG_DIR/lua/movim-terminal/wezterm.lua" > "$BIN_DIR/movim-terminal"
chmod 755 "$BIN_DIR/movim-terminal"
apps="${XDG_DATA_HOME:-$HOME/.local/share}/applications"
mkdir -p "$apps"
cat > "$apps/org.movim.Terminal.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=Movim
Exec="$BIN_DIR/movim-terminal"
Icon=$CONFIG_DIR/lua/movim-terminal/movim.png
Terminal=false
Categories=Development;TextEditor;
DESKTOP
echo 'Installed. Run ~/.local/bin/movim (add ~/.local/bin to PATH if needed).'
echo 'Select Movim from the application menu to use the dedicated terminal.'
echo 'The first run installs plugins and language tools; Git and an internet connection are required.'
