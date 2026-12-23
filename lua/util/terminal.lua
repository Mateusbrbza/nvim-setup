-- Terminals on top of snacks.nvim: one toggleable per layout, plus disposable ones
local M = {}

local layouts = {
  horizontal = { position = "bottom", height = 0.3 },
  vertical = { position = "right", width = 0.3 },
  float = { position = "float", width = 0.5, height = 0.4, border = "single" },
}

-- snacks identifies terminals by command and count, not by layout
local ids = { horizontal = 101, vertical = 102, float = 103 }

M.new = function(layout) Snacks.terminal.open(nil, { win = layouts[layout] }) end

M.toggle = function(layout)
  Snacks.terminal.toggle(nil, { count = ids[layout], win = layouts[layout] })
end

M.pick = function()
  local terminals = Snacks.terminal.list()
  if #terminals == 0 then
    vim.notify "No open terminals"
    return
  end
  vim.ui.select(terminals, {
    prompt = "Terminals",
    format_item = function(term)
      return ("%d: %s"):format(term.buf, vim.b[term.buf].term_title or "terminal")
    end,
  }, function(term)
    if term then
      term:show():focus()
    end
  end)
end

return M
