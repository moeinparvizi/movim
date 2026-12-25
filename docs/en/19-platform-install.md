# Installing movim on different systems

The released files of each version are available from the GitHub Releases page or the download section of the site. If your platform file is not available in the release, it must first be released with a new version.

## Windows x64

file `movim-Setup.exe` Download and run The installer installs Neovim and the accompanying tools separately. Git for Windows is required for Git functionality and some updates. After installation open a new PowerShell and `movim` or `movim "C:\path\to\project"` run the order `nvim` It also runs the same launcher. The add to PATH option must be enabled in the installation.

## Mac: Apple Silicon and Intel

Shared file `movim-macOS.zip` Get it, complete the extraction and `Install.command` run the The installer uses Homebrew to provide Neovim, Node, ripgrep and other tools; Internet connection is required. After installation in the terminal `movim` run the This package is built independent of the architecture, and Homebrew chooses the architecture of the tools for the same device.

The macOS package contains the official compressed LazyGit archives for both architectures. The installer extracts the matching binary and license locally.

## Linux x86_64 and ARM64

First, install Neovim version 0.11 or later, Git, Node.js/npm, ripgrep, and curl from your appropriate distribution method. Some plugins also require a C compiler and build tools. then `movim-linux.tar.gz` Download and run:

```sh
tar -xzf movim-linux.tar.gz
cd movim-linux
bash Install.sh
~/.local/bin/movim
```

This installation settings in `${XDG_CONFIG_HOME:-~/.config}/movim` It separates the usual Neovim settings and backs up the previous movim settings before replacing them. Installing plugins and language servers requires internet and related dependencies. If `~/.local/bin` It's in the PATH, enough later `movim` run the

## After installation

For Persian signs and icons, choose a suitable Nerd Font in the terminal and set the font limits and right-to-left display in [Farsi support](13-persian.md) read For the new version [Update guide](18-updates.md) see
