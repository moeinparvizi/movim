#!/bin/bash
set -eu
case "$(uname -m)" in
  x86_64|amd64) arch=x86_64 ;;
  arm64|aarch64) arch=arm64 ;;
  *) echo 'Unsupported LazyGit architecture.' >&2; exit 1 ;;
esac
source_dir="$1/$arch"
destination="$HOME/.local/share/movim/bin"
mkdir -p "$destination"
install -m 644 "$source_dir/LICENSE" "$destination/lazygit-LICENSE"
install -m 755 "$source_dir/lazygit" "$destination/lazygit"
