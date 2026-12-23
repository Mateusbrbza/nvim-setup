local ui = require "configs.render-markdown-ui"

local options = {
  enabled = false, -- Start as raw markdown, toggle with <leader>md

  -- Keep the cursor line rendered in normal mode (insert mode still shows the raw text)
  anti_conceal = { enabled = false },
  win_options = {
    concealcursor = { rendered = "nc" },
  },

  heading = {
    sign = false,
    position = "inline",
    icons = { "█ ", "▌ ", "▎ ", "▏ ", "▏ ", "▏ " },
    left_pad = 1,
  },

  code = {
    sign = false,
    width = "block",
    min_width = 70,
    left_pad = 2,
    right_pad = 2,
    language_pad = 1,
    border = "thin",
  },

  bullet = {
    icons = { "•", "◦", "▪", "▫" },
  },

  checkbox = {
    checked = { scope_highlight = "RenderMarkdownDone" },
  },

  pipe_table = { preset = "round" },

  quote = { icon = "▎" },

  -- Hide line numbers, colorcolumn etc. while reading
  on = {
    render = ui.on_render,
    clear = ui.on_clear,
  },
}

return options
