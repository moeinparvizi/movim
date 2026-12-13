# Project task panel

You can continue typing by clicking inside the terminal panel. To go to the adjacent window, `Ctrl+W` And then one of the arrow keys or `h`، `j`، `k`، `l` hit the The site search also shows the chapters of the selected language.

The panel with the name of the project and a short guide to the keys will open, and the first task is ready to be selected. Execution status, success and error have different colors. with `/` Open a popup in the middle of the screen, search for the task name and with `Enter` run; `Esc` It closes without execution.

The task output opens in a separate terminal window and the buffer is empty `[No Name]` Does not add to the list of open files. Reopening the output of the running task shows the same terminal.

Open the project and `Space`, then `r` and `t` hit or order `:Tasks` Enter the The bottom panel of the tasks page `.vscode/tasks.json` and scripts `package.json` shows After running, the list will be on the right side and the terminal output will be on the left side of this panel. To run on the task name `Enter` Tap or double-click it. Each task has its own terminal and you can run several tasks at the same time.

| Key on the panel | work |
|---|---|
| `Enter` | execution of the selected task; If running, display output |
| `o` | Redisplay the output of the selected task |
| `x` | Stop the selected task |
| `r` | Reread files |
| `e` | Open or build `.vscode/tasks.json` |
| `c` | Run an arbitrary command in the project folder |
| `q` | Hide menu and output, without stopping tasks; To display the output again `o` hit |

To return from typing mode in the terminal `Ctrl+\` And then `Ctrl+n` hit The execution status of each task is displayed next to its name. After saving `tasks.json` or `package.json` The panel will be updated.

To define a command, key `e` Click and save the file. Example:

```jsonc
{
  "version": "2.0.0",
  "tasks": [
    {
      "label": "Run development server",
      "type": "shell",
      "command": "npm run dev",
      "options": { "cwd": "${workspaceFolder}" }
    }
  ]
}
```

Tasks `shell`، `process` and `npm`, string arguments, working directory, environment variables, individual settings `windows`، `osx` and `linux`, comment and JSONC trailing comma are supported. variables `${workspaceFolder}`، `${workspaceFolderBasename}`، `${file}`، `${fileDirname}`، `${fileBasename}` and `${env:NAME}` can be used The current file is the file that was active when the panel was opened.

npm scripts according to `packageManager` or project lock file run with npm, pnpm, yarn or bun; The selected tool must be installed and in the PATH. Not all VS Code features are implemented: Tasks have `dependsOn`Custom skin `options.shell`, interactive inputs and plug-in types are not executed and an error is displayed for them; Problem matcher and presentation settings are also not applied.
## Services and Database

with `:Services` or `Space r S` See project services next to VS Code tasks and package.json scripts. Enter will run the service. `o` shows the output, `x` stops and `e` Settings in `.movim/services.json` opens Closing the panel does not stop the service.

with `:Database` or `Space r D` Open the list of connections. To begin with, `a` , select SQLite and confirm the file name and path. The relative path is calculated from the project folder. SQLite uses Node.js version 22.23.5 or later with the node:sqlite module.

on a connection, `s` Represents database tables or objects. Enter will open the query editor. For example `SELECT 42 AS answer;` Write and run in Normal mode with F5 or Ctrl+Enter. with `q` Close the result. Each performance is an independent session; SQLite accepts one command per execution.

For PostgreSQL, MySQL, MariaDB, SQL Server, MongoDB, Redis and ODBC the corresponding client must be in PATH. ODBC requires isql and a DSN. Set up non-interactive authentication on the client. Connections in `.movim/databases.json` are stored; with `e` Edit and with `r` reread

For other engines, select Custom. The first member of the array is the program path and the rest of its arguments; For example `["sqlite3","local.db"]`. The client or middleware must read the command from standard input and print the result. to activate `s` In this example, the field `"schema": ".tables"` Add to the connection.
To launch the dedicated terminal, open Movim from the Applications menu. with `Ctrl+Shift+T` A new tab will open. Farsi font and right-to-left display are preset. with `:MovimOpacity 80` Semi-transparent background with `:MovimOpacity 100` It becomes opaque. This value in `~/.movim/terminal-opacity` Saved for all tabs. `movim .` It will still run in the current terminal. On non-x86_64 Linux, first install the system's native WezTerm.
