movim for Linux (x86_64 and ARM64)

1. Install Neovim 0.11+, Git, Node.js/npm, ripgrep and curl through your distribution.
   A compiler and optional fd may be needed for additional features.
   LazyGit is bundled for x86_64 and ARM64. An existing PATH version takes priority.
2. Extract the entire archive and run: bash Install.sh
3. Start ~/.local/bin/movim, or add ~/.local/bin to PATH and run movim.

The installer keeps this configuration separate under XDG_CONFIG_HOME/movim
and backs up a previous movim configuration. Plugins are installed on first run.

The installer includes DejaVuSansM Nerd Font Mono. Select it in your terminal
for Persian glyphs and icons.
