-- Markdown rendering inside the terminal, toggled with <leader>md
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = "markdown",
    cmd = "RenderMarkdown",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = function()
      local reading = require "util.reading-mode"

      return {
        enabled = false, -- Start as raw markdown

        -- Keep the cursor line rendered, insert mode still shows the raw text
        anti_conceal = { enabled = false },
        win_options = { concealcursor = { rendered = "nc" } },
        latex = { enabled = false },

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
        bullet = { icons = { "•", "◦", "▪", "▫" } },
        checkbox = { checked = { scope_highlight = "RenderMarkdownDone" } },
        pipe_table = { preset = "round" },
        quote = { icon = "▎" },

        on = { render = reading.on_render, clear = reading.on_clear },
      }
    end,
  },
}
