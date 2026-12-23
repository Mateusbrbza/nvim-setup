-- snacks.nvim: dashboard, terminal, pickers, notifications and small UI features
local icons = require "util.icons"

return {
  {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
      bigfile = { enabled = true },
      git = { enabled = true },
      indent = { enabled = true, animate = { enabled = false } },
      input = { enabled = true },
      picker = {
        enabled = true,
        prompt = " " .. icons.search .. "  ",
        sources = {
          -- A floating window, since the sidebar is nvim-tree
          explorer = {
            auto_close = true,
            jump = { close = true },
            layout = { preset = "default", preview = true },
          },
        },
      },
      notifier = { enabled = true, timeout = 5000 },
      quickfile = { enabled = true },
      scope = { enabled = true },
      scroll = { enabled = true },
      statuscolumn = { enabled = true },
      dashboard = {
        enabled = true,
        width = 40,
        preset = {
          header = table.concat({
            "  ▄▄         ▄ ▄▄▄▄▄▄▄",
            "▄▀███▄     ▄██ █████▀ ",
            "██▄▀███▄   ███        ",
            "███  ▀███▄ ███        ",
            "███    ▀██ ███        ",
            "███      ▀ ███        ",
            "▀██ █████▄▀█▀▄██████▄ ",
            "  ▀ ▀▀▀▀▀▀▀ ▀▀▀▀▀▀▀▀▀▀",
          }, "\n"),
          keys = {
            {
              icon = icons.search,
              key = "f",
              desc = "Find File",
              action = ":lua Snacks.picker.files()",
            },
            {
              icon = "\u{f1da}",
              key = "o",
              desc = "Recent Files",
              action = ":lua Snacks.picker.recent()",
            },
            {
              icon = "\u{f022d}",
              key = "w",
              desc = "Find Word",
              action = ":lua Snacks.picker.grep()",
            },
            {
              icon = "\u{f11c}",
              key = "k",
              desc = "Keymaps",
              action = ":lua Snacks.picker.keymaps()",
            },
            { icon = "\u{f04b2}", key = "l", desc = "Plugins", action = ":Lazy" },
            { icon = "\u{f0206}", key = "q", desc = "Quit", action = ":qa" },
          },
        },
        sections = {
          { section = "header" },
          { section = "keys", gap = 1, padding = 1 },
          { section = "startup" },
        },
      },
    },
    init = function()
      -- The vim and vi shell aliases run "nvim +Nvdash". On startup the dashboard already
      -- opens by itself, so the command only acts afterwards
      vim.api.nvim_create_user_command("Nvdash", function()
        if vim.v.vim_did_enter == 1 then
          Snacks.dashboard.open()
        end
      end, { desc = "Open the dashboard" })

      vim.api.nvim_create_autocmd("User", {
        pattern = "VeryLazy",
        callback = function()
          local toggle = Snacks.toggle
          toggle.option("spell", { name = "Spelling" }):map "<leader>us"
          toggle.option("wrap", { name = "Wrap" }):map "<leader>uw"
          toggle.option("relativenumber", { name = "Relative Number" }):map "<leader>uL"
          toggle.line_number():map "<leader>ul"
          toggle.diagnostics():map "<leader>ud"
          toggle.option("conceallevel", { off = 0, on = 2 }):map "<leader>uc"
          toggle.treesitter():map "<leader>uT"
          toggle.inlay_hints():map "<leader>uh"
          toggle.indent():map "<leader>ug"
          toggle.dim():map "<leader>uD"
        end,
      })
    end,
  },
}
