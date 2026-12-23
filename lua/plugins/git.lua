-- Git signs and blame. Lazygit and the pickers come from snacks.nvim
return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      signs = {
        delete = { text = "\u{f0375}" },
        changedelete = { text = "\u{f1556}" },
      },
      current_line_blame = true,
      current_line_blame_opts = { delay = 250 },
      current_line_blame_formatter = "  <author> • <author_time:%R> • <summary>",
      current_line_blame_formatter_nc = "  Not Committed Yet",
      on_attach = function(buf) require("config.keymaps").hunks(buf) end,
    },
  },
}
