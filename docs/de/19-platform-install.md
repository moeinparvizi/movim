# Movim auf verschiedenen Systemen installieren

Die veröffentlichten Dateien jeder Version sind auf der GitHub-Release-Seite oder im Download-Bereich der Website verfügbar. Wenn Ihre Plattformdatei im Release nicht verfügbar ist, muss sie zunächst mit einer neuen Version veröffentlicht werden.

## Windows x64

Datei `movim-Setup.exe` Herunterladen und ausführen: Das Installationsprogramm installiert Neovim und die zugehörigen Tools separat. Git für Windows ist für die Git-Funktionalität und einige Updates erforderlich. Öffnen Sie nach der Installation eine neue PowerShell und `movim` oder `movim "C:\path\to\project"` Führen Sie die Bestellung aus `nvim` Es führt auch den gleichen Launcher aus. Die Option „Zu PATH hinzufügen“ muss in der Installation aktiviert sein.

## Mac: Apple Silicon und Intel

Geteilte Datei `movim-macOS.zip` Holen Sie es sich, schließen Sie die Extraktion ab und `Install.command` Führen Sie das Installationsprogramm aus, das Homebrew verwendet, um Neovim, Node, Ripgrep und andere Tools bereitzustellen. Eine Internetverbindung ist erforderlich. Nach der Installation im Terminal `movim` Führen Sie das aus. Dieses Paket wird unabhängig von der Architektur erstellt, und Homebrew wählt die Architektur der Tools für dasselbe Gerät aus.

Das macOS-Paket enthält die offiziellen komprimierten LazyGit-Archive für beide Architekturen. Das Installationsprogramm entpackt die passende Binärdatei und Lizenz lokal.

## Linux x86_64 und ARM64

Installieren Sie zunächst Neovim Version 0.11 oder höher, Git, Node.js/npm, ripgrep und Curl über Ihre entsprechende Verteilungsmethode. Einige Plugins erfordern außerdem einen C-Compiler und Build-Tools. dann `movim-linux.tar.gz` Herunterladen und ausführen:

```sh
tar -xzf movim-linux.tar.gz
cd movim-linux
bash Install.sh
~/.local/bin/movim
```

Diese Installationseinstellungen in `${XDG_CONFIG_HOME:-~/.config}/movim` Es trennt die üblichen Neovim-Einstellungen und sichert die vorherigen Movim-Einstellungen, bevor es sie ersetzt. Für die Installation von Plugins und Sprachservern sind Internet und damit verbundene Abhängigkeiten erforderlich. Wenn `~/.local/bin` Es ist im PATH, genug später `movim` Führen Sie die aus

## Nach der Installation

Wählen Sie für persische Zeichen und Symbole eine geeignete Nerd-Schriftart im Terminal und legen Sie die Schriftartgrenzen und die Rechts-nach-Links-Anzeige fest [Farsi-Unterstützung](13-persian.md) Lesen Sie für die neue Version [Update-Anleitung](18-updates.md) siehe
