-- Statusline, buffer tabs, icons and color previews
local icons = require "util.icons"

local function lsp_name()
  local clients = vim.lsp.get_clients { bufnr = 0 }
  if #clients == 0 then
    return ""
  end
  local names = vim.tbl_map(function(client) return client.name end, clients)
  return icons.gears .. "  LSP ~ " .. table.concat(names, ", ")
end

-- Colors come from the palette, so set the plugin up again when the colorscheme changes
local function themed(module, options)
  return function()
    local function setup() require(module).setup(options()) end
    setup()
    vim.api.nvim_create_autocmd("ColorScheme", {
      group = vim.api.nvim_create_augroup("Themed_" .. module, {}),
      callback = setup,
    })
  end
end

local function cwd() return vim.fs.basename(vim.uv.cwd() or "") end

return {
  {
    "nvim-tree/nvim-web-devicons",
    opts = {},
    config = function(_, opts)
      local devicons = require "nvim-web-devicons"
      devicons.setup(opts)
      -- "```ts" is an ambiguous extension for Neovim and would get no icon
      devicons.set_icon_by_filetype { ts = "ts" }
    end,
  },

  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = themed("lualine", function()
      local c = require("theme").colors
      local function wide() return vim.o.columns > 100 end

      return {
        options = {
          theme = require "theme.lualine"(),
          globalstatus = true,
          component_separators = "",
          section_separators = "",
          disabled_filetypes = { statusline = { "snacks_dashboard" } },
        },
        sections = {
          lualine_a = { { "mode", icon = icons.vim } },
          lualine_b = {
            { function() return " " end, color = { bg = c.grey }, padding = 0 },
            {
              "filetype",
              icon_only = true,
              colored = false,
              padding = { left = 1, right = 0 },
            },
            {
              "filename",
              padding = { left = 0, right = 1 },
              symbols = { modified = "", readonly = "", unnamed = "Empty", newfile = "" },
            },
          },
          lualine_c = {
            { "branch", icon = icons.branch, color = { fg = c.muted, gui = "bold" } },
            {
              "diff",
              symbols = {
                added = icons.git.added .. " ",
                modified = icons.git.modified .. " ",
                removed = icons.git.removed .. " ",
              },
              diff_color = {
                added = { fg = c.green },
                modified = { fg = c.yellow },
                removed = { fg = c.red },
              },
            },
          },
          lualine_x = {
            {
              "diagnostics",
              symbols = {
                error = icons.diagnostics.error .. " ",
                warn = icons.diagnostics.warn .. " ",
                info = icons.diagnostics.info .. " ",
                hint = icons.diagnostics.hint .. " ",
              },
            },
            { lsp_name, color = { fg = c.nord_blue }, cond = wide },
          },
          lualine_y = {
            { function() return icons.folder end, color = { fg = c.one_bg, bg = c.red } },
            { cwd, color = { fg = c.white, bg = c.one_bg2 } },
          },
          lualine_z = {
            { function() return icons.lines end, color = { fg = c.black, bg = c.green } },
            { "location", color = { fg = c.green, bg = c.one_bg2, gui = "" } },
          },
        },
      }
    end),
  },

  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = themed("bufferline", function()
      return {
        highlights = require "theme.bufferline"(),
        options = {
          always_show_bufferline = false,
          themable = false, -- Otherwise the old colors stay after switching themes
          separator_style = { "", "" },
          indicator = { style = "none" },
          tab_size = 21,
          close_command = function(buf) Snacks.bufdelete(buf) end,
          right_mouse_command = function(buf) Snacks.bufdelete(buf) end,
          offsets = {
            {
              filetype = "NvimTree",
              text = "",
              highlight = "NvimTreeNormal",
              separator = false,
            },
          },
        },
      }
    end),
  },

  {
    "brenoprata10/nvim-highlight-colors",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      render = "virtual",
      virtual_symbol = icons.color,
      enable_named_colors = false,
      enable_tailwind = true,
    },
  },

  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    cmd = "WhichKey",
    opts = {
      spec = {
        { "<leader>c", group = "code / commits" },
        { "<leader>f", group = "find / format" },
        { "<leader>g", group = "git" },
        { "<leader>gh", group = "hunks" },
        { "<leader>gl", group = "blame" },
        { "<leader>m", group = "marks / markdown" },
        { "<leader>s", group = "symbols" },
        { "<leader>t", group = "themes / problems" },
        { "<leader>u", group = "toggles" },
        { "<leader>w", group = "workspace / which-key" },
      },
    },
  },
}
