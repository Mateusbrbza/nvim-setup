-- File tree, fuzzy finder and tmux navigation
local icons = require "util.icons"

return {
  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeToggle", "NvimTreeFocus" },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      disable_netrw = true,
      hijack_cursor = true,
      sync_root_with_cwd = true,
      update_focused_file = { enable = true },
      filters = { git_ignored = false },
      view = { width = 50, preserve_window_proportions = true },
      renderer = {
        root_folder_label = false,
        highlight_git = "name",
        indent_markers = { enable = true },
        icons = {
          glyphs = {
            default = icons.file,
            folder = {
              default = icons.tree.folder,
              open = icons.tree.folder_open,
              empty = icons.tree.folder_empty,
              empty_open = icons.tree.folder_empty_open,
              symlink = icons.tree.symlink,
            },
            git = { unmerged = icons.tree.unmerged },
          },
        },
      },
    },
  },

  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-file-browser.nvim",
    },
    opts = function()
      return {
        defaults = {
          prompt_prefix = " " .. icons.search .. "  ",
          selection_caret = " ",
          entry_prefix = " ",
          sorting_strategy = "ascending",
          layout_config = {
            horizontal = { prompt_position = "top", preview_width = 0.55 },
            width = 0.87,
            height = 0.80,
          },
          mappings = { n = { ["q"] = require("telescope.actions").close } },
        },
      }
    end,
    config = function(_, opts)
      require("telescope").setup(opts)
      require("telescope").load_extension "file_browser"
    end,
  },

  {
    "christoomey/vim-tmux-navigator",
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
    },
    init = function()
      vim.g.tmux_navigator_no_mappings = 1 -- Mapped in config/keymaps.lua
    end,
  },
}
