# Pi in Movim

By default, Movim blocks sensitive files such as `prod.env` and `.npmrc` from being sent to AI.

Press `Space a a` to toggle **Pi**. Use `:AILogin` to sign in and `/resume` in Pi to reopen an older chat. `Space a f` appends selected text to the Pi chat draft. Configure the bundled extensions with `/starline` and `/open-tui`.

## Discuss code

Press `Space a e` on a line or selection. Enter a question or edit request and press `Enter`. In **Inline**, press `i` or click the bottom box to continue. `Esc` returns to the response. Use **Model** or `:AIModel` to select the model. **History** or `:AIHistory` opens conversations for this directory from `~/.movim/ai`. Proposals restored after restarting are read-only.

## Context and project rules

Press `Ctrl+G` in the message box before sending. Use `c` in the response or `:AIContext` to open the same menu. Add a project file, the file containing a symbol definition via LSP, buffer diagnostics or the last 80 terminal lines. Only explicitly attached files and the original selection are eligible for edits. Choose **Preview outgoing context** to inspect the prompt, selection, history, rules and attachments. Removing an attachment does not erase earlier turns. Check terminal output for private information before sending.

Use `:AIRules` or `m` in the response and choose **Add rule**. For example, enter “Use the project error reporter for network failures.” Select a rule to edit it or clear its text and press Enter to delete it. Rules are stored per working directory and sent with Inline requests.

## Review and test a proposal

For example, select the product request in `SmartSearch.tsx`, attach the service file and ask Pi to keep category search working when products fail to load. Press `s` in the preview to toggle individual changes. A checked `[x]` item will be applied. Press `i` to request a revision.

Press `t` and choose **Run checks** to compare the original and selected changes in two temporary project copies. Movim runs `npm test` if a test script exists, otherwise `node --test`. When a `tsconfig.json` is present, it also runs TypeScript with `--noEmit`. Read both exit codes and reports. The added, existing and resolved labels compare matching diagnostic text. Run from the project directory with dependencies installed. The copy limit is 1 GiB. Symlinks and some sensitive files are skipped. Only run checks in trusted projects. Scripts run with your permissions and a temporary copy is not a security sandbox.

On Windows, the project check accepts different capitalization of the same drive or directory.

## Apply and undo

Press `y` to apply the selected changes to buffers or `n` to reject. Save individual files or use `:wall` to write them to disk. `:AIUndo` reverts the latest batch for this project in the current session. It stops if an affected buffer has changed or closed. Save again to persist the reversal.
