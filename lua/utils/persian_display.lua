-- Display-only correction for common Persian/Arabic runs in otherwise LTR lines.
-- File contents, cursor positions, registers and searches remain logical Unicode.
local forms = require("utils.persian_forms")
local M = {}
local namespace = vim.api.nvim_create_namespace("movim-persian-display")
local enabled = true
local native_shape = false
local renderer_path = vim.fn.stdpath("state") .. "/movim/persian-renderer"
local host = table.concat({ vim.env.MOVIM_TERMINAL or "", vim.env.TERM_PROGRAM or "", vim.env.TERM or "", vim.env.WT_SESSION and "wt" or "" }, ":")
renderer_path = renderer_path .. "-" .. vim.fn.sha256(host):sub(1, 16)

-- A terminal that performs bidi must receive logical, unshaped Unicode. Sending
-- presentation forms in visual order to it applies the correction twice.
function M.set_renderer(renderer, persist)
  assert(renderer == "editor" or renderer == "terminal" or renderer == "shape", "Expected editor, shape or terminal")
  if persist then
    vim.fn.mkdir(vim.fn.fnamemodify(renderer_path, ":h"), "p")
    assert(vim.fn.writefile({ renderer }, renderer_path) == 0, "Could not save Persian renderer")
  end
  native_shape = renderer == "shape"
  vim.o.termbidi = renderer == "terminal"
  vim.cmd("redraw!")
end

