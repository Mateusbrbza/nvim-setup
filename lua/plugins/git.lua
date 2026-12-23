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
      on_attach = function(buf) require("config.keymaps").hunks(buf) end,
    },
  },

  {
    "f-person/git-blame.nvim",
    event = "VeryLazy",
    opts = {
      -- Placeholders: <author>, <committer>, <date>, <committer-date>, <summary>, <sha>
      message_template = " <author> • <date> • <summary>",
      message_when_not_committed = " Not Committed Yet",
      date_format = "%r", -- Relative, e.g. 3 days ago
    },
  },
}
