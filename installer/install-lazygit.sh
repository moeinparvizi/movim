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
if [ -f "$source_dir/lazygit.tar.gz" ]; then
  stage="$(mktemp -d "$destination/.lazygit.XXXXXX")"
  trap 'rm -f "$stage/lazygit" "$stage/LICENSE"; rmdir "$stage"' EXIT
  tar -xOzf "$source_dir/lazygit.tar.gz" LICENSE > "$stage/LICENSE"
  tar -xOzf "$source_dir/lazygit.tar.gz" lazygit > "$stage/lazygit"
  test -s "$stage/LICENSE" && test -s "$stage/lazygit" || exit 1
  source_dir="$stage"
fi
install -m 644 "$source_dir/LICENSE" "$destination/lazygit-LICENSE"
install -m 755 "$source_dir/lazygit" "$destination/lazygit"
