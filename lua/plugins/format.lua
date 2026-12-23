-- Format on save
local prettier = { "prettier" }

return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    opts = {
      formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff_organize_imports", "ruff_format" },
        go = { "gofumpt", "goimports-reviser", "golines" },

        css = prettier,
        graphql = prettier,
        handlebars = prettier,
        html = prettier,
        javascript = prettier,
        javascriptreact = prettier,
        json = prettier,
        json5 = prettier,
        jsonc = prettier,
        less = prettier,
        markdown = prettier,
        ["markdown.mdx"] = prettier,
        scss = prettier,
        typescript = prettier,
        typescriptreact = prettier,
        vue = prettier,
        yaml = prettier,
      },
      format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
    },
  },
}
