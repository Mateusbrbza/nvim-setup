local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    css = { "prettier" },
    scss = { "prettier" },
    less = { "prettier" },
    html = { "prettier" },
    javascript = { "prettier" },
    javascriptreact = { "prettier" },
    typescript = { "prettier" },
    typescriptreact = { "prettier" },
    json = { "prettier" },
    jsonc = { "prettier" },
    markdown = { "prettier" },
    ["markdown.mdx"] = { "prettier" },
    yaml = { "prettier" },
    json5 = { "prettier" },
    graphql = { "prettier" },
    handlebars = { "prettier" },
    vue = { "prettier" },
    go = { "gofumpt", "goimports-reviser", "golines" },
  },

  format_on_save = {
    timeout_ms = 1000,
    lsp_format = "fallback",
  },
}

return options
