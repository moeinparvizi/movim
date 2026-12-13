# Live Template and clipboard history

## Live Template

In the Insert mode, write the abbreviation and `Tab` hit For example `log` In JavaScript to `console.log(value);` becomes Write the selected value and with `Tab` to the next empty space and with `Shift+Tab` Go to previous. `Tab` Finally, it moves the pointer to the final location of the template. Normal code completion suggestions continue with arrows and `Enter` can be used

`Space ct` In Normal mode or `Ctrl+J` In Insert, it opens the list of templates of the current language. In Visual mode, `Space ct` Inserts the selection into the template; Formats like `if`، `try` and `div` They use choice. Character selection and multiline are supported; Rectangular selection with `Ctrl+V` It is rejected without changing the text.

Ready templates included `log`، `fn`، `afn`، `fori`، `foreach`، `if`، `try` and `imp` For JS/TS, `rfc` For JSX/TSX, `interface` For TypeScript, `div` For HTML/Vue/Svelte, `fn` For Lua and `def` are for Python. Templates are activated based on filetype.

### Project templates

with `Space cT` or `:LiveTemplatesEdit` file `.movim/live-templates.json` Open the active project. A sample is created the first time. This file is independent of the editor installation and stays with it when moving the project.

```json
{
  "enabled": true,
  "templates": [
    {
      "abbreviation": "hello",
      "description": "Project greeting",
      "filetypes": ["javascript", "typescript"],
      "body": "console.log($MESSAGE$);$END$",
      "variables": { "MESSAGE": "\"Hello\"" }
    }
  ]
}
```

- `$NAME$` Vacancy is named; Its default from `variables` is read Repeating the same name repeats the same value.
- `$END$` The final location of the indicator and `$SELECTION$` The selected text is for Surround.
- `${1:value}`، `$1` and `$0` They are also supported with standard snippet syntax. Choose one of two variable styles for each template.
- `body` It can be a string or an array of lines. `filetypes: ["all"]` Enables the template for all languages.
- The project template replaces the ready-made template with the same abbreviation and language. `"disabled": true` disables the same template; `"enabled": false` Turns off all movim Live Templates for this project.

By saving the file, the templates are loaded; After editing outside the editor `:LiveTemplatesReload` hit JSON or invalid format will show an error and keep the previous healthy version. Project settings are read as data and do not execute Lua code or WebStorm executable macros.

## Clipboard history

`Ctrl+Shift+V` In Normal/Insert or `Space hy` Opens a list of copied texts. You can search, preview full multi-line text, and with `Enter` Paste in the previous location of the marker. `Ctrl+D` selected item and `Ctrl+X` Deletes the entire list. `Esc` Closes the list. commands `:ClipboardHistory` and `:ClipboardHistoryClear` are also available.

Copies in the editor and the current value of the system clipboard are saved when returning to the program or opening a menu. This feature does not access old Windows history or sequential copies in other programs. Identical texts are placed again at the beginning of the list. Farsi text, multiline and linear/block copy type are preserved.

The history of each project is separate and along with the settings `.movim/settings.json` Below `preferences.clipboard` is saved. `limit` specifies the number of items; The default value `50` and the maximum `200` is This folder contains the text of copies and drafts; it in `.gitignore` Keep the project.

## File format, line and selection

- `Space cf` or `Ctrl+Alt+L`: file format; In Visual only selected lines.
- `Space cF` or `:FormatLine`: Current line format.
- `:Format`: file format; `:'<,'>Format` Format the selected range.

These commands do not depend on the LSP connection and use the installed formatter; In the absence of a formatter, they get help from the backup LSP. If none are available help message and `:ConformInfo` is shown. The final range of changes may include the entire phrase according to the syntactic structure and formatter.
