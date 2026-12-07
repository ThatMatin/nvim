-- Neovim 0.11+ has diagnostic virtual lines built in (lsp_lines was upstreamed),
-- so the plugin is gone. Show exactly one of the two at any time: lines under
-- the code by default, <leader>llt swaps to inline text and back. The old
-- toggle flipped both independently; on 0.12 virtual_lines starts false, so the
-- first press turned both on and every error was drawn twice.

-- Virtual lines never soft-wrap, so long messages ran off the right edge.
-- The renderer starts a new virtual line at every "\n" in the message, so wrap
-- the text ourselves to the room left of the window's right edge: the message
-- starts at the diagnostic's column plus the "└──── " connector (6 cells),
-- after the sign/number gutter.
local CONNECTOR = 6
local MIN_WIDTH = 30

local function wrap(text, width)
  local out = {}
  for _, para in ipairs(vim.split(text, "\n", { plain = true })) do
    local line = ""
    for word in para:gmatch("%S+") do
      if line == "" then
        line = word
      elseif vim.fn.strdisplaywidth(line .. " " .. word) <= width then
        line = line .. " " .. word
      else
        table.insert(out, line)
        line = word
      end
      -- a single word longer than the room (a long path or type) is hard-split
      while vim.fn.strdisplaywidth(line) > width do
        table.insert(out, line:sub(1, width))
        line = line:sub(width + 1)
      end
    end
    table.insert(out, line)
  end
  return table.concat(out, "\n")
end

local function format_wrapped(diagnostic)
  local win = vim.fn.bufwinid(diagnostic.bufnr or 0)
  if win == -1 then
    return diagnostic.message
  end
  local info = vim.fn.getwininfo(win)[1]
  local room = info.width - info.textoff - (diagnostic.col or 0) - CONNECTOR - 1
  return wrap(diagnostic.message, math.max(room, MIN_WIDTH))
end

local LINES = { format = format_wrapped }

vim.diagnostic.config({
  virtual_text = false,
  virtual_lines = LINES,
  -- the float (<C-w>d / K on a diagnostic) wraps on its own; keep it readable
  float = { border = "rounded", max_width = 100 },
})

local function toggle()
  local lines_on = vim.diagnostic.config().virtual_lines
  vim.diagnostic.config({
    virtual_lines = (not lines_on) and LINES or false,
    virtual_text = lines_on and true or false,
  })
end

vim.keymap.set("", "<leader>llt", toggle, { desc = "Toggle diagnostic lines / inline text" })

vim.keymap.set("n", "<leader>ld", function()
  vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Toggle diagnostics" })
