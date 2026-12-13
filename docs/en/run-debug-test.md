# A practical guide to implementation, testing and debugging

Run movim from the project folder or project path to `movim` And in Windows to `start-webstorm.cmd` give Opening the project by itself does not run any scripts.

## Scripts and output

with `Space rr` A script from `package.json` choose `Space rd` Runs the dev, start or serve script and `Space rs` It stops it. The runner selects pnpm, yarn, bun or npm package manager based on the lockfile. The output in the terminal remains the same process and is not automatically converted to quickfix.

with `Space th` Open another terminal. To exit Terminal mode, `Ctrl+\` And then `Ctrl+N` hit [Tasks panel](17-tasks.md) It is also available for tasks files and arbitrary commands.

## Testing with Jest and Vitest

The test framework must be installed in the project. Also install the relevant parsers:

```vim
:TSInstall javascript typescript tsx
```

| shortcut | work |
|---|---|
| `Space tn` | Run the test close to the cursor |
| `Space tf` | Run tests on the current file |
| `Space tT` | Run tests of the current working folder |
| `Space tS` | Display the results panel |
| `Space to` | Display test output |
| `Space tq` | Stop execution |

Choose the nearest adapter `package.json` is done If both frameworks are defined in the same package, Vitest is selected. In monorepo, define the test dependency in the package where the tests reside or set the adapter root logic. Finding parametric tests depends on adapter support.

## Debug Node

Node and tools `js-debug-adapter` Mason must be installed. `Space db` changes the breakpoint and `Space dB` Sets a conditional breakpoint. `F9` continues, `F8` goes to the next line, `F7` enters the function and `Shift+F8` Exits the function. Alternatives `F5`، `F10`، `F11` and `Shift+F11` are

`Space du` Opens the interface variables, watch and stack; `Space de` evaluates an expression and `Space dx` Terminates the debug session.

For executable JavaScript, **Launch current file** select To connect to the active process, first run it:

```sh
node --inspect=9229 app.js
```

then **Attach to :9229** select For TypeScript, a suitable runtime or compiled JavaScript with a source map is required; Direct execution of all TS files is not guaranteed.

## Browser debugger

Run the development server yourself, **Launch Chrome** Select and enter the project URL. Chrome and project source maps are required. Chrome execution, source map accuracy, and interactive browsing in the browser have not been verified in this environment. The behavior of breakpoint, variables and console depends on the program and runtime; Use the DAP interface to check the session.

For basic steps [Run and debug chapter](09-run-debug.md) And for tool problems [troubleshooting](16-troubleshooting.md) see
