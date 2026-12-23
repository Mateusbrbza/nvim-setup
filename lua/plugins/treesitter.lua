-- Syntax tree: highlighting, folds and auto closing tags
local parsers = {
  "bash",
  "css",
  "dockerfile",
  "gitcommit",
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
  "scss",
  "sql",
  "toml",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "yaml",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- It does not support lazy loading
    build = ":TSUpdate",
    config = function()
      local group = vim.api.nvim_create_augroup("UserTreesitter", {})

      vim.api.nvim_create_autocmd("FileType", {
        group = group,
        callback = function(args)
          pcall(vim.treesitter.start, args.buf) -- Fails when there is no parser
        end,
      })

      -- Install the missing parsers. It needs the tree-sitter command, which comes from Mason
      vim.api.nvim_create_autocmd("User", {
        group = group,
        pattern = "MasonToolsUpdateCompleted",
        callback = function() require("nvim-treesitter").install(parsers) end,
      })
    end,
  },

  {
    "windwp/nvim-ts-autotag",
    ft = { "html", "javascript", "javascriptreact", "typescript", "typescriptreact" },
    opts = {},
  },
}
