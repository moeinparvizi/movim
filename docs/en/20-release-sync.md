# Chapter 20 — Coordinating versions and automatic publishing

Any change on the main branch `main`, implements a coordinated release workflow. patch number in `lua/config/version.lua` increments, and the same version is used for the Windows installer, Mac and Linux packages, and documentation. All three downloads are published together after passing the reviews; Then the site and corresponding guides are deployed. If the build fails, the previous successful version remains available.

Changing the behavior of the settings or the installer should be accompanied by editing a Persian chapter and an English guide in `site/docs-en/README.md` be; Automatic checking will otherwise stop publishing. The text of the documentation must be adapted by the maintainer to the actual behavior; Workflow controls the existence of change documentation.

file `release.json` In each package, it records the version, source commit, and SHA-256 of the configuration, font, and help files. The site and documentation pages display the build version and commit. file `SHA256SUMS` It is on the publication page to check downloads.

The editor interface is English; Farsi text from the dashboard, nameless file label and explanation of commands have been removed and Farsi input indicator `FA` is The ability to type and display Farsi has been preserved.

Internal palette `movim` It runs before loading plugins and does not depend on the internet. The default theme is TokyoNight. If the saved theme is no longer available on the system, TokyoNight or the built-in palette will be activated and the saved selection will not be cleared. To install the theme from `:Themes` and to retrieve plugin versions from `:Lazy restore` use

Start a clean install of Windows and check the contents of the packages. CI also runs the Alternative Palette test on Mac and Linux; The complete installation and interactive appearance in the terminal of these two platforms still need to be checked on the destination system.

Windows installation path can be long; runtimepath is determined from the configuration file path. The launcher also fixes the app name so that the inherited NVIM_APPNAME doesn't cause closed plugins to be ignored.