-- Each entry is a Unicode character and its byte offset in the original line.
local function split_chars(line)
  local chars = {}
  local pos = 1
  for ch in line:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
    local cp = vim.fn.char2nr(ch)
    local previous = chars[#chars]
    if previous and previous.form and ((cp >= 0x64b and cp <= 0x65f) or cp == 0x670) then
      previous.marks = (previous.marks or "") .. ch
      previous.text = previous.text .. ch
    else
      chars[#chars + 1] = { text = ch, cp = cp, byte = pos - 1, form = forms[cp] }
    end
    pos = pos + #ch
  end
  return chars
end

local function digit(cp)
  return (cp >= 0x30 and cp <= 0x39) or (cp >= 0x660 and cp <= 0x669) or (cp >= 0x6f0 and cp <= 0x6f9)
end
local function number_separator(chars, index)
  local cp = chars[index].cp
  return (cp == 0x2e or cp == 0x2c or cp == 0x3a or cp == 0x66b or cp == 0x66c)
    and chars[index-1] and digit(chars[index-1].cp) and chars[index+1] and digit(chars[index+1].cp)
end
local function separator(ch)
  return ch and (ch.text == " " or ch.cp == 0x200c or ch.cp == 0x60c or ch.cp == 0x61b or ch.cp == 0x61f or ch.cp == 0x66b or ch.cp == 0x66c)
end
local function latin_word(chars, index)
  if not chars[index].text:match('^[A-Za-z]$') then return end
  local stop = index
  while chars[stop+1] and chars[stop+1].text:match('^[A-Za-z0-9_]$') do stop = stop + 1 end
  local following = stop + 1
  while chars[following] and chars[following].text == ' ' do following = following + 1 end
  if chars[following] and chars[following].form then return stop end
end
local function safe_line(chars)
  for _, ch in ipairs(chars) do
    if (ch.cp >= 0x200e and ch.cp <= 0x200f)
      or (ch.cp >= 0x202a and ch.cp <= 0x202e)
      or (ch.cp >= 0x2066 and ch.cp <= 0x2069) then
      return false
    end
  end
  return true
end

-- Reversing pre-shaped characters gives visual order in an LTR terminal.
local function render(chars, first, last, cursor)
  local out = {}
  local active, digit_offset
  local i = first
  local lam_alef = { [0x622] = { 0xfef5, 0xfef6 }, [0x623] = { 0xfef7, 0xfef8 }, [0x625] = { 0xfef9, 0xfefa }, [0x627] = { 0xfefb, 0xfefc } }
  while i <= last do
    local start = i
    local c = chars[i]
    local next_char = chars[i + 1]
    local ligature = i < last and c.cp == 0x644 and next_char and lam_alef[next_char.cp]
    if ligature then
      local before = chars[i - 1] and chars[i - 1].form
      local joined = before and (before[3] or before[4])
      out[#out + 1] = vim.fn.nr2char(ligature[joined and 2 or 1]) .. (c.marks or "") .. (next_char.marks or "")
      i = i + 2
    elseif c.form then
      local before = chars[i - 1] and chars[i - 1].form
      local after = chars[i + 1] and chars[i + 1].form
      local join_before = before and (before[3] or before[4]) and (c.form[2] or c.form[4])
      local join_after = after and (c.form[3] or c.form[4]) and (after[2] or after[4])
      local index = join_before and join_after and 4 or join_before and 2 or join_after and 3 or 1
      out[#out + 1] = vim.fn.nr2char(c.form[index] or c.form[1] or c.cp) .. (c.marks or "")
      i = i + 1
    elseif c.text:match('^[A-Za-z]$') then
      local word = {}
      repeat
        if cursor and cursor == chars[i].byte then digit_offset = #word end
        word[#word+1] = chars[i].text
        i = i + 1
      until i > last or not chars[i].text:match('^[A-Za-z0-9_]$')
      out[#out+1] = table.concat(word)
    elseif digit(c.cp) then
      local number = {}
      repeat
        if cursor and cursor >= chars[i].byte and cursor < chars[i].byte + #chars[i].text then digit_offset = #number end
        number[#number + 1] = chars[i].text
        i = i + 1
      until i > last or not (digit(chars[i].cp) or number_separator(chars, i))
      out[#out + 1] = table.concat(number)
    elseif c.cp == 0x200c then
      i = i + 1
    else
      out[#out + 1] = c.text
      i = i + 1
    end
    if cursor and cursor >= chars[start].byte and cursor < chars[i-1].byte + #chars[i-1].text then active = math.max(1, #out) end
  end
  local reversed = {}
  local chunks = {}
  for index = #out, 1, -1 do
    local value = out[index]
    reversed[#reversed + 1] = value
    if index == active and digit_offset then
      chunks[#chunks+1] = { vim.fn.strcharpart(value, 0, digit_offset) }
      chunks[#chunks+1] = { vim.fn.strcharpart(value, digit_offset, 1), 'IncSearch' }
      chunks[#chunks+1] = { vim.fn.strcharpart(value, digit_offset+1) }
    else
      chunks[#chunks+1] = index == active and {value, 'IncSearch'} or {value}
    end
  end
  return table.concat(reversed), chunks
end

function M.runs(line, cursor, screenrow)
  local chars = split_chars(line)
  if not safe_line(chars) then return {} end
  local runs, i = {}, 1
  while i <= #chars do
    if not chars[i].form then
      i = i + 1
    else
      local first = i
      i = i + 1
      while i <= #chars do
        if chars[i].form or digit(chars[i].cp) or number_separator(chars, i) then
          i = i + 1
        elseif separator(chars[i]) then
          i = i + 1
        else
          local stop = latin_word(chars, i)
          if not stop then break end
          i = stop + 1
        end
      end
      local last = i - 1
      while last > first and chars[last].text == " " do last = last - 1 end
      local function emit(stop)
        local text, chunks = render(chars, first, stop, cursor)
        runs[#runs + 1] = {start_col = chars[first].byte, end_col = chars[stop].byte + #chars[stop].text, text = text, chunks = chunks}
      end
      if screenrow then
        local previous = screenrow(chars[first].byte)
        for index = first + 1, last do
          local current = screenrow(chars[index].byte)
          if current ~= previous then emit(index-1); first, previous = index, current end
        end
      end
      emit(last)
    end
  end
  return runs
end

function M.setup()
  -- iTerm2 has enabled shaping and bidi by default since the 3.6 series.
  local iterm_major, iterm_minor = (vim.env.TERM_PROGRAM_VERSION or ''):match('^(%d+)%.(%d+)')
  local iterm_bidi = vim.env.TERM_PROGRAM == 'iTerm.app' and iterm_major
    and (tonumber(iterm_major) > 3 or (iterm_major == '3' and tonumber(iterm_minor) >= 6))
  M.set_renderer((vim.env.MOVIM_TERMINAL == '1' or iterm_bidi) and "terminal" or "editor", false)
  if vim.fn.filereadable(renderer_path) == 1 then
    local ok, lines = pcall(vim.fn.readfile, renderer_path)
    if ok and (lines[1] == "editor" or lines[1] == "terminal" or lines[1] == "shape") then
      M.set_renderer(lines[1], false)
    end
  end
  vim.api.nvim_create_user_command("PersianRenderer", function(args)
    M.set_renderer(args.args, true)
    vim.notify("Persian rendering: " .. args.args .. " (saved)")
  end, {
    nargs = 1,
    complete = function() return { "editor", "shape", "terminal" } end,
    desc = "Choose and remember who shapes and orders Persian text",
  })
  vim.api.nvim_set_decoration_provider(namespace, {
    on_win = function(_, win, buf)
      local mode = vim.api.nvim_get_mode().mode
      if not enabled or native_shape or mode:match("^[vV\22sS\19]") or vim.o.termbidi or not vim.o.arabicshape or not vim.api.nvim_buf_is_loaded(buf) then return false end
      if not vim.tbl_contains({ "", "nofile", "prompt", "terminal" }, vim.bo[buf].buftype) or vim.wo[win].rightleft or vim.wo[win].diff then return false end
      return true
    end,
    on_line = function(_, win, buf, row)
      local line = vim.api.nvim_buf_get_lines(buf, row, row + 1, false)[1]
      if not line or not line:find("[\216-\219]") then return end
      local cursor = vim.api.nvim_win_get_cursor(win)
      local wrapped = vim.wo[win].wrap and vim.fn.strdisplaywidth(line) > vim.api.nvim_win_get_width(win) - vim.fn.getwininfo(win)[1].textoff
      local screenrow = wrapped and function(byte) return vim.fn.screenpos(win, row+1, byte+1).row end or nil
      local active = cursor[1] == row+1 and win == vim.api.nvim_get_current_win() and cursor[2] or nil
      for _, run in ipairs(M.runs(line, active, screenrow)) do
        local logical = line:sub(run.start_col + 1, run.end_col)
        local width = vim.fn.strdisplaywidth(logical)
        local padding = width - vim.fn.strdisplaywidth(run.text)
        if padding > 0 then run.chunks[#run.chunks+1] = { string.rep(" ", padding) } end
          vim.api.nvim_buf_set_extmark(buf, namespace, row, run.start_col, {
            ephemeral = true, virt_text = run.chunks, virt_text_pos = "overlay", hl_mode = "combine", priority = 150,
          })
      end
    end,
  })
  local cursor_inside = {}
  local group = vim.api.nvim_create_augroup("MovimPersianDisplay", { clear = true })
  vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "WinEnter" }, {
    group = group,
    callback = function()
      if not enabled or native_shape or vim.o.termbidi or not vim.o.arabicshape or vim.wo.rightleft or vim.wo.diff then return end
      local win = vim.api.nvim_get_current_win()
      local cursor = vim.api.nvim_win_get_cursor(win)
      local line = vim.api.nvim_get_current_line()
      local inside = false
      if line:find("[\216-\219]") then
        for _, run in ipairs(M.runs(line)) do
          if cursor[2] >= run.start_col and cursor[2] < run.end_col then inside = cursor[1] .. ':' .. cursor[2]; break end
        end
      end
      if (cursor_inside[win] or false) ~= inside then
        cursor_inside[win] = inside
        vim.cmd("redraw!")
      end
    end,
  })
  vim.api.nvim_create_autocmd("ModeChanged", { group = group, callback = function(args)
    -- Only Visual/Select transitions change the decoration provider's output.
    local old, new = args.match:match('^(.-):(.*)$')
    local function selection(mode) return mode and mode:match('^[vV\22sS\19]') end
    if enabled and not native_shape and not vim.o.termbidi and (selection(old) or selection(new)) then vim.cmd('redraw!') end
  end })
  vim.api.nvim_create_user_command("PersianDisplayToggle", function()
    enabled = not enabled
    vim.cmd("redraw!")
    vim.notify("Persian display correction " .. (enabled and "enabled" or "disabled"))
  end, { desc = "Toggle display-only Persian correction" })
end

return M
