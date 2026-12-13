# Update movim

After applying the update, the new startup file will be executed the same time; The features that are added in the setup are also activated by opening the program. On a slow disk, write operations are not timed out.

Even personal temporary files are saved next to config; The update creates its own temporary file with a unique name. If the recovery data is corrupt, the replacement will stop and the backup will be left for review.

On Windows, unchanged files (including parsers in use) are not overwritten. If the parser itself has been changed, the download will be performed and the installation will be completed automatically after closing and reopening all Movim windows. If the old version gives a file lock error after downloading, close all windows and reopen Movim to complete the restore and installation.

The Node.js installation should also have npm to prepare it on Windows, Mac, and Linux if Pi dependencies change.

Files are checked once upon receipt and again before being applied; Manual change after download will not be replaced without warning. The installer also checks before copying the files.

To download and install the latest stable version, in the dashboard **u**, in the editing environment **Space u U**, or **`:MovimUpdate`** hit After verifying the hash and making a backup, the files will be installed immediately. After the message **Installed movim**To use the new version, close and reopen the program. Installation does not depend on writing to the project. Old versions that message **is ready** will complete the upgrade in the next run.

The update requires Node.js and internet; Node is included in the Windows installer. The download is checked with SHA256SUMS and then the hash of each release.json file before applying. Only distributed configuration files, features and documentation are replaced. In the AI ​​version, the AI ​​code is also updated with the same version; If the Pi dependency changes, it is first prepared in the temporary folder with npm. Failure to download or prepare does not change the installed version.

Projects, work files, drafts, search history, excludes, window sizes, saved themes, AI data, and API keys are excluded from the update list and will not be deleted. Changing the original files on disk continues to `:w` needs; The draft workspace is not a place to save files.

For personal settings of a file **user.lua** Build next to init.lua. This file is loaded after the original configuration and the update does not change it. Example:

```lua
vim.opt.number = true
vim.opt.relativenumber = false
```

If you have manually changed one of the main files like lua/config/options.lua, the update will stop before the replacement and show the file name. Move the desired change to user.lua and return the original version of that file; Then hit the update again. A personal file that interferes with the name of one of the new program files will not be replaced. Use Git to receive changes in Git checkout; The update inside the program is not executed on the source.

Before installation, the current files in the **.movim-update/backups/** are backed up. If the write fails, the previous files are restored; An interrupted installation will be restored on the next run. Backups are not automatically deleted.

If lazy-lock.json has been changed, the plugins will sync with versions of the same release when running. This step requires internet and Git; if it fails, `:MovimUpdate` It does it again. If the loaded plugin changes, open the app again. Neovim binary, language tools and launcher are not replaced with this light update; To upgrade them, run the new installer over the current installation, without uninstalling. New Windows installers check and back up config files before upgrading; Mac and Linux installers also use the same path to save files for installations with release.json.

Regular old installations need a new installer to get the integrated AI part. Before installing, close all windows and select the current movim installation path. Do not delete the app or its data. After that, feature updates are available from within the app.

movim checks and suggests a new stable version once a day; The download and installation will not start without pressing the button. For manual review `:MovimCheckUpdate` hit Notification checking requires curl; It uses Node to receive updates. To disable daily checking, write in user.lua `vim.g.movim_check_updates = false`. Preview versions are not offered.
