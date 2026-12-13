# Chapter 7 — Git

Review changes, resolve conflicts and manage branches without leaving the editor.

## General map

Project selection, Pull method, remote and branch are done in the searchable pop-up in the middle of the screen. Type to filter, scroll with the up and down keys, and `Enter` Or double-click to select. `Esc` Cancels the selection operation. The project name is displayed along with the path to identify projects with the same name.

When the workspace contains multiple repositories, opening Git with `Space gg` (lazygit)، `Space gd` (Diffview)، `Space ge` (status tree) and `Space gu/gL/gb` (Git finders) first asks which project you want. Selecting a repository does not change the workspace path; Deselecting does not open anything. If only one container is found, it will be opened directly. `Space gc` It is still a commit log.

The parent repository, current file repository, and subfolder repositories are identified up to a depth of three. Dependency and output folders like `node_modules`، `vendor`، `dist` and `build` are not scanned; The scan has a maximum of 3000 folders. For a more in-depth project, open the same folder as the workspace.

Repository validation is done in the background so you can work with the editor while Git responds. A Git error is displayed; If you change the workspace while checking, the result of the previous selection will not be opened.

| WebStorm work | here | explanation |
|---|---|---|
| **Ctrl+T** (Update Project) | `<leader>gp` | **smart money** - Down |
| Resolve Conflicts | Automatic with Diffview + `co/ct/cb` | down |
| Ctrl+K Commit | `<leader>gc` / `<leader>gC` | |
| Ctrl+Shift+K Push | `<leader>gP` | |
| Shelve / Unshelve | `<leader>gS` / `<leader>gs` | stash |
| Git tool window | `<leader>gg` (lazygit) or `<leader>gd` (Diffview) | |
| Annotate/Blame | `<leader>gb` | |
| Show Diff | `<leader>gd` → Select file | |
| Unversioned Files | `<leader>gu` or `<leader>ge` | |
| Local History | `<leader>hl` (Chapter 8) | |

## Smart Money — Same as Ctrl+T

with `Space gp` or `:Gpull` option **Pull all workspace repositories** Select to search and pull all workspace subfolders, including nested repositories and worktrees, respectively. Folder links are not followed; If the workspace is inside a repository, the parent repository is also checked. Each repository uses the upstream of its current branch. This mode does not automatically stash local changes; Unsaved file in editor, half-finished operation, no upstream, authentication error, or blocking locale changes are reported for the same repository. A menu to open Diffview and stop, continue to other repositories, or stop is displayed when conflicting. No side is automatically selected; In Diffview with `Space cm` Choose the desired side, save and stage the file and `:Gcontinue` hit At the end, the result of each error and the number of successful ones are displayed. Changing the workspace cancels the rest of the operation. For private remoting, Git authentication must be set up beforehand.

option **Pull a selected remote branch** The previous behavior executes the branch selection:

when `<leader>gp` or `:Gpull` , first select the remote (it will be selected automatically if there is only one), then select the source branch from the updated server list. The current brunch will not change. Once selected, Git with `pull --no-rebase --autostash` Merges the source changes into the current branch and tries to roll back the tracked local changes. Save the unsaved files in the editor yourself first; The tool does not save them automatically. Untracked files are not placed in autostash and Git may stop the operation if they interfere with the received file.

List of branches and pulls require remote access. For private remoting, set up Git authentication beforehand. By deselecting, the pull will not be performed. In case of conflict, Diffview will be opened.

## Conflict resolution (exactly the same as Ctrl+T Webstorm)

Diffview opens when a conflict occurs:

1. In the files panel, select the conflicting file and `Enter` open
2. In normal marj, the left side of the current branch version (**ours**), in the middle of the editable result and on the right side of the received branch version (**theirs**).
3. Move the cursor over the conflicting section in the middle window and select one of the options:

| the key | work |
|---|---|
| `]x` / `[x` | Jump to next/previous conflict |
| `Space cm` | Open the left or right selection menu |
| `Space co` | left selection (ours) |
| `Space ct` | right choice (theirs) |
| `Space ca` | Hold both sides |
| `]x` / `[x` | Jump between conflict sections |

4. After solving all parts of each file, save the file. In the Diffview Files panel on it `-` Hit to stage. After all the involved files are staged, `:Gcontinue` It completes the Marj. `:Gabort` Cancels the current merge or rebase.

If a conflict occurs when restoring autostash, the meaning of the two sides is different: the left is the result of the merge and the right is the locally saved changes. In this case, the marj may be finished and the stash is kept; After solving and staging the files with `git stash list` Check it and delete it only after you are sure. In a rebase, the sides are also moved compared to the normal order; The movim message indicates the type of operation.

## Commit

| the key | work |
|---|---|
| `<leader>gc` | Commit staged changes (message window opens) |
| `<leader>gC` | First, everything (including untracked) is staged, then commit |
| `<leader>ga` | stage The entire current file |
| `<leader>ghs` | stage only current / selected hunk (change section). |
| `<leader>ghu` | undo the last stage |

## Posh

| the key | work |
|---|---|
| `<leader>gP` | push (if it is not upstream, it will be set by itself) |

## Stash — Shelve/Unshelve WebStorm

| the key | work |
|---|---|
| `<leader>gS` | stash (includes untracked files, with timed message) |
| `<leader>gs` | Returning the last stash and deleting it |

## lazygit — Complete Git UI

`<leader>gg` → lazygit floating terminal (you really need it for history, cherry-pick, interactive rebase, etc.):

- `space` stage/unstage file or hunk — **Unversioned files are also shown here**
- `c` commit, `P` push، `p` pull
- `b` Brunches: `space` switch, `n` New brunch
- `enter` on commit = diff, `s` squash، `r` reword
- `?` Help, `q` departure

## View changes and history

| the key | work |
|---|---|
| `<leader>gd` | Diffview: status of the whole project + diff of each file |
| `<leader>gf` | Current file history (each commit with diff) |
| `<leader>gF` | History of the whole repo |
| `<leader>gb` | inline blame |
| `<leader>ghb` | full blame current line (popup) |
| `<leader>gu` | list of changed/unversioned files (telescope) |
| `<leader>ge` | The same as the floating explorer |

## Gutter (side of code) — Like Webstorm's blue/green bar

- `▎` Green = additional line, orange = change, `▁` Red = delete
- `]h` / `[h` = jump between file changes
- `<leader>ghp` = inline preview of the change
- `<leader>ghr` = return the same section (reset hunk)
- `ih` = selection of hunk in the form of text object (for example `dih`)

## Recommended daily routine

```
صبح:            <leader>gp        (پول هوشمند)
کار می‌کنی...    (gitsigns کنار کد زنده است)
بخشی آماده شد:  <leader>ghs       (stage hunk)
                <leader>gc        (کامیت)
قبل از پوش:     <leader>gp        (یبار دیگه پول، اگر کانفلیخت حلش کن)
                <leader>gP        (پوش)
```

Next: [Chapter 8 - History](08-history.md)
