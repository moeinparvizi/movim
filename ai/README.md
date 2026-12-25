# Pi in Movim

Movim embeds the official Pi interactive terminal from pi.dev. The runtime is locked to @earendil-works/pi-coding-agent 1.7.0, MIT (see lua/movim_ai/PI-LICENSE.txt). Node 22.19 or newer is required.

Open the green Pi panel on the right with Space a a. Use :AILogin for ChatGPT, Anthropic, OpenRouter or OpenCode; :AIConfigure opens the custom endpoint configuration. Use /model and Ctrl+S for the default model.

Space a e starts Inline. Ctrl+G opens context and project rules. Press i to revise, s to toggle individual changes, t to compare test results, y to apply selected changes to buffers, or n to reject. :AIUndo reverts the latest unchanged batch. :AIRules manages project instructions. Space a f appends selected text to the Pi chat draft. See docs/AI-PANEL.md for the full workflow.
