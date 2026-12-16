# Chapter 6 — Code Intelligence (LSP)

LSP stands for Language Server Protocol — the same engine that WebStorm uses (in its own form). This config for JS/TS world from **vtsls** (the most powerful TypeScript server) and **angularls** uses

## Language support

| Language/Framework | server | Tip |
|---|---|---|
| TypeScript / JavaScript / React / Next | vtsls | Autocomplete + highlight + refactor |
| **Angular** | angularls | Includes HTML templates - rename component is also applied in templates |
| Node / Express / Nest | vtsls | NestJS is also TS; Decorators are supported |
| Tailwind CSS | tailwindcss | Class completion + preview color |
| HTML / CSS / SCSS | html, cssls | + emmet |
| JSON / YAML | jsonls, yamlls | with package.json and k8s schema and... |
| Python | pyright | |
| Lua / Bash / Docker | lua_ls, bashls, dockerls | |

Templates `*.component.html` and HTML files inside a project with `angular.json` They are painted with the Angular syntax; including `@if`, bindings, calls, and Angular Material tags. Inline templates in `@Component` They also use the relevant parser. The final color comes from the chosen theme. Windows x64, Mac Intel/Apple Silicon and Linux x64/ARM64 parsers are included with the version; On other architectures HTML coloring is replaced. Completion and error detection still require Angular language server and project dependencies.

Custom tags such as `app-sama-table` and `app-sama-filter` use a different color from their attributes. Question-mark operators such as `?`, `?.` and `??` have their own color in Angular, JavaScript and TypeScript.

In JSX and TSX, component tags like `SmartSearch` and `Icons.User`, attributes like `onSubmit`, and keys inside `style={{ ... }}` use distinct colors. The ternary `?` also stands out from nearby numbers.

## autocomplete (blink.cmp)

It appears as you type; The documentation window is also open next to it (like Webstorm).

On Windows, Blink uses the Lua matching engine so that running multiple Neovims at the same time won't cause it to try to replace a locked DLL. Matching may be slower on large lists; The Rust engine also has features such as frequency and proximity that are not available in the Lua engine. On macOS, the usual Blink setup and Rust engine are preferred.

| the key | work |
|---|---|
| `Tab` / `S-Tab` | Next/Prev selection (with snippets) |
| `Enter` | acceptance |
| `Ctrl+Space` | Force unlock/refresh |
| `Ctrl+b/f` | Scroll documentation |
| ghost text | Suggest AI-like gray; `Tab` you accept |

Friendly-snippets are also enabled (eg `nfn` in TS).

## Hover and documentation (Ctrl+Q Webstorm)

When you hover the mouse over the function, method or symbol name, the explanation provided by the language server will appear in a small window; It is closed by moving the mouse or typing. This feature requires terminal support for mouse movement and connected language server with hover support. To open documents with the keyboard, you can still use `K` or `Ctrl+Q` use

| the key | work |
|---|---|
| `K` | documentation of the symbol under the cursor (bordered window) |
| `<C-w>d` | Definition in separate window |
| `<leader>cd` | Show error/warning same line |

## Jumps (WebStorm: Ctrl+B / Ctrl+Alt+B / Alt+Click)

| the key | work |
|---|---|
| **Alt+Click** | Open definition in a new tab; Return to previous tab with `gT` |
| `gd` | definition (fuzzy list) |
| `gi` | implementation (interface implementation) |
| `gr` | All references (applications) |
| `gy` | type definition |
| `gD` | declaration |

## Rename — Shift+F6 Webstorm

| the key | work |
|---|---|
| `<S-F6>` / `F2` / `<leader>cr` / `:RenameSymbol` | smart rename symbol |

If the key terminal `Shift+F6` does not receive from `F2` or `Space c r` use To check the language server connection, `:LspInfo` run the the key `]d` Goes to the next error.

Why is LSP rename better than multicursor? because **It also finds applications from imports, Angular templates and references of other files**. Imports are also updated automatically (`updateImportsOnFileMove` Enabled - file transfer = import path update).

For Angular, place the cursor on the variable in the TypeScript file or HTML template,
`Space c r` and enter the new name. Changes to related files in
Buffers are applied; Save the modified files. For this feature, you must
Angular server and installation project dependencies are connected to the project (`:LspInfo`).

## Code Actions — Alt+Enter Webstorm

| the key | work |
|---|---|
| `<leader>ca` | quick-fixes at the same point (add import, create method, ...) |
| `<leader>cA` | source actions: organize imports, fix-all and... |
| `<leader>cR` | Refactors (extract function/variable/constant and...) |

It was the same thing in Webstorm Alt+Enter. Code action menu with `Ctrl+j/k` move on

## Refactor

- **Extract**: `<leader>cR` → Selection of server refactors (Extract to function/constant, Convert to async and...)
- **Rename**: `<S-F6>`
- **Move/update import**: Move file in neo-tree with `a` (rename) — Paths are automatically modified
- **Surround/align/…**: Chapter 4

## Auto format and ESLint

- save = format with prettierd (follows if project has .prettierrc)
- organize imports automatically when saving (vtsls)
- eslint_d output comes in the gutter and the Problems panel

## Problems panel (Webstorm: Alt+6)

| the key | work |
|---|---|
| `<leader>xX` | Error panel of the whole project |
| `<leader>xx` | Only the current file |
| `]d` / `[d` | Next/Prev error |
| `<leader>ui` | Show/hide inlay hints (types and names of parameters inside the code) |
| `<leader>uI` | Display the full text of the type guide on the current line |

In TypeScript, TSX, JavaScript and Vue, help **type** Dim next to the code `: …` It summarizes. Click on the same sign to display the full text of the type sent by the language server in a floating window; `Space uI` Shows the current font type guide without the mouse. Parameter names are not shortened. This display does not change the text of the file and requires a connected language server. `Space ui` Also turns all inline guides on/off. This feature definitions `type/interface` It does not auto-compile the inside of the file.

Next: [Chapter 7 - Complete Gate](07-git.md)

?? ???????? ???? ? Grep? ????? ? ?? ???????? ???????? ??? ??? ??????? ?? ??? ?????? ? ????? ???? ???? ???? ???? ???? ????? ??????.
