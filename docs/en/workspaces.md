# Projects, saving workspace and restoring changes

When scrolling vertically, crossing short lines does not change the horizontal position of the window.

movim maintains a separate workspace for each project folder. Open files, unsaved text of named and unnamed files, editor tabs, window divisions, sizes, cursor location, and file view are restored. Saving the workspace does not overwrite the original project file; To write changes to the main file still `:w` hit

## Back to the project

Scroll the text horizontally by holding Shift and rolling the mouse wheel. On terminals that send this combination to the editor, scrolling down scrolls the text to the right and scrolling up scrolls it to the left. When scrolling, each window has its own independent position. The right pointer indicates vertical position and the bottom pointer indicates horizontal position if there is more content.

Upon return, the closed terminal space is returned to the editor. In the editable preview of Grep and Find Files, with `Esc` Return to search in Normal mode or click on the main editor window to close search.

| Command or key | work |
|---|---|
| `:Workspaces` or `Space qp` | Select the previous project and open its workspace |
| `:WorkspaceOpen` | Select the project folder; You can also write the path after the command |
| `:WorkspaceLast` or `Space ql` | Open the last registered workspace |
| `Space qs` | Recording the current status and reloading the workspace of the same project |
| `:WorkspaceSave` or `Space qS` | Instant recording of workspaces and drafts |
| `:WorkspaceQuit` or `Space qq` | Save workspace and exit, without discarding unsaved text |
| `Space qd` | Stop automatic saving until the end of this program execution |

The normal execution of the program only returns the status of the folder in which the program was opened; The last project no longer opens automatically. execution `movim مسیر-پوشه` or `movim .` Selects the specified folder. To return to another project `Space qp` or `Space ql` hit If you give the program a specific file, auto-recovery won't replace it. Running the installer or testing headless also does not overwrite the interactive workspace. Change the global path with `:cd` also opens the workspace of the new folder; The local path of the window with `:lcd` It is independent.

Before switching between projects, drafts of the current project are saved. On first use, projects and open files of old persistence sessions are also added to the list; Unsaved text that the old version never saved cannot be recovered. Migration does not modify old files and does not run the script; The old layout is saved in the new format after the first save.

## Search and size windows

Find Files and Grep each keep their last statement, search folders, and excludes for the same project, even after the program is completely closed. with `Ctrl+D` Open the folder list: `Add folder…` adds folder, `Remove` Deletes the selected folder and `Apply folders` Applies the list. You can select multiple folders at once, even outside the project. To limit the search to subfolders, remove the parent folder from the list. `Ctrl+X` Changes deletion patterns. Canceling the form preserves the previous setting and expression. Clearing the exclude statement and closing the window will record the new empty value. The Find statement inside the file and its Replace text are also preserved.

The list of added paths is displayed at the top of the Find Files and Grep window and is updated as the folder changes are applied. If the number of paths exceeds the available space, the number of remaining paths is known; with `Ctrl+D` View and edit the full list.

To edit the selected result, click on the preview text or `Ctrl+E` hit The original file opens in the same area, and clicking places the cursor on the selected line; Like a normal editor with `i` Enter writing mode and with `Ctrl+S` or `:w` save `Ctrl+E` It will take you back to the search. Unsaved changes are not lost when you close the search and remain in the file buffer. In small windows that do not have a preview, editing opens in a floating window.

Select the text in Visual mode and `Space fg` Click to search for the same text in the project. Single-line selection is searched as plain text; Signs like `.` and `[` They do not understand the meaning of regex. Multiline selection is escaped with newline and multiline search is sent. `Space fg` In normal mode, it returns the last search of the project.

By selecting the text and hitting Space, group **Find / search** Seen in the keys guide: `Space f/` Search for this file. `Space ff` File name search and `Space fg` They open the project text search with the same selection. Multi-line selection in Find Files is separated by a space, and in Find inside the file with `\n` is displayed.

Fresh search by default `*.mrt, *.ttf, *.wff2, *.wff, *.woff2, *.woff, *.eot` deletes Patterns `wff/wff2` In addition to common suffixes `woff/woff2` are supported. The previous custom exclude is preserved; Defaults will not be added again if you intentionally empty the list. Internal folder `.movim` will also be removed from the search.

Neo-tree width and terminal panel height are preserved when reopened. The size of the split files is also stored in the workspace and is limited to the size of the available page. To intentionally align windows `Space w=` hit Building a new terminal no longer creates an extra empty buffer in the files bar. Processing and terminal output are not resumed after the program is fully exited; The height of the panel is maintained.

The width of the explorer is applied after the initial rendering is finished and does not auto-size for long names. The opened folders of the tree are also registered in the settings of this project. Hiding the terminal panel keeps the same loose; A real close makes that free number usable, so when you close and rebuild the terminal only, its name `1` is

In the same program execution, each project has its own terminals. Going to another project hides the previous panel and opens the new shell project panel; Returning to the first project, the terminal running it is available again.

## Registration location and error behavior

By opening any project, the `.movim/settings.json` It is created inside the same folder. Tabs, drafts, searches and excludes, Explorer's filter and open folders, and sizes are recorded here. The path of the files inside the project is relative so that the same files can be restored by moving the folder; Files opened outside the project keep their absolute path. This folder contains the text of drafts; `.movim/` to `.gitignore` Add project. The file is read as JSON and the code does not execute.

The list of recent projects is still in `stdpath('state')/movim-workspaces/index.json` is The central state of previous versions is transferred to its local file when opening each project; The old version remains for recovery. If the local file is corrupted, it will not be replaced with the old version. If the folder is not writable, a logging error will be displayed and safe exit will not bypass the failed save.

After about a second pause in the changes, the checkpoint is registered; Registration is also done when the focus is exited and exited. Unchanged buffer text is not re-read and the same state is not re-written to disk. Registration is done with temporary file and atomic replacement. Sudden shutdown or forced stop of processing can destroy the last changes after checkpoint.

During recovery, clean files that are not visible in any window are only recorded in the buffer list and are not loaded until selected; Therefore, the language server and extensions of each file are not executed for all project files for no reason. Viewable files and drafts are prepared right from the start.

If the file on disk has been changed outside of the program, the previous draft is restored in the nameless modified buffer, and the original file name is shown in the message; None of the pens will overwrite the other. A corrupt or invalid layout status file is rejected before closing the current files, leaving the corrupted file for inspection. If registration fails, `WorkspaceQuit` It does not exit the program.
