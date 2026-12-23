-- Syntax tree: highlighting, folds and auto closing tags
return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master", -- "main" is a rewrite with another API
    event = { "BufReadPost", "BufNewFile" },
    cmd = { "TSInstall", "TSUpdate" },
    build = ":TSUpdate",
    main = "nvim-treesitter.configs",
    opts = {
      highlight = { enable = true },
      ensure_installed = {
        "bash",
        "css",
        "go",
        "gomod",
        "html",
        "ini",
        "javascript",
        "json",
        "lua",
        "luadoc",
        "markdown",
        "markdown_inline",
        "python",
        "query",
        "toml",
        "tsx",
        "typescript",
        "vim",
        "vimdoc",
        "yaml",
      },
    },
  },

  {
    "windwp/nvim-ts-autotag",
    ft = { "html", "javascript", "javascriptreact", "typescript", "typescriptreact" },
    opts = {},
  },
}
