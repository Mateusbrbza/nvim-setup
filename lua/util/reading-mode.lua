-- Reading mode for render-markdown: hides line numbers, signs etc. while reading
local M = {}

-- Applied while the buffer is rendered, restored when the view is closed
local reading_options = {
  number = false,
  relativenumber = false,
  signcolumn = "no",
  statuscolumn = "   ", -- Left margin
  colorcolumn = "",
  wrap = true,
  linebreak = true, -- Do not split words when wrapping
  breakindent = true,
  breakindentopt = "list:-1", -- Align wrapped list items with their text
}

local original = {} -- buf -> option values before reading mode
local applied = {} -- buf -> windows already in reading mode

M.on_render = function(ctx)
  local buf, win = ctx.buf, ctx.win
  applied[buf] = applied[buf] or {}
  if applied[buf][win] or vim.api.nvim_win_get_config(win).relative ~= "" then
    return
  end

  if not original[buf] then
    original[buf] = {}
    for name in pairs(reading_options) do
      original[buf][name] = vim.wo[win][name]
    end
  end

  applied[buf][win] = true
  vim.b[buf].snacks_indent = false -- Guides leave stray bars on blank lines
  for name, value in pairs(reading_options) do
    vim.wo[win][0][name] = value
  end

  -- The text area changed size: redraw so Neovim knows the new width, then render
  -- again so wide tables are measured against it
  vim.schedule(function()
    if vim.api.nvim_win_is_valid(win) and vim.api.nvim_win_get_buf(win) == buf then
      vim.cmd "redraw"
      require("render-markdown.api").render { buf = buf, win = win }
    end
  end)
end

M.on_clear = function(ctx)
  local buf = ctx.buf
  -- Also called between renders and in insert mode: only restore when toggled off
  if not original[buf] or require("render-markdown.api").get(buf) then
    return
  end

  for _, win in ipairs(vim.fn.win_findbuf(buf)) do
    if applied[buf][win] then
      for name, value in pairs(original[buf]) do
        vim.wo[win][0][name] = value
      end
    end
  end
  original[buf], applied[buf] = nil, nil
  vim.b[buf].snacks_indent = nil
end

return M
