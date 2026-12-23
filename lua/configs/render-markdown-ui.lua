-- Reading mode for render-markdown: window options and theme colors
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

-- Indent guides leave stray bars on the blank lines of rendered text
local function indent_guides(buf, enabled)
  vim.b[buf].snacks_indent = enabled
  pcall(function()
    require("ibl").setup_buffer(buf, { enabled = enabled })
  end)
end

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
  indent_guides(buf, false)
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
  indent_guides(buf, true)
end

M.set_highlights = function()
  local colors = require("base46").get_theme_tb "base_30"
  local mix = require("base46.colors").mix
  local hl = function(name, value)
    vim.api.nvim_set_hl(0, name, value)
  end

  -- Each heading background is a soft tint of its own text color
  local headings = {
    colors.blue,
    colors.orange,
    colors.green,
    colors.cyan,
    colors.purple,
    colors.yellow,
  }
  for level, color in ipairs(headings) do
    hl("@markup.heading." .. level .. ".markdown", { fg = color, bold = true })
    hl("RenderMarkdownH" .. level, { fg = color, bold = true })
    hl(
      "RenderMarkdownH" .. level .. "Bg",
      { bg = mix(color, colors.black, level == 1 and 80 or 90) }
    )
  end

  hl("RenderMarkdownCode", { bg = colors.black2 })
  hl("RenderMarkdownCodeInline", { fg = colors.yellow, bg = colors.one_bg })
  hl("RenderMarkdownTableHead", { fg = colors.light_grey })
  hl("RenderMarkdownTableRow", { fg = colors.grey_fg2 })
  hl("RenderMarkdownBullet", { fg = colors.blue })
  hl("RenderMarkdownDash", { fg = colors.grey_fg })
  hl("RenderMarkdownChecked", { fg = colors.green })
  hl("RenderMarkdownDone", { fg = colors.light_grey })
end

M.setup = function()
  M.set_highlights()

  -- Keep the colors in sync when switching themes with <leader>th
  vim.api.nvim_create_autocmd("User", {
    group = vim.api.nvim_create_augroup("RenderMarkdownTheme", {}),
    pattern = "NvThemeReload",
    callback = M.set_highlights,
  })

  -- "```ts" is an ambiguous extension for Neovim and would get no icon
  require("nvim-web-devicons").set_icon_by_filetype { ts = "ts" }
end

return M
