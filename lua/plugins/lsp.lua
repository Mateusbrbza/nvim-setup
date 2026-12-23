-- Language servers. Per-server settings live in after/lsp/<server>.lua
return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "mason-org/mason.nvim", "hrsh7th/cmp-nvim-lsp" },
    config = function() require("config.lsp").setup() end,
  },

  -- List of the problems of the whole project
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    opts = { focus = true },
  },

  {
    "mason-org/mason.nvim",
    cmd = { "Mason", "MasonInstall", "MasonUpdate" },
    opts = {},
  },

  -- Installs whatever is missing from the list on startup
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    event = "VeryLazy",
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      ensure_installed = {
        -- Language servers
        "css-lsp",
        "eslint-lsp",
        "gopls",
        "html-lsp",
        "json-lsp",
        "lua-language-server",
        "pyright",
        "ruff", -- Also the Python formatter
        "tailwindcss-language-server",
        "typescript-language-server",
        "yaml-language-server",

        "tree-sitter-cli", -- Compiles the Treesitter parsers

        -- Formatters
        "gofumpt",
        "goimports-reviser",
        "golines",
        "prettier",
        "stylua",
      },
    },
    config = function(_, opts)
      require("mason-tool-installer").setup(opts)
      -- The plugin only checks on VimEnter, which already happened
      require("mason-tool-installer").run_on_start()
    end,
  },
}
