-- File tree and tmux navigation. The fuzzy finder comes from snacks.nvim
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
      view = { width = 30, preserve_window_proportions = true },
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
